--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:__tostring",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.__tostring ).to.beA( "function" )
            end
        },

        {
            name = "Returns the name and entity index",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local text = tostring( physObj )
                local expected = "PhysObject [models/props_c17/oildrum001.mdl][Entity " .. state.ent:EntIndex() .. "]"
                expect( text ).to.equal( expected )
            end
        },

        {
            name = "Returns the name and index of the world",
            func = function()
                local physObj = game.GetWorld():GetPhysicsObject()

                local text = tostring( physObj )
                expect( text ).to.equal( "PhysObject [world][Entity 0]" )
            end
        },

        {
            name = "Returns a NULL name after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                state.ent:PhysicsDestroy()

                local text = tostring( physObj )
                expect( text ).to.equal( "[NULL PhysObject]" )
            end
        }
    }
}, { shouldSpawn = true } )
