--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:TranslatePhysBoneToBone",

    beforeEach = function( state )
        state.kleiner = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.TranslatePhysBoneToBone ).to.beA( "function" )
            end
        },

        {
            name = "Returns the bone that a physics object is attached to",
            func = function( state )
                local spine = state.kleiner:LookupBone( "ValveBiped.Bip01_Spine2" )

                expect( state.kleiner:TranslatePhysBoneToBone( 0 ) ).to.equal( 0 )
                expect( state.kleiner:TranslatePhysBoneToBone( 1 ) ).to.equal( spine )
            end
        },

        {
            name = "Returns -1 for a prop with one physics object",
            func = function( state )
                expect( state.oilDrum:GetPhysicsObjectCount() ).to.equal( 1 )
                expect( state.oilDrum:TranslatePhysBoneToBone( 0 ) ).to.equal( -1 )
            end
        },

        {
            name = "Returns the bone for a model made with several physics objects, even if the entity only has one",
            func = function( state )
                local headcrab = state.addEntity( "prop_physics", "models/headcrabclassic.mdl" )

                expect( headcrab:GetPhysicsObjectCount() ).to.equal( 1 )
                expect( headcrab:TranslatePhysBoneToBone( 0 ) ).to.equal( 0 )
                expect( headcrab:TranslatePhysBoneToBone( 1 ) ).to.equal( 15 )
            end
        },

        {
            name = "Returns 0 for physics objects past the model's last one, and -1 from 32 on",
            func = function( state )
                expect( state.kleiner:TranslatePhysBoneToBone( 15 ) ).to.equal( 0 )
                expect( state.oilDrum:TranslatePhysBoneToBone( 1 ) ).to.equal( 0 )
                expect( state.oilDrum:TranslatePhysBoneToBone( 31 ) ).to.equal( 0 )
                expect( state.oilDrum:TranslatePhysBoneToBone( 32 ) ).to.equal( -1 )
            end
        },

        {
            name = "Returns -1 for a negative physics object",
            func = function( state )
                expect( state.kleiner:TranslatePhysBoneToBone( -1 ) ).to.equal( -1 )
            end
        },

        {
            name = "Returns nil for an entity without a model",
            func = function( state )
                local modelless = state.addEntity( "info_target" )
                local bone = modelless:TranslatePhysBoneToBone( 0 )
                expect( bone ).to.beNil()
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.kleiner:TranslatePhysBoneToBone()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'TranslatePhysBoneToBone' (number expected, got no value)" )
            end
        }
    }
} )
