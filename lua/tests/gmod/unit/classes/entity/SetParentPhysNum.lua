--- @type GLuaTest_TestGroup
return WithParentTools( {
    groupName = "Entity:SetParentPhysNum",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.SetParentPhysNum ).to.beA( "function" )
            end
        },

        {
            name = "Does nothing on the server",
            func = function( state )
                state.child:SetParent( state.parent )
                state.child:SetParentPhysNum( 3 )

                local physNum = state.child:GetParentPhysNum()
                expect( physNum ).to.beNil()
                expect( state.child:GetParentAttachment() ).to.equal( 0 )
            end
        }
    }
} )
