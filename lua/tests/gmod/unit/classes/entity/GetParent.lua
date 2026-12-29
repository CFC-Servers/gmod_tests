--- @type GLuaTest_TestGroup
return WithParentTools( {
    groupName = "Entity:GetParent",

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
                state.grandchild = MakeTestEntity( nil, nil, true, true )
                state.child:SetParent( state.parent )
                state.grandchild:SetParent( state.child )

                expect( state.child:GetParent() ).to.equal( state.parent )
                expect( state.grandchild:GetParent() ).to.equal( state.child )
            end,

            cleanup = function( state )
                SafeRemoveEntity( state.grandchild )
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
