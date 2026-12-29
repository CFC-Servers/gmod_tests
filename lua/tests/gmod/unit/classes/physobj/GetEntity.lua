--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetEntity",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetEntity ).to.beA( "function" )
            end
        },

        {
            name = "Returns the entity that owns the physics object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local ent = physObj:GetEntity()
                expect( ent ).to.equal( state.ent )
            end
        },

        {
            name = "Returns the world entity for the world",
            func = function()
                local world = game.GetWorld()
                local physObj = world:GetPhysicsObject()

                local ent = physObj:GetEntity()
                expect( ent ).to.equal( world )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:GetEntity()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
