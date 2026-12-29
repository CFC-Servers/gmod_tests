--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:GetBoneCount",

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
                expect( state.ent:GetBoneCount() ).to.equal( 69 )
                expect( state.prop:GetBoneCount() ).to.equal( 1 )
            end
        },

        {
            name = "Returns 0 for an entity without a model",
            func = function( state )
                expect( state.modelless:GetBoneCount() ).to.equal( 0 )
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
                state.ent:SetModel( "models/props_c17/oildrum001.mdl" )
                expect( state.ent:GetBoneCount() ).to.equal( 1 )
            end
        }
    }
} )
