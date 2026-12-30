--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:GetAttachments",

    beforeEach = function( state )
        state.kleiner = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetAttachments ).to.beA( "function" )
            end
        },

        {
            name = "Returns the ID and name of each attachment, counting from 1",
            func = function( state )
                local attachments = state.kleiner:GetAttachments()

                expect( attachments[1] ).to.deepEqual( { id = 1, name = "eyes" } )
                expect( attachments[2] ).to.deepEqual( { id = 2, name = "lefteye" } )
            end
        },

        {
            name = "Returns an empty table for a model without attachments",
            func = function( state )
                expect( state.oilDrum:GetAttachments() ).to.deepEqual( {} )
            end
        },

        {
            name = "Returns an empty table for an entity without a model",
            func = function( state )
                local modelless = state.addEntity( "info_target" )
                expect( modelless:GetAttachments() ).to.deepEqual( {} )
            end
        }
    }
} )
