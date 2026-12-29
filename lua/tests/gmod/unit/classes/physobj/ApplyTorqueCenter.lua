--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:ApplyTorqueCenter",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.ApplyTorqueCenter ).to.beA( "function" )
            end
        },

        {
            name = "Changes the angular velocity by the impulse divided by the inertia",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetInertia( Vector( 1, 2, 4 ) )
                physObj:ApplyTorqueCenter( Vector( 10, 20, 40 ) )

                local spin = physObj:GetAngleVelocity()
                expect( spin.x ).to.aboutEqual( 10, 0.01 )
                expect( spin.y ).to.aboutEqual( 10, 0.01 )
                expect( spin.z ).to.aboutEqual( 10, 0.01 )
            end
        },

        {
            name = "Adds to the current angular velocity",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetInertia( Vector( 1, 1, 1 ) )
                physObj:SetAngleVelocity( Vector( 1, 2, 3 ) )
                physObj:ApplyTorqueCenter( Vector( 10, 0, 0 ) )

                local spin = physObj:GetAngleVelocity()
                expect( spin.x ).to.aboutEqual( 11, 0.01 )
                expect( spin.y ).to.aboutEqual( 2, 0.01 )
                expect( spin.z ).to.aboutEqual( 3, 0.01 )
            end
        },

        {
            name = "Uses world directions when the object is rotated",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetInertia( Vector( 1, 1, 1 ) )
                physObj:SetAngles( Angle( 0, 90, 0 ) )
                physObj:ApplyTorqueCenter( Vector( 30, 0, 0 ) )

                local spin = physObj:GetAngleVelocity()
                expect( spin.x ).to.aboutEqual( 0, 0.01 )
                expect( spin.y ).to.aboutEqual( -30, 0.01 )
                expect( spin.z ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Doesn't change the linear velocity",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:ApplyTorqueCenter( Vector( 10, 20, 30 ) )

                local velocity = physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( 0, 0.01 )
                expect( velocity.y ).to.aboutEqual( 0, 0.01 )
                expect( velocity.z ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Wakes a sleeping object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Sleep()
                physObj:ApplyTorqueCenter( Vector( 10, 0, 0 ) )

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beFalse()
            end
        },

        {
            name = "Does nothing to a frozen object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( false )
                physObj:ApplyTorqueCenter( Vector( 10, 20, 30 ) )
                physObj:EnableMotion( true )

                local spin = physObj:GetAngleVelocity()
                expect( spin.x ).to.aboutEqual( 0, 0.01 )
                expect( spin.y ).to.aboutEqual( 0, 0.01 )
                expect( spin.z ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Errors when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:ApplyTorqueCenter( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'ApplyTorqueCenter' (Vector expected, got nil)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:ApplyTorqueCenter()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'ApplyTorqueCenter' (Vector expected, got no value)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:ApplyTorqueCenter( Vector( 1, 2, 3 ) )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
