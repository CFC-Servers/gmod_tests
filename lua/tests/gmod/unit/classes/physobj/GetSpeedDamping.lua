--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetSpeedDamping",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetSpeedDamping ).to.beA( "function" )
            end
        },

        {
            name = "Returns only the linear damping",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetDamping( 1.5, 2.5 )

                local speedDamping = physObj:GetSpeedDamping()
                expect( speedDamping ).to.equal( 1.5 )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:GetSpeedDamping()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
