--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:GetManipulateBoneJiggle",

    beforeEach = function( state )
        state.kleiner = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.headBone = state.kleiner:LookupBone( "ValveBiped.Bip01_Head1" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetManipulateBoneJiggle ).to.beA( "function" )
            end
        },

        {
            name = "Returns the default for a bone that was never manipulated",
            func = function( state )
                expect( state.kleiner:GetManipulateBoneJiggle( state.headBone ) ).to.equal( 0 )
            end
        },

        {
            name = "Only returns the manipulation of the given bone",
            func = function( state )
                state.kleiner:ManipulateBoneJiggle( state.headBone, 2 )

                expect( state.kleiner:GetManipulateBoneJiggle( state.headBone ) ).to.equal( 2 )
                expect( state.kleiner:GetManipulateBoneJiggle( state.headBone - 1 ) ).to.equal( 0 )
                expect( state.kleiner:GetManipulateBoneJiggle( state.headBone + 1 ) ).to.equal( 0 )
            end
        },

        {
            name = "Returns the default for a bone that doesn't exist",
            func = function( state )
                local pastEnd = state.kleiner:GetBoneCount()
                expect( state.kleiner:GetManipulateBoneJiggle( pastEnd ) ).to.equal( 0 )
            end
        },

        {
            name = "Returns the default for an entity without a model",
            func = function( state )
                local modelless = state.addEntity( "info_target" )
                expect( modelless:GetManipulateBoneJiggle( 0 ) ).to.equal( 0 )
            end
        },

        {
            name = "Ignores a missing argument until a bone is manipulated",
            func = function( state )
                expect( state.kleiner:GetManipulateBoneJiggle() ).to.equal( 0 )
            end
        },

        {
            name = "Errors when given no argument after a bone is manipulated",
            func = function( state )
                state.kleiner:ManipulateBoneJiggle( 0, 2 )

                local subject = function()
                    state.kleiner:GetManipulateBoneJiggle()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GetManipulateBoneJiggle' (number expected, got no value)" )
            end
        }
    }
} )
