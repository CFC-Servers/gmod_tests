--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetDamping",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetDamping ).to.beA( "function" )
            end
        },

        {
            name = "Returns 0 for both values on a newly spawned prop",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local linear, angular = physObj:GetDamping()
                expect( linear ).to.equal( 0 )
                expect( angular ).to.equal( 0 )
            end
        },

        {
            name = "Returns the linear damping, then the angular damping",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetDamping( 1.5, 2.5 )

                local linear, angular = physObj:GetDamping()
                expect( linear ).to.equal( 1.5 )
                expect( angular ).to.equal( 2.5 )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:GetDamping()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
