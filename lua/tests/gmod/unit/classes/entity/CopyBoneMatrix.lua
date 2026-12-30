--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:CopyBoneMatrix",

    beforeEach = function( state )
        state.kleiner = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.headBone = state.kleiner:LookupBone( "ValveBiped.Bip01_Head1" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.CopyBoneMatrix ).to.beA( "function" )
            end
        },

        {
            name = "Writes the bone's transform to the given matrix",
            func = function( state )
                local matrix = Matrix()
                state.kleiner:CopyBoneMatrix( state.headBone, matrix )

                expect( matrix ).to.equal( state.kleiner:GetBoneMatrix( state.headBone ) )
            end
        },

        {
            name = "Leaves the matrix alone when the bone doesn't exist",
            func = function( state )
                local matrix = Matrix()
                matrix:SetTranslation( Vector( 1, 2, 3 ) )
                state.kleiner:CopyBoneMatrix( state.kleiner:GetBoneCount(), matrix )

                expect( matrix:GetTranslation() ).to.equal( Vector( 1, 2, 3 ) )
            end
        },

        {
            name = "Errors when only given a bone",
            func = function( state )
                local subject = function()
                    state.kleiner:CopyBoneMatrix( 0 )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'CopyBoneMatrix' (VMatrix expected, got no value)" )
            end
        }
    }
} )
