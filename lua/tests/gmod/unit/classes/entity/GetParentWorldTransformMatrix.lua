--- @type GLuaTest_TestGroup
return WithParentTools( {
    groupName = "Entity:GetParentWorldTransformMatrix",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetParentWorldTransformMatrix ).to.beA( "function" )
            end
        },

        {
            name = "Returns an identity matrix for an entity without a parent",
            func = function( state )
                local matrix = state.child:GetParentWorldTransformMatrix()
                expect( matrix:IsIdentity() ).to.beTrue()
            end
        },

        {
            name = "Returns the transform of the parent",
            func = function( state )
                state.parent:SetAngles( Angle( 0, 90, 0 ) )
                state.child:SetParent( state.parent )

                local matrix = state.child:GetParentWorldTransformMatrix()
                expect( matrix ).to.equal( state.parent:GetWorldTransformMatrix() )
            end
        },

        {
            name = "Returns the transform of the attachment",
            func = function( state )
                state.child:SetParent( state.parent, state.eyes )

                local matrix = state.child:GetParentWorldTransformMatrix()
                local eyesPos = state.parent:GetAttachment( state.eyes ).Pos
                expect( matrix:GetTranslation():Distance( eyesPos ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Returns the transform of a followed bone",
            func = function( state )
                state.child:FollowBone( state.parent, state.headBone )

                local matrix = state.child:GetParentWorldTransformMatrix()
                local headPos = state.parent:GetBonePosition( state.headBone )
                expect( matrix:GetTranslation():Distance( headPos ) ).to.aboutEqual( 0, 0.01 )
            end
        }
    }
} )
