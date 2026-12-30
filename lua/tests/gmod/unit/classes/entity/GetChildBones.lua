--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:GetChildBones",

    beforeEach = function( state )
        state.kleiner = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
    end,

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
                local kleiner = state.kleiner
                local expected = {
                    kleiner:LookupBone( "ValveBiped.Bip01_Spine" ),
                    kleiner:LookupBone( "ValveBiped.Bip01_R_Thigh" ),
                    kleiner:LookupBone( "ValveBiped.Bip01_L_Thigh" )
                }

                expect( kleiner:GetChildBones( 0 ) ).to.deepEqual( expected )
            end
        },

        {
            name = "Returns an empty table for a bone without children",
            func = function( state )
                expect( state.oilDrum:GetChildBones( 0 ) ).to.deepEqual( {} )
            end
        },

        {
            name = "Returns the root bone for -1",
            func = function( state )
                expect( state.kleiner:GetChildBones( -1 ) ).to.deepEqual( { 0 } )
            end
        },

        {
            name = "Returns an empty table for the first bone past the end, and nil after that",
            func = function( state )
                local boneCount = state.kleiner:GetBoneCount()

                expect( state.kleiner:GetChildBones( boneCount ) ).to.deepEqual( {} )

                local pastEnd = state.kleiner:GetChildBones( boneCount + 1 )
                expect( pastEnd ).to.beNil()
            end
        },

        {
            name = "Returns nil for an entity without a model",
            func = function( state )
                local modelless = state.addEntity( "info_target" )
                local children = modelless:GetChildBones( 0 )
                expect( children ).to.beNil()
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.kleiner:GetChildBones()
                end

                expect( subject ).to.errWith( "attempt to compare number with nil" )
            end
        }
    }
} )
