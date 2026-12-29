--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:CalculateForceOffset",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.CalculateForceOffset ).to.beA( "function" )
            end
        },

        {
            name = "Returns the whole impulse and no angular impulse at the center of mass",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local center = physObj:LocalToWorld( physObj:GetMassCenter() )
                local linearImpulse, angularImpulse = physObj:CalculateForceOffset( Vector( 100, 200, 300 ), center )
                expect( linearImpulse.x ).to.aboutEqual( 100, 0.01 )
                expect( linearImpulse.y ).to.aboutEqual( 200, 0.01 )
                expect( linearImpulse.z ).to.aboutEqual( 300, 0.01 )

                expect( angularImpulse.x ).to.aboutEqual( 0, 0.01 )
                expect( angularImpulse.y ).to.aboutEqual( 0, 0.01 )
                expect( angularImpulse.z ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Returns an angular impulse away from the center of mass",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                -- Impulses use source units, angular impulses use meters
                local metersPerUnit = 0.0254

                local center = physObj:LocalToWorld( physObj:GetMassCenter() )
                local linearImpulse, angularImpulse = physObj:CalculateForceOffset( Vector( 0, 300, 0 ), center + Vector( 10, 0, 0 ) )
                expect( linearImpulse.y ).to.aboutEqual( 300, 0.01 )

                local expectedImpulse = math.deg( 10 * 300 * metersPerUnit ^ 2 )
                expect( angularImpulse.x ).to.aboutEqual( 0, 0.01 )
                expect( angularImpulse.y ).to.aboutEqual( 0, 0.01 )
                expect( angularImpulse.z ).to.aboutEqual( expectedImpulse, 0.01 )
            end
        },

        {
            name = "Returns the angular impulse in local space",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                -- Impulses use source units, angular impulses use meters
                local metersPerUnit = 0.0254

                physObj:SetAngles( Angle( 0, 90, 0 ) )

                local center = physObj:LocalToWorld( physObj:GetMassCenter() )
                local _, angularImpulse = physObj:CalculateForceOffset( Vector( 0, 300, 0 ), center + Vector( 0, 0, 10 ) )

                local expectedImpulse = math.deg( 10 * 300 * metersPerUnit ^ 2 )
                expect( angularImpulse.x ).to.aboutEqual( 0, 0.01 )
                expect( angularImpulse.y ).to.aboutEqual( expectedImpulse, 0.01 )
                expect( angularImpulse.z ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Doesn't move the object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:CalculateForceOffset( Vector( 0, 300, 0 ), Vector( 10, 0, 0 ) )

                local velocity = physObj:GetVelocity()
                expect( velocity ).to.equal( Vector( 0, 0, 0 ) )

                local spin = physObj:GetAngleVelocity()
                expect( spin ).to.equal( Vector( 0, 0, 0 ) )
            end
        },

        {
            name = "Still returns the impulses for a frozen object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( false )

                local center = physObj:LocalToWorld( physObj:GetMassCenter() )
                local linearImpulse, angularImpulse = physObj:CalculateForceOffset( Vector( 0, 300, 0 ), center + Vector( 10, 0, 0 ) )
                expect( linearImpulse.y ).to.aboutEqual( 300, 0.01 )
                expect( angularImpulse.z ).to.beGreaterThan( 0 )
            end
        },

        {
            name = "Treats a moving object as if it was still at its position from the previous tick",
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
                physObj:SetVelocity( Vector( 1000, 0, 0 ) )

                WaitForTicks( 5 )

                local center = physObj:LocalToWorld( physObj:GetMassCenter() )
                local _, angularImpulse = physObj:CalculateForceOffset( Vector( 0, 0, 300 ), center )

                local expectedImpulse = -math.deg( distancePerTick * 300 * metersPerUnit ^ 2 )
                expect( angularImpulse.x ).to.aboutEqual( 0, 0.1 )
                expect( angularImpulse.y ).to.aboutEqual( expectedImpulse, 0.1 )
                expect( angularImpulse.z ).to.aboutEqual( 0, 0.1 )

                done()
            end
        },

        {
            name = "Errors when the impulse is nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:CalculateForceOffset( nil, Vector( 0, 0, 0 ) )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'CalculateForceOffset' (Vector expected, got nil)" )
            end
        },

        {
            name = "Errors when the position is nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:CalculateForceOffset( Vector( 0, 0, 0 ), nil )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'CalculateForceOffset' (Vector expected, got nil)" )
            end
        },

        {
            name = "Errors when the position is missing",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:CalculateForceOffset( Vector( 0, 0, 0 ) )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'CalculateForceOffset' (Vector expected, got no value)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:CalculateForceOffset( Vector( 1, 2, 3 ), Vector( 0, 0, 0 ) )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
