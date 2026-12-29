--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:SetAngleVelocity",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.SetAngleVelocity ).to.beA( "function" )
            end
        },

        {
            name = "Sets the angular velocity",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetAngleVelocity( Vector( 10, 20, 30 ) )

                local spin = physObj:GetAngleVelocity()
                expect( spin.x ).to.aboutEqual( 10, 0.01 )
                expect( spin.y ).to.aboutEqual( 20, 0.01 )
                expect( spin.z ).to.aboutEqual( 30, 0.01 )
            end
        },

        {
            name = "Replaces the previous angular velocity",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetAngleVelocity( Vector( 10, 20, 30 ) )
                physObj:SetAngleVelocity( Vector( 5, 0, 0 ) )

                local spin = physObj:GetAngleVelocity()
                expect( spin.x ).to.aboutEqual( 5, 0.01 )
                expect( spin.y ).to.aboutEqual( 0, 0.01 )
                expect( spin.z ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Keeps the linear velocity",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetVelocity( Vector( 1, 2, 3 ) )
                physObj:SetAngleVelocity( Vector( 30, 0, 0 ) )

                local velocity = physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( 1, 0.01 )
                expect( velocity.y ).to.aboutEqual( 2, 0.01 )
                expect( velocity.z ).to.aboutEqual( 3, 0.01 )
            end
        },

        {
            name = "Doesn't limit the spin until the next tick",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableDrag( false )
                physObj:SetAngleVelocity( Vector( 0, 0, 1000000 ) )

                local spinBefore = physObj:GetAngleVelocity().z
                expect( spinBefore ).to.aboutEqual( 1000000, 10 )

                WaitForTicks( 3 )

                local maxSpin = physenv.GetPerformanceSettings().MaxAngularVelocity
                local spinAfter = physObj:GetAngleVelocity().z
                expect( spinAfter ).to.beBetween( 1, maxSpin + 1 )

                done()
            end
        },

        {
            name = "Doesn't add to the energy until the next tick",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetAngleVelocity( Vector( 0, 0, 90 ) )

                local energy = physObj:GetEnergy()
                expect( energy ).to.equal( 0 )
            end
        },

        {
            name = "Wakes a sleeping object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Sleep()
                physObj:SetAngleVelocity( Vector( 0, 0, 0 ) )

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beFalse()
            end
        },

        {
            name = "Does nothing to a frozen object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( false )
                physObj:SetAngleVelocity( Vector( 10, 20, 30 ) )
                physObj:EnableMotion( true )

                local spin = physObj:GetAngleVelocity()
                expect( spin.x ).to.aboutEqual( 0, 0.01 )
                expect( spin.y ).to.aboutEqual( 0, 0.01 )
                expect( spin.z ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Turns the object around its own axis",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableDrag( false )
                physObj:EnableCollisions( false )
                physObj:SetAngles( Angle( 90, 0, 0 ) )
                physObj:SetAngleVelocity( Vector( 0, 0, 90 ) )

                WaitForTicks( 20 )

                local localUp = physObj:LocalToWorldVector( Vector( 0, 0, 1 ) )
                expect( localUp.x ).to.aboutEqual( 1, 0.01 )

                local localForward = physObj:LocalToWorldVector( Vector( 1, 0, 0 ) )
                expect( localForward.z ).to.beGreaterThan( -0.99 )

                done()
            end
        },

        {
            name = "Errors when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetAngleVelocity( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetAngleVelocity' (Vector expected, got nil)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetAngleVelocity()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetAngleVelocity' (Vector expected, got no value)" )
            end
        },

        {
            name = "Errors when given a number",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetAngleVelocity( 5 )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetAngleVelocity' (Vector expected, got number)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:SetAngleVelocity( Vector( 1, 2, 3 ) )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
