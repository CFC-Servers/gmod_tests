--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:TranslateBoneToPhysBone",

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
                expect( meta.TranslateBoneToPhysBone ).to.beA( "function" )
            end
        },

        {
            name = "Returns the physics object that a bone belongs to",
            func = function( state )
                local physBone = state.kleiner:TranslateBoneToPhysBone( state.headBone )
                expect( state.kleiner:TranslatePhysBoneToBone( physBone ) ).to.equal( state.headBone )
            end
        },

        {
            name = "Returns the physics object of the nearest parent for a bone without its own",
            func = function( state )
                local kleiner = state.kleiner
                local forward = kleiner:LookupBone( "ValveBiped.forward" )
                expect( kleiner:GetBoneParent( forward ) ).to.equal( state.headBone )

                local headPhysBone = kleiner:TranslateBoneToPhysBone( state.headBone )
                expect( kleiner:TranslateBoneToPhysBone( forward ) ).to.equal( headPhysBone )
            end
        },

        {
            name = "Returns 0 for the only bone of a prop",
            func = function( state )
                expect( state.oilDrum:TranslateBoneToPhysBone( 0 ) ).to.equal( 0 )
            end
        },

        {
            name = "Returns -1 for a bone that doesn't exist",
            func = function( state )
                expect( state.kleiner:TranslateBoneToPhysBone( state.kleiner:GetBoneCount() ) ).to.equal( -1 )
                expect( state.kleiner:TranslateBoneToPhysBone( -1 ) ).to.equal( -1 )
            end
        },

        {
            name = "Returns -1 for an entity without a model",
            func = function( state )
                local modelless = state.addEntity( "info_target" )
                expect( modelless:TranslateBoneToPhysBone( 0 ) ).to.equal( -1 )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.kleiner:TranslateBoneToPhysBone()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'TranslateBoneToPhysBone' (number expected, got no value)" )
            end
        }
    }
} )
