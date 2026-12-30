--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:GetParent",

    beforeEach = function( state )
        state.parent = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.child = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetParent ).to.beA( "function" )
            end
        },

        {
            name = "Returns NULL for an entity without a parent",
            func = function( state )
                expect( state.child:GetParent() ).to.equal( NULL )
            end
        },

        {
            name = "Returns the direct parent only",
            func = function( state )
                local grandchild = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
                state.child:SetParent( state.parent )
                grandchild:SetParent( state.child )

                expect( state.child:GetParent() ).to.equal( state.parent )
                expect( grandchild:GetParent() ).to.equal( state.child )
            end
        },

        {
            name = "Returns NULL when only the move parent is set",
            func = function( state )
                state.child:SetMoveParent( state.parent )
                expect( state.child:GetParent() ).to.equal( NULL )
            end
        }
    }
} )
