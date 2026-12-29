--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:SetBoneMatrix",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.SetBoneMatrix ).to.beA( "function" )
            end
        },

        {
            name = "Does nothing on the server",
            async = true,
            coroutine = true,
            func = function( state )
                local before = state.ent:GetBonePosition( state.headBone )

                local matrix = Matrix()
                matrix:SetTranslation( Vector( 1, 2, 3 ) )
                state.ent:SetBoneMatrix( state.headBone, matrix )

                local sameTick = state.ent:GetBonePosition( state.headBone )
                expect( sameTick ).to.equal( before )

                WaitForTicks( 10 )
                local recalculated = state.ent:GetBonePosition( state.headBone )
                expect( recalculated:Distance( before ) ).to.aboutEqual( 0, 0.01 )

                done()
            end
        }
    }
} )
