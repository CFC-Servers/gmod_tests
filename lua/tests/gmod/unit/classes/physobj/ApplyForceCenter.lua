--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:ApplyForceCenter",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.ApplyForceCenter ).to.beA( "function" )
            end
        },

        {
            name = "Changes the velocity by the impulse divided by the mass",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetMass( 10 )
                physObj:ApplyForceCenter( Vector( 100, 200, 300 ) )

                local velocity = physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( 10, 0.01 )
                expect( velocity.y ).to.aboutEqual( 20, 0.01 )
                expect( velocity.z ).to.aboutEqual( 30, 0.01 )
            end
        },

        {
            name = "Adds to the current velocity",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetMass( 10 )
                physObj:SetVelocity( Vector( 1, 2, 3 ) )
                physObj:ApplyForceCenter( Vector( 100, 0, 0 ) )

                local velocity = physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( 11, 0.01 )
                expect( velocity.y ).to.aboutEqual( 2, 0.01 )
                expect( velocity.z ).to.aboutEqual( 3, 0.01 )
            end
        },

        {
            name = "Uses world directions when the object is rotated",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetMass( 10 )
                physObj:SetAngles( Angle( 0, 90, 0 ) )
                physObj:ApplyForceCenter( Vector( 100, 0, 0 ) )

                local velocity = physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( 10, 0.01 )
                expect( velocity.y ).to.aboutEqual( 0, 0.01 )
                expect( velocity.z ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Doesn't make the object spin",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:ApplyForceCenter( Vector( 100, 200, 300 ) )

                local spin = physObj:GetAngleVelocity()
                expect( spin.x ).to.aboutEqual( 0, 0.01 )
                expect( spin.y ).to.aboutEqual( 0, 0.01 )
                expect( spin.z ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Limits the total speed to the MaxVelocity performance setting",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:ApplyForceCenter( Vector( 1000000000, 0, 0 ) )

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
                physObj:ApplyForceCenter( Vector( 100, 0, 0 ) )

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beFalse()
            end
        },

        {
            name = "Does nothing to a frozen object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( false )
                physObj:ApplyForceCenter( Vector( 100, 200, 300 ) )
                physObj:EnableMotion( true )

                local velocity = physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( 0, 0.01 )
                expect( velocity.y ).to.aboutEqual( 0, 0.01 )
                expect( velocity.z ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Holds an object in the air when it cancels out gravity",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableDrag( false )
                physObj:EnableCollisions( false )

                hook.Add( "Tick", "gmod_tests_hover", function()
                    local gravityPerTick = physenv.GetGravity() * engine.TickInterval()
                    physObj:ApplyForceCenter( -gravityPerTick * physObj:GetMass() )
                end )

                WaitForTicks( 20 )

                local height = physObj:GetPos().z
                expect( height ).to.aboutEqual( 0, 5 )

                done()
            end,
            cleanup = function()
                hook.Remove( "Tick", "gmod_tests_hover" )
            end
        },

        {
            name = "Errors when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:ApplyForceCenter( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'ApplyForceCenter' (Vector expected, got nil)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:ApplyForceCenter()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'ApplyForceCenter' (Vector expected, got no value)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:ApplyForceCenter( Vector( 1, 2, 3 ) )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
