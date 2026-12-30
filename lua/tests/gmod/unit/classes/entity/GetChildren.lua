--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:GetChildren",

    beforeEach = function( state )
        state.parent = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.child = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetChildren ).to.beA( "function" )
            end
        },

        {
            name = "Returns an empty table for an entity without children",
            func = function( state )
                expect( state.parent:GetChildren() ).to.deepEqual( {} )
            end
        },

        {
            name = "Returns the newest child first",
            func = function( state )
                local newest = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
                state.child:SetParent( state.parent )
                newest:SetParent( state.parent )

                local children = state.parent:GetChildren()
                expect( #children ).to.equal( 2 )
                expect( children[1] ).to.equal( newest )
                expect( children[2] ).to.equal( state.child )
            end
        },

        {
            name = "Does not include the children of its children",
            func = function( state )
                local grandchild = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
                state.child:SetParent( state.parent )
                grandchild:SetParent( state.child )

                local children = state.parent:GetChildren()
                expect( #children ).to.equal( 1 )
                expect( children[1] ).to.equal( state.child )
            end
        },

        {
            name = "Includes children that only have a move parent",
            func = function( state )
                state.child:SetMoveParent( state.parent )

                local children = state.parent:GetChildren()
                expect( children[1] ).to.equal( state.child )
            end
        },

        {
            name = "Does not include a child after it is unparented",
            func = function( state )
                state.child:SetParent( state.parent )
                state.child:SetParent( nil )
                expect( state.parent:GetChildren() ).to.deepEqual( {} )
            end
        }
    }
} )
