--- @type GLuaTest_TestGroup
return WithParentTools( {
    groupName = "Entity:GetMoveParent",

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
