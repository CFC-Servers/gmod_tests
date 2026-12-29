--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:SetVelocity",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.SetVelocity ).to.beA( "function" )
            end
        },

        {
            name = "Sets the velocity",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetVelocity( Vector( 10, 20, 30 ) )

                local velocity = physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( 10, 0.01 )
                expect( velocity.y ).to.aboutEqual( 20, 0.01 )
                expect( velocity.z ).to.aboutEqual( 30, 0.01 )
            end
        },

        {
            name = "Replaces the previous velocity",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetVelocity( Vector( 10, 20, 30 ) )
                physObj:SetVelocity( Vector( 5, 0, 0 ) )

                local velocity = physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( 5, 0.01 )
                expect( velocity.y ).to.aboutEqual( 0, 0.01 )
                expect( velocity.z ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Uses world directions when the object is rotated",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetAngles( Angle( 0, 90, 0 ) )
                physObj:SetVelocity( Vector( 30, 0, 0 ) )

                local velocity = physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( 30, 0.01 )
                expect( velocity.y ).to.aboutEqual( 0, 0.01 )
                expect( velocity.z ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Keeps the angular velocity",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetAngleVelocity( Vector( 1, 2, 3 ) )
                physObj:SetVelocity( Vector( 30, 0, 0 ) )

                local spin = physObj:GetAngleVelocity()
                expect( spin.x ).to.aboutEqual( 1, 0.01 )
                expect( spin.y ).to.aboutEqual( 2, 0.01 )
                expect( spin.z ).to.aboutEqual( 3, 0.01 )
            end
        },

        {
            name = "Limits the total speed to the MaxVelocity performance setting",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetVelocity( Vector( 1000000, 1000000, 0 ) )

                local maxSpeed = physenv.GetPerformanceSettings().MaxVelocity
                local speed = physObj:GetVelocity():Length()
                expect( speed ).to.aboutEqual( maxSpeed, 1 )
            end
        },

        {
            name = "Doesn't add to the energy until the next tick",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetMass( 10 )
                physObj:SetVelocity( Vector( 100, 0, 0 ) )

                local energy = physObj:GetEnergy()
                expect( energy ).to.equal( 0 )
            end
        },

        {
            name = "Wakes a sleeping object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Sleep()
                physObj:SetVelocity( Vector( 0, 0, 0 ) )

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beFalse()
            end
        },

        {
            name = "Does nothing to a frozen object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( false )
                physObj:SetVelocity( Vector( 10, 20, 30 ) )
                physObj:EnableMotion( true )

                local velocity = physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( 0, 0.01 )
                expect( velocity.y ).to.aboutEqual( 0, 0.01 )
                expect( velocity.z ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Moves the object over time",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableDrag( false )
                physObj:EnableCollisions( false )
                physObj:SetVelocity( Vector( 100, 0, 0 ) )

                local startTime = CurTime()
                WaitForTicks( 20 )

                local expectedDistance = 100 * ( CurTime() - startTime )
                local distance = physObj:GetPos().x
                expect( distance ).to.aboutEqual( expectedDistance, 5 )

                done()
            end
        },

        {
            name = "Errors when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetVelocity( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetVelocity' (Vector expected, got nil)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetVelocity()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetVelocity' (Vector expected, got no value)" )
            end
        },

        {
            name = "Errors when given a number",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetVelocity( 5 )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetVelocity' (Vector expected, got number)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:SetVelocity( Vector( 1, 2, 3 ) )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
