--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:CopyBoneMatrix",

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
                state.ent:CopyBoneMatrix( state.headBone, matrix )

                expect( matrix ).to.equal( state.ent:GetBoneMatrix( state.headBone ) )
            end
        },

        {
            name = "Leaves the matrix alone when the bone doesn't exist",
            func = function( state )
                local matrix = Matrix()
                matrix:SetTranslation( Vector( 1, 2, 3 ) )
                state.ent:CopyBoneMatrix( state.ent:GetBoneCount(), matrix )

                expect( matrix:GetTranslation() ).to.equal( Vector( 1, 2, 3 ) )
            end
        },

        {
            name = "Errors when only given a bone",
            func = function( state )
                local subject = function()
                    state.ent:CopyBoneMatrix( 0 )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'CopyBoneMatrix' (VMatrix expected, got no value)" )
            end
        }
    }
} )
