--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetIndex",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetIndex ).to.beA( "function" )
            end
        },

        {
            name = "Returns 0 for the only physics object of an entity",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local index = physObj:GetIndex()
                expect( index ).to.equal( 0 )
            end
        },

        {
            name = "Returns the number used with Entity:GetPhysicsObjectNum",
            func = function( state )
                state.ragdoll = MakeTestEntity( "prop_ragdoll", "models/kleiner.mdl", true )

                local first = state.ragdoll:GetPhysicsObjectNum( 0 )
                expect( first:GetIndex() ).to.equal( 0 )

                local sixth = state.ragdoll:GetPhysicsObjectNum( 5 )
                expect( sixth:GetIndex() ).to.equal( 5 )
            end,
            cleanup = function( state )
                SafeRemoveEntity( state.ragdoll )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:GetIndex()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
