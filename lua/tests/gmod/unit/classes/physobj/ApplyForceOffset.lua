--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:ApplyForceOffset",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.ApplyForceOffset ).to.beA( "function" )
            end
        },

        {
            name = "Pushes the object without spinning it when applied at the center of mass",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetMass( 10 )

                local center = physObj:LocalToWorld( physObj:GetMassCenter() )
                physObj:ApplyForceOffset( Vector( 100, 200, 300 ), center )

                local velocity = physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( 10, 0.01 )
                expect( velocity.y ).to.aboutEqual( 20, 0.01 )
                expect( velocity.z ).to.aboutEqual( 30, 0.01 )

                local spin = physObj:GetAngleVelocity()
                expect( spin.x ).to.aboutEqual( 0, 0.01 )
                expect( spin.y ).to.aboutEqual( 0, 0.01 )
                expect( spin.z ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Pushes and spins the object when applied away from the center of mass",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                -- Impulses use source units, angular impulses use meters
                local metersPerUnit = 0.0254

                physObj:SetMass( 10 )
                physObj:SetInertia( Vector( 1, 2, 4 ) )

                local center = physObj:LocalToWorld( physObj:GetMassCenter() )
                physObj:ApplyForceOffset( Vector( 0, 300, 0 ), center + Vector( 10, 0, 0 ) )

                local velocity = physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( 0, 0.01 )
                expect( velocity.y ).to.aboutEqual( 30, 0.01 )
                expect( velocity.z ).to.aboutEqual( 0, 0.01 )

                local expectedSpin = math.deg( 10 * 300 * metersPerUnit ^ 2 ) / 4
                local spin = physObj:GetAngleVelocity()
                expect( spin.x ).to.aboutEqual( 0, 0.01 )
                expect( spin.y ).to.aboutEqual( 0, 0.01 )
                expect( spin.z ).to.aboutEqual( expectedSpin, 0.01 )
            end
        },

        {
            name = "Doesn't spin the object when the force points straight through the center of mass",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local center = physObj:LocalToWorld( physObj:GetMassCenter() )
                physObj:ApplyForceOffset( Vector( 0, 300, 0 ), center + Vector( 0, 10, 0 ) )

                local spin = physObj:GetAngleVelocity()
                expect( spin.x ).to.aboutEqual( 0, 0.01 )
                expect( spin.y ).to.aboutEqual( 0, 0.01 )
                expect( spin.z ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Wakes a sleeping object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Sleep()
                physObj:ApplyForceOffset( Vector( 100, 0, 0 ), Vector( 0, 0, 0 ) )

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beFalse()
            end
        },

        {
            name = "Does nothing to a frozen object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( false )
                physObj:ApplyForceOffset( Vector( 0, 300, 0 ), Vector( 10, 0, 0 ) )
                physObj:EnableMotion( true )

                local velocity = physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( 0, 0.01 )
                expect( velocity.y ).to.aboutEqual( 0, 0.01 )
                expect( velocity.z ).to.aboutEqual( 0, 0.01 )

                local spin = physObj:GetAngleVelocity()
                expect( spin.x ).to.aboutEqual( 0, 0.01 )
                expect( spin.y ).to.aboutEqual( 0, 0.01 )
                expect( spin.z ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Spins a moving object when applied at its center of mass",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                -- https://github.com/Facepunch/garrysmod-issues/issues/5159
                local distancePerTick = 1000 * engine.TickInterval()
                local metersPerUnit = 0.0254

                physObj:EnableGravity( false )
                physObj:EnableDrag( false )
                physObj:EnableCollisions( false )
                physObj:SetInertia( Vector( 1, 1, 1 ) )
                physObj:SetVelocity( Vector( 1000, 0, 0 ) )

                WaitForTicks( 5 )

                local center = physObj:LocalToWorld( physObj:GetMassCenter() )
                physObj:ApplyForceOffset( Vector( 0, 0, 300 ), center )

                local expectedSpin = -math.deg( distancePerTick * 300 * metersPerUnit ^ 2 )
                local spin = physObj:GetAngleVelocity()
                expect( spin.x ).to.aboutEqual( 0, 0.1 )
                expect( spin.y ).to.aboutEqual( expectedSpin, 0.1 )
                expect( spin.z ).to.aboutEqual( 0, 0.1 )

                done()
            end
        },

        {
            name = "Errors when the impulse is nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:ApplyForceOffset( nil, Vector( 0, 0, 0 ) )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'ApplyForceOffset' (Vector expected, got nil)" )
            end
        },

        {
            name = "Errors when the position is nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:ApplyForceOffset( Vector( 0, 0, 0 ), nil )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'ApplyForceOffset' (Vector expected, got nil)" )
            end
        },

        {
            name = "Errors when the position is missing",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:ApplyForceOffset( Vector( 0, 0, 0 ) )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'ApplyForceOffset' (Vector expected, got no value)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:ApplyForceOffset( Vector( 1, 2, 3 ), Vector( 0, 0, 0 ) )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
