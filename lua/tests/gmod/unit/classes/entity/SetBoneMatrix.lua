--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:SetBoneMatrix",

    beforeEach = function( state )
        state.kleiner = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.headBone = state.kleiner:LookupBone( "ValveBiped.Bip01_Head1" )
    end,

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
                local before = state.kleiner:GetBonePosition( state.headBone )

                local matrix = Matrix()
                matrix:SetTranslation( Vector( 1, 2, 3 ) )
                state.kleiner:SetBoneMatrix( state.headBone, matrix )

                local sameTick = state.kleiner:GetBonePosition( state.headBone )
                expect( sameTick ).to.equal( before )

                WaitForTicks( 10 )
                local recalculated = state.kleiner:GetBonePosition( state.headBone )
                expect( recalculated:Distance( before ) ).to.aboutEqual( 0, 0.01 )

                done()
            end
        }
    }
} )
