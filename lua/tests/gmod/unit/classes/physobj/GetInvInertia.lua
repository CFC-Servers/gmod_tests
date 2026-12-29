--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetInvInertia",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetInvInertia ).to.beA( "function" )
            end
        },

        {
            name = "Returns 1 divided by each component of the inertia",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetInertia( Vector( 1, 2, 4 ) )

                local invInertia = physObj:GetInvInertia()
                expect( invInertia.x ).to.aboutEqual( 1, 0.001 )
                expect( invInertia.y ).to.aboutEqual( 0.5, 0.001 )
                expect( invInertia.z ).to.aboutEqual( 0.25, 0.001 )
            end
        },

        {
            name = "Returns a zero Vector while the object is frozen",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( false )

                local invInertia = physObj:GetInvInertia()
                expect( invInertia ).to.equal( Vector( 0, 0, 0 ) )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:GetInvInertia()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
