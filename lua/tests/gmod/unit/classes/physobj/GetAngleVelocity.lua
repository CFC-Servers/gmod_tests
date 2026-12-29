--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetAngleVelocity",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetAngleVelocity ).to.beA( "function" )
            end
        },

        {
            name = "Returns a zero vector for a newly spawned prop",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local spin = physObj:GetAngleVelocity()
                expect( spin ).to.equal( Vector( 0, 0, 0 ) )
            end
        },

        {
            name = "Returns a copy",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetAngleVelocity( Vector( 1, 2, 3 ) )

                local copy = physObj:GetAngleVelocity()
                copy.x = 99

                local spin = physObj:GetAngleVelocity()
                expect( spin.x ).to.aboutEqual( 1, 0.01 )
            end
        },

        {
            name = "Returns the spin in local space",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetAngles( Angle( 0, 90, 0 ) )
                physObj:SetInertia( Vector( 1, 1, 1 ) )
                physObj:ApplyTorqueCenter( Vector( 30, 0, 0 ) )

                local spin = physObj:GetAngleVelocity()
                expect( spin.x ).to.aboutEqual( 0, 0.01 )
                expect( spin.y ).to.aboutEqual( -30, 0.01 )
                expect( spin.z ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:GetAngleVelocity()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
