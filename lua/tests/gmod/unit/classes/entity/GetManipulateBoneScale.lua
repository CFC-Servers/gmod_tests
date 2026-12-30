--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:GetManipulateBoneScale",

    beforeEach = function( state )
        state.kleiner = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.headBone = state.kleiner:LookupBone( "ValveBiped.Bip01_Head1" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetManipulateBoneScale ).to.beA( "function" )
            end
        },

        {
            name = "Returns the default for a bone that was never manipulated",
            func = function( state )
                expect( state.kleiner:GetManipulateBoneScale( state.headBone ) ).to.equal( Vector( 1, 1, 1 ) )
            end
        },

        {
            name = "Only returns the manipulation of the given bone",
            func = function( state )
                state.kleiner:ManipulateBoneScale( state.headBone, Vector( 2, 3, 4 ) )

                expect( state.kleiner:GetManipulateBoneScale( state.headBone ) ).to.equal( Vector( 2, 3, 4 ) )
                expect( state.kleiner:GetManipulateBoneScale( state.headBone - 1 ) ).to.equal( Vector( 1, 1, 1 ) )
                expect( state.kleiner:GetManipulateBoneScale( state.headBone + 1 ) ).to.equal( Vector( 1, 1, 1 ) )
            end
        },

        {
            name = "Returns the default for a bone that doesn't exist",
            func = function( state )
                local pastEnd = state.kleiner:GetBoneCount()
                expect( state.kleiner:GetManipulateBoneScale( pastEnd ) ).to.equal( Vector( 1, 1, 1 ) )
            end
        },

        {
            name = "Returns the default for an entity without a model",
            func = function( state )
                local modelless = state.addEntity( "info_target" )
                expect( modelless:GetManipulateBoneScale( 0 ) ).to.equal( Vector( 1, 1, 1 ) )
            end
        },

        {
            name = "Ignores a missing argument until a bone is manipulated",
            func = function( state )
                expect( state.kleiner:GetManipulateBoneScale() ).to.equal( Vector( 1, 1, 1 ) )
            end
        },

        {
            name = "Errors when given no argument after a bone is manipulated",
            func = function( state )
                state.kleiner:ManipulateBoneScale( 0, Vector( 2, 3, 4 ) )

                local subject = function()
                    state.kleiner:GetManipulateBoneScale()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GetManipulateBoneScale' (number expected, got no value)" )
            end
        }
    }
} )
