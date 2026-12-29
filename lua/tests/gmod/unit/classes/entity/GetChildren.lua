--- @type GLuaTest_TestGroup
return WithParentTools( {
    groupName = "Entity:GetChildren",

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
                state.newest = MakeTestEntity( nil, nil, true, true )
                state.child:SetParent( state.parent )
                state.newest:SetParent( state.parent )

                local children = state.parent:GetChildren()
                expect( #children ).to.equal( 2 )
                expect( children[1] ).to.equal( state.newest )
                expect( children[2] ).to.equal( state.child )
            end,

            cleanup = function( state )
                SafeRemoveEntity( state.newest )
            end
        },

        {
            name = "Does not include the children of its children",
            func = function( state )
                state.grandchild = MakeTestEntity( nil, nil, true, true )
                state.child:SetParent( state.parent )
                state.grandchild:SetParent( state.child )

                local children = state.parent:GetChildren()
                expect( #children ).to.equal( 1 )
                expect( children[1] ).to.equal( state.child )
            end,

            cleanup = function( state )
                SafeRemoveEntity( state.grandchild )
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
