--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:SetDamping",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.SetDamping ).to.beA( "function" )
            end
        },

        {
            name = "Sets the linear and angular damping",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetDamping( 1.5, 2.5 )

                local linear, angular = physObj:GetDamping()
                expect( linear ).to.equal( 1.5 )
                expect( angular ).to.equal( 2.5 )
            end
        },

        {
            name = "Accepts negative damping",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetDamping( -1, -2 )

                local linear, angular = physObj:GetDamping()
                expect( linear ).to.equal( -1 )
                expect( angular ).to.equal( -2 )
            end
        },

        {
            name = "Converts numeric strings to numbers",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetDamping( "4", "5" )

                local linear, angular = physObj:GetDamping()
                expect( linear ).to.equal( 4 )
                expect( angular ).to.equal( 5 )
            end
        },

        {
            name = "Keeps the damping when the mass changes",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetDamping( 4, 5 )
                physObj:SetMass( 77 )

                local linear, angular = physObj:GetDamping()
                expect( linear ).to.equal( 4 )
                expect( angular ).to.equal( 5 )
            end
        },

        {
            name = "Changes nothing when the angular damping is missing",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetDamping( 4, 5 )
                pcall( physObj.SetDamping, physObj, 3 )

                local linear, angular = physObj:GetDamping()
                expect( linear ).to.equal( 4 )
                expect( angular ).to.equal( 5 )
            end
        },

        {
            name = "Errors when the linear damping is nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetDamping( nil, 1 )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetDamping' (number expected, got nil)" )
            end
        },

        {
            name = "Errors when the angular damping is nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetDamping( 1, nil )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'SetDamping' (number expected, got nil)" )
            end
        },

        {
            name = "Errors when the angular damping is missing",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetDamping( 3 )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'SetDamping' (number expected, got no value)" )
            end
        },

        {
            name = "Slows a moving object down when gravity is enabled",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableDrag( false )
                physObj:EnableCollisions( false )
                physObj:SetDamping( 5, 5 )
                physObj:SetVelocity( Vector( 100, 0, 0 ) )
                physObj:SetAngleVelocity( Vector( 0, 0, 100 ) )

                WaitForTicks( 20 )

                local speed = physObj:GetVelocity().x
                expect( speed ).to.beBetween( 1, 50 )

                local spin = physObj:GetAngleVelocity().z
                expect( spin ).to.beBetween( 1, 50 )

                done()
            end
        },

        {
            name = "Does nothing to a moving object when gravity is disabled",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableDrag( false )
                physObj:EnableCollisions( false )
                physObj:SetDamping( 5, 5 )
                physObj:SetVelocity( Vector( 100, 0, 0 ) )
                physObj:SetAngleVelocity( Vector( 0, 0, 100 ) )

                WaitForTicks( 20 )

                local speed = physObj:GetVelocity().x
                expect( speed ).to.aboutEqual( 100, 0.1 )

                local spin = physObj:GetAngleVelocity().z
                expect( spin ).to.aboutEqual( 100, 0.1 )

                done()
            end
        },

        {
            name = "Speeds a moving object up when the damping is negative",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableDrag( false )
                physObj:EnableCollisions( false )
                physObj:SetDamping( -5, 0 )
                physObj:SetVelocity( Vector( 100, 0, 0 ) )

                WaitForTicks( 20 )

                local speed = physObj:GetVelocity().x
                expect( speed ).to.beGreaterThan( 150 )

                done()
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:SetDamping( 1, 1 )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
