--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:GetBoneCount",

    beforeEach = function( state )
        state.kleiner = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetBoneCount ).to.beA( "function" )
            end
        },

        {
            name = "Returns how many bones the model has",
            func = function( state )
                expect( state.kleiner:GetBoneCount() ).to.equal( 69 )
                expect( state.oilDrum:GetBoneCount() ).to.equal( 1 )
            end
        },

        {
            name = "Returns 0 for an entity without a model",
            func = function( state )
                local modelless = state.addEntity( "info_target" )
                expect( modelless:GetBoneCount() ).to.equal( 0 )
            end
        },

        {
            name = "Returns 0 for the world",
            func = function()
                expect( game.GetWorld():GetBoneCount() ).to.equal( 0 )
            end
        },

        {
            name = "Counts the new model's bones in the tick the model changes",
            func = function( state )
                state.kleiner:SetModel( "models/props_c17/oildrum001.mdl" )
                expect( state.kleiner:GetBoneCount() ).to.equal( 1 )
            end
        }
    }
} )
