--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:GetBoneSurfaceProp",

    beforeEach = function( state )
        state.kleiner = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.headBone = state.kleiner:LookupBone( "ValveBiped.Bip01_Head1" )

        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetBoneSurfaceProp ).to.beA( "function" )
            end
        },

        {
            name = "Returns the name of a bone's surface property",
            func = function( state )
                expect( state.kleiner:GetBoneSurfaceProp( state.headBone ) ).to.equal( "flesh" )
                expect( state.oilDrum:GetBoneSurfaceProp( 0 ) ).to.equal( "metal_barrel" )
            end
        },

        {
            name = "Returns the number 0 for a bone that doesn't exist",
            func = function( state )
                expect( state.kleiner:GetBoneSurfaceProp( state.kleiner:GetBoneCount() ) ).to.equal( 0 )
                expect( state.kleiner:GetBoneSurfaceProp( -1 ) ).to.equal( 0 )
            end
        },

        {
            name = "Returns an empty string for an entity without a model",
            func = function( state )
                local modelless = state.addEntity( "info_target" )
                expect( modelless:GetBoneSurfaceProp( 0 ) ).to.equal( "" )
            end
        },

        {
            name = "Returns an empty string for the world",
            func = function()
                expect( game.GetWorld():GetBoneSurfaceProp( 0 ) ).to.equal( "" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.kleiner:GetBoneSurfaceProp()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GetBoneSurfaceProp' (number expected, got no value)" )
            end
        }
    }
} )
