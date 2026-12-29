--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:AddVelocity",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.AddVelocity ).to.beA( "function" )
            end
        },

        {
            name = "Adds to the current velocity",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetVelocity( Vector( 1, 2, 3 ) )
                physObj:AddVelocity( Vector( 10, 20, 30 ) )

                local velocity = physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( 11, 0.01 )
                expect( velocity.y ).to.aboutEqual( 22, 0.01 )
                expect( velocity.z ).to.aboutEqual( 33, 0.01 )
            end
        },

        {
            name = "Uses world directions when the object is rotated",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetAngles( Angle( 0, 90, 0 ) )
                physObj:AddVelocity( Vector( 30, 0, 0 ) )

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
                physObj:AddVelocity( Vector( 30, 0, 0 ) )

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

                physObj:AddVelocity( Vector( 1000000, 1000000, 0 ) )

                local maxSpeed = physenv.GetPerformanceSettings().MaxVelocity
                local speed = physObj:GetVelocity():Length()
                expect( speed ).to.aboutEqual( maxSpeed, 1 )
            end
        },

        {
            name = "Wakes a sleeping object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Sleep()
                physObj:AddVelocity( Vector( 0, 0, 0 ) )

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beFalse()
            end
        },

        {
            name = "Does nothing to a frozen object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( false )
                physObj:AddVelocity( Vector( 10, 20, 30 ) )
                physObj:EnableMotion( true )

                local velocity = physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( 0, 0.01 )
                expect( velocity.y ).to.aboutEqual( 0, 0.01 )
                expect( velocity.z ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Errors when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:AddVelocity( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'AddVelocity' (Vector expected, got nil)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:AddVelocity()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'AddVelocity' (Vector expected, got no value)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:AddVelocity( Vector( 1, 2, 3 ) )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
