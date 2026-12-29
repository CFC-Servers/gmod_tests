--- @type GLuaTest_TestGroup
return WithParentTools( {
    groupName = "Entity:GetWorldTransformMatrix",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetWorldTransformMatrix ).to.beA( "function" )
            end
        },

        {
            name = "Returns the position and angles of the entity",
            func = function( state )
                state.parent:SetAngles( Angle( 10, 20, 30 ) )
                local matrix = state.parent:GetWorldTransformMatrix()

                expect( matrix:GetTranslation() ).to.equal( Vector( 100, 0, 1000 ) )
                expect( matrix:GetAngles():IsEqualTol( Angle( 10, 20, 30 ), 0.01 ) ).to.beTrue()
            end
        },

        {
            name = "Returns the world position of a child",
            func = function( state )
                state.child:SetParent( state.parent )

                local matrix = state.child:GetWorldTransformMatrix()
                expect( matrix:GetTranslation():Distance( Vector( 150, 0, 1000 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Ignores the model scale",
            func = function( state )
                state.parent:SetModelScale( 2 )

                local scale = state.parent:GetWorldTransformMatrix():GetScale()
                expect( scale:Distance( Vector( 1, 1, 1 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        }
    }
} )
