--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:GetBoneName",

    beforeEach = function( state )
        state.kleiner = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetBoneName ).to.beA( "function" )
            end
        },

        {
            name = "Returns the name of a bone, counting from 0",
            func = function( state )
                expect( state.kleiner:GetBoneName( 0 ) ).to.equal( "ValveBiped.Bip01_Pelvis" )
                expect( state.kleiner:GetBoneName( 1 ) ).to.equal( "ValveBiped.Bip01_Spine" )
                expect( state.oilDrum:GetBoneName( 0 ) ).to.equal( "static_prop" )
            end
        },

        {
            name = "Returns __INVALIDBONE__ for a bone that doesn't exist",
            func = function( state )
                local lastBone = state.kleiner:GetBoneCount() - 1

                expect( state.kleiner:GetBoneName( lastBone ) ).notTo.equal( "__INVALIDBONE__" )
                expect( state.kleiner:GetBoneName( lastBone + 1 ) ).to.equal( "__INVALIDBONE__" )
                expect( state.kleiner:GetBoneName( -1 ) ).to.equal( "__INVALIDBONE__" )
            end
        },

        {
            name = "Returns __INVALIDBONE__ for an entity without a model",
            func = function( state )
                local modelless = state.addEntity( "info_target" )
                expect( modelless:GetBoneName( 0 ) ).to.equal( "__INVALIDBONE__" )
            end
        },

        {
            name = "Rounds a fractional bone toward 0",
            func = function( state )
                expect( state.kleiner:GetBoneName( 1.9 ) ).to.equal( "ValveBiped.Bip01_Spine" )
                expect( state.kleiner:GetBoneName( -0.9 ) ).to.equal( "ValveBiped.Bip01_Pelvis" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.kleiner:GetBoneName()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GetBoneName' (number expected, got no value)" )
            end
        }
    }
} )
