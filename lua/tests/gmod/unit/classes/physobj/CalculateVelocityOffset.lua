--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:CalculateVelocityOffset",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.CalculateVelocityOffset ).to.beA( "function" )
            end
        },

        {
            name = "Returns the impulse divided by the mass and no spin at the center of mass",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetMass( 10 )

                local center = physObj:LocalToWorld( physObj:GetMassCenter() )
                local velocity, spin = physObj:CalculateVelocityOffset( Vector( 100, 200, 300 ), center )
                expect( velocity.x ).to.aboutEqual( 10, 0.01 )
                expect( velocity.y ).to.aboutEqual( 20, 0.01 )
                expect( velocity.z ).to.aboutEqual( 30, 0.01 )

                expect( spin.x ).to.aboutEqual( 0, 0.01 )
                expect( spin.y ).to.aboutEqual( 0, 0.01 )
                expect( spin.z ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Returns a spin at the center of mass of a moving object",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableCollisions( false )
                physObj:EnableDrag( false )
                physObj:SetInertia( Vector( 1, 1, 1 ) )
                physObj:SetVelocity( Vector( 1000, 0, 0 ) )

                WaitForTicks( 5 )

                local center = physObj:LocalToWorld( physObj:GetMassCenter() )
                local _, spin = physObj:CalculateVelocityOffset( Vector( 0, 0, 300 ), center )
                expect( spin:Length() ).to.beGreaterThan( 10 )

                done()
            end
        },

        {
            name = "Returns the same change that ApplyForceOffset makes",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local center = physObj:LocalToWorld( physObj:GetMassCenter() )
                local position = center + Vector( 10, 5, -3 )
                local velocity, spin = physObj:CalculateVelocityOffset( Vector( 100, 200, 300 ), position )

                physObj:ApplyForceOffset( Vector( 100, 200, 300 ), position )

                local actualVelocity = physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( actualVelocity.x, 0.01 )
                expect( velocity.y ).to.aboutEqual( actualVelocity.y, 0.01 )
                expect( velocity.z ).to.aboutEqual( actualVelocity.z, 0.01 )

                local actualSpin = physObj:GetAngleVelocity()
                expect( spin.x ).to.aboutEqual( actualSpin.x, 0.01 )
                expect( spin.y ).to.aboutEqual( actualSpin.y, 0.01 )
                expect( spin.z ).to.aboutEqual( actualSpin.z, 0.01 )
            end
        },

        {
            name = "Doesn't move the object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:CalculateVelocityOffset( Vector( 0, 300, 0 ), Vector( 10, 0, 0 ) )

                local velocity = physObj:GetVelocity()
                expect( velocity ).to.equal( Vector( 0, 0, 0 ) )

                local spin = physObj:GetAngleVelocity()
                expect( spin ).to.equal( Vector( 0, 0, 0 ) )
            end
        },

        {
            name = "Returns zero vectors for a frozen object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( false )

                local velocity, spin = physObj:CalculateVelocityOffset( Vector( 0, 300, 0 ), Vector( 10, 0, 0 ) )
                expect( velocity ).to.equal( Vector( 0, 0, 0 ) )
                expect( spin ).to.equal( Vector( 0, 0, 0 ) )
            end
        },

        {
            name = "Errors when the impulse is nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:CalculateVelocityOffset( nil, Vector( 0, 0, 0 ) )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'CalculateVelocityOffset' (Vector expected, got nil)" )
            end
        },

        {
            name = "Errors when the position is nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:CalculateVelocityOffset( Vector( 0, 0, 0 ), nil )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'CalculateVelocityOffset' (Vector expected, got nil)" )
            end
        },

        {
            name = "Errors when the position is missing",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:CalculateVelocityOffset( Vector( 0, 0, 0 ) )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'CalculateVelocityOffset' (Vector expected, got no value)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:CalculateVelocityOffset( Vector( 1, 2, 3 ), Vector( 0, 0, 0 ) )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
