--- @type GLuaTest_TestGroup
return WithParentTools( {
    groupName = "Entity:GetLocalAngles",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetLocalAngles ).to.beA( "function" )
            end
        },

        {
            name = "Returns the world angles without a parent",
            func = function( state )
                state.child:SetAngles( Angle( 10, 20, 30 ) )
                expect( state.child:GetLocalAngles() ).to.equal( Angle( 10, 20, 30 ) )
            end
        },

        {
            name = "Returns the angles relative to the parent",
            func = function( state )
                state.parent:SetAngles( Angle( 0, 90, 0 ) )
                state.child:SetAngles( Angle( 0, 120, 0 ) )
                state.child:SetParent( state.parent )
                expect( state.child:GetLocalAngles().y ).to.aboutEqual( 30, 0.01 )
            end
        },

        {
            name = "Does not change when the parent rotates",
            func = function( state )
                state.child:SetParent( state.parent )
                state.parent:SetAngles( Angle( 0, 90, 0 ) )
                expect( state.child:GetLocalAngles().y ).to.aboutEqual( 0, 0.01 )
            end
        }
    }
} )
