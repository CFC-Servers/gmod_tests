--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:BoneLength",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.BoneLength ).to.beA( "function" )
            end
        },

        {
            name = "Returns the distance between a bone and its parent",
            func = function( state )
                local ent = state.ent
                local headPos = ent:GetBonePosition( state.headBone )
                local neckPos = ent:GetBonePosition( ent:GetBoneParent( state.headBone ) )

                expect( ent:BoneLength( state.headBone ) ).to.aboutEqual( headPos:Distance( neckPos ), 0.01 )
            end
        },

        {
            name = "Returns 0 for the root bone",
            func = function( state )
                expect( state.ent:BoneLength( 0 ) ).to.equal( 0 )
            end
        },

        {
            name = "Returns 0 for bones attached to the root bone, even though they are apart",
            func = function( state )
                local ent = state.ent
                local spine = ent:LookupBone( "ValveBiped.Bip01_Spine" )
                expect( ent:GetBoneParent( spine ) ).to.equal( 0 )

                local spinePos = ent:GetBonePosition( spine )
                local pelvisPos = ent:GetBonePosition( 0 )
                expect( spinePos:Distance( pelvisPos ) ).to.beGreaterThan( 4 )

                expect( ent:BoneLength( spine ) ).to.equal( 0 )
            end
        },

        {
            name = "Returns nil for a bone that doesn't exist",
            func = function( state )
                local pastEnd = state.ent:BoneLength( state.ent:GetBoneCount() )
                expect( pastEnd ).to.beNil()

                local negative = state.ent:BoneLength( -1 )
                expect( negative ).to.beNil()
            end
        },

        {
            name = "Returns nil for an entity without a model",
            func = function( state )
                local length = state.modelless:BoneLength( 0 )
                expect( length ).to.beNil()
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.ent:BoneLength()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'BoneLength' (number expected, got no value)" )
            end
        }
    }
} )
