--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:GetChildBones",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetChildBones ).to.beA( "function" )
            end
        },

        {
            name = "Returns the bones that are directly attached to a bone",
            func = function( state )
                local ent = state.ent
                local expected = {
                    ent:LookupBone( "ValveBiped.Bip01_Spine" ),
                    ent:LookupBone( "ValveBiped.Bip01_R_Thigh" ),
                    ent:LookupBone( "ValveBiped.Bip01_L_Thigh" )
                }

                expect( ent:GetChildBones( 0 ) ).to.deepEqual( expected )
            end
        },

        {
            name = "Returns an empty table for a bone without children",
            func = function( state )
                expect( state.prop:GetChildBones( 0 ) ).to.deepEqual( {} )
            end
        },

        {
            name = "Returns the root bone for -1",
            func = function( state )
                expect( state.ent:GetChildBones( -1 ) ).to.deepEqual( { 0 } )
            end
        },

        {
            name = "Returns an empty table for the first bone past the end, and nil after that",
            func = function( state )
                local boneCount = state.ent:GetBoneCount()

                expect( state.ent:GetChildBones( boneCount ) ).to.deepEqual( {} )

                local pastEnd = state.ent:GetChildBones( boneCount + 1 )
                expect( pastEnd ).to.beNil()
            end
        },

        {
            name = "Returns nil for an entity without a model",
            func = function( state )
                local children = state.modelless:GetChildBones( 0 )
                expect( children ).to.beNil()
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.ent:GetChildBones()
                end

                expect( subject ).to.errWith( "attempt to compare number with nil" )
            end
        }
    }
} )
