--- @type GLuaTest_TestGroup
return WithParentTools( {
    groupName = "Entity:GetParentPhysNum",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetParentPhysNum ).to.beA( "function" )
            end
        },

        {
            name = "Returns nil for an entity without a parent",
            func = function( state )
                local physNum = state.child:GetParentPhysNum()
                expect( physNum ).to.beNil()
            end
        },

        {
            name = "Returns nil on the server for an entity with a parent",
            func = function( state )
                state.child:SetParent( state.parent )

                local physNum = state.child:GetParentPhysNum()
                expect( physNum ).to.beNil()
            end
        }
    }
} )
