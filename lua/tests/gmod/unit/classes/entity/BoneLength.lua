--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:BoneLength",

    beforeEach = function( state )
        state.kleiner = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.headBone = state.kleiner:LookupBone( "ValveBiped.Bip01_Head1" )
    end,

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
                local kleiner = state.kleiner
                local headPos = kleiner:GetBonePosition( state.headBone )
                local neckPos = kleiner:GetBonePosition( kleiner:GetBoneParent( state.headBone ) )

                expect( kleiner:BoneLength( state.headBone ) ).to.aboutEqual( headPos:Distance( neckPos ), 0.01 )
            end
        },

        {
            name = "Returns 0 for the root bone",
            func = function( state )
                expect( state.kleiner:BoneLength( 0 ) ).to.equal( 0 )
            end
        },

        {
            name = "Returns 0 for bones attached to the root bone, even though they are apart",
            func = function( state )
                local kleiner = state.kleiner
                local spine = kleiner:LookupBone( "ValveBiped.Bip01_Spine" )
                expect( kleiner:GetBoneParent( spine ) ).to.equal( 0 )

                local spinePos = kleiner:GetBonePosition( spine )
                local pelvisPos = kleiner:GetBonePosition( 0 )
                expect( spinePos:Distance( pelvisPos ) ).to.beGreaterThan( 4 )

                expect( kleiner:BoneLength( spine ) ).to.equal( 0 )
            end
        },

        {
            name = "Returns nil for a bone that doesn't exist",
            func = function( state )
                local pastEnd = state.kleiner:BoneLength( state.kleiner:GetBoneCount() )
                expect( pastEnd ).to.beNil()

                local negative = state.kleiner:BoneLength( -1 )
                expect( negative ).to.beNil()
            end
        },

        {
            name = "Returns nil for an entity without a model",
            func = function( state )
                local modelless = state.addEntity( "info_target" )
                local length = modelless:BoneLength( 0 )
                expect( length ).to.beNil()
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.kleiner:BoneLength()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'BoneLength' (number expected, got no value)" )
            end
        }
    }
} )
