--- @type GLuaTest_TestGroup
return WithParentTools( {
    groupName = "Entity:GetTransmitWithParent",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetTransmitWithParent ).to.beA( "function" )
            end
        },

        {
            name = "Returns false by default",
            func = function( state )
                expect( state.child:GetTransmitWithParent() ).to.beFalse()
            end
        },

        {
            name = "Is not changed by setting a parent",
            func = function( state )
                state.child:SetParent( state.parent )
                expect( state.child:GetTransmitWithParent() ).to.beFalse()
            end
        }
    }
} )
