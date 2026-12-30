--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:BoneHasFlag",

    beforeEach = function( state )
        state.kleiner = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.headBone = state.kleiner:LookupBone( "ValveBiped.Bip01_Head1" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.BoneHasFlag ).to.beA( "function" )
            end
        },

        {
            name = "Returns whether the bone has the flag",
            func = function( state )
                expect( state.kleiner:BoneHasFlag( state.headBone, BONE_USED_BY_HITBOX ) ).to.beTrue()
                expect( state.kleiner:BoneHasFlag( state.headBone, BONE_PHYSICALLY_SIMULATED ) ).to.beFalse()
            end
        },

        {
            name = "Returns true when the bone has any of the combined flags",
            func = function( state )
                local flags = bit.bor( BONE_USED_BY_HITBOX, BONE_PHYSICALLY_SIMULATED )
                expect( state.kleiner:BoneHasFlag( state.headBone, flags ) ).to.beTrue()
            end
        },

        {
            name = "Returns false for a flag of 0",
            func = function( state )
                expect( state.kleiner:BoneHasFlag( state.headBone, 0 ) ).to.beFalse()
            end
        },

        {
            name = "Returns nil for a bone that doesn't exist",
            func = function( state )
                local pastEnd = state.kleiner:BoneHasFlag( state.kleiner:GetBoneCount(), BONE_USED_BY_ANYTHING )
                expect( pastEnd ).to.beNil()
            end
        },

        {
            name = "Returns nil for an entity without a model",
            func = function( state )
                local modelless = state.addEntity( "info_target" )
                local hasFlag = modelless:BoneHasFlag( 0, BONE_USED_BY_ANYTHING )
                expect( hasFlag ).to.beNil()
            end
        },

        {
            name = "Errors when only given a bone",
            func = function( state )
                local subject = function()
                    state.kleiner:BoneHasFlag( 0 )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'BoneHasFlag' (number expected, got no value)" )
            end
        }
    }
} )
