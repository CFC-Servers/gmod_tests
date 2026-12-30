--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:ManipulateBoneJiggle",

    beforeEach = function( state )
        state.kleiner = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.headBone = state.kleiner:LookupBone( "ValveBiped.Bip01_Head1" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.ManipulateBoneJiggle ).to.beA( "function" )
            end
        },

        {
            name = "Stores jiggle types that don't exist",
            func = function( state )
                state.kleiner:ManipulateBoneJiggle( 0, 3 )
                expect( state.kleiner:GetManipulateBoneJiggle( 0 ) ).to.equal( 3 )
            end
        },

        {
            name = "Wraps the jiggle type at 256",
            func = function( state )
                state.kleiner:ManipulateBoneJiggle( 0, 257 )
                expect( state.kleiner:GetManipulateBoneJiggle( 0 ) ).to.equal( 1 )

                state.kleiner:ManipulateBoneJiggle( 0, -1 )
                expect( state.kleiner:GetManipulateBoneJiggle( 0 ) ).to.equal( 255 )
            end
        },

        {
            name = "Wraps the bone at 256, so bone 256 changes bone 0",
            func = function( state )
                state.kleiner:ManipulateBoneJiggle( 256, 2 )
                expect( state.kleiner:GetManipulateBoneJiggle( 0 ) ).to.equal( 2 )
            end
        },

        {
            name = "Does nothing to an entity without a model",
            func = function( state )
                local modelless = state.addEntity( "info_target" )
                modelless:ManipulateBoneJiggle( 0, 1 )
                expect( modelless:GetManipulateBoneJiggle( 0 ) ).to.equal( 0 )
            end
        },

        {
            name = "Still applies on the server when networking is disabled",
            func = function( state )
                state.kleiner:ManipulateBoneJiggle( state.headBone, 1, false )
                expect( state.kleiner:GetManipulateBoneJiggle( state.headBone ) ).to.equal( 1 )
            end
        },

        {
            name = "Errors when only given a bone",
            func = function( state )
                local subject = function()
                    state.kleiner:ManipulateBoneJiggle( 0 )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'ManipulateBoneJiggle' (number expected, got no value)" )
            end
        }
    }
} )
