--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetRotDamping",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetRotDamping ).to.beA( "function" )
            end
        },

        {
            name = "Returns only the angular damping",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetDamping( 1.5, 2.5 )

                local rotDamping = physObj:GetRotDamping()
                expect( rotDamping ).to.equal( 2.5 )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:GetRotDamping()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
