--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:GetMoveParent",

    beforeEach = function( state )
        state.parent = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.child = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetMoveParent ).to.beA( "function" )
            end
        },

        {
            name = "Returns NULL for an entity without a parent",
            func = function( state )
                expect( state.child:GetMoveParent() ).to.equal( NULL )
            end
        },

        {
            name = "Returns the parent given to SetParent",
            func = function( state )
                state.child:SetParent( state.parent )
                expect( state.child:GetMoveParent() ).to.equal( state.parent )
            end
        },

        {
            name = "Returns the parent given to SetMoveParent",
            func = function( state )
                state.child:SetMoveParent( state.parent )
                expect( state.child:GetMoveParent() ).to.equal( state.parent )
            end
        }
    }
} )
