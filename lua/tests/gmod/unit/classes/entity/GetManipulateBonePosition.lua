--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:GetManipulateBonePosition",

    beforeEach = function( state )
        state.kleiner = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.headBone = state.kleiner:LookupBone( "ValveBiped.Bip01_Head1" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetManipulateBonePosition ).to.beA( "function" )
            end
        },

        {
            name = "Returns the default for a bone that was never manipulated",
            func = function( state )
                expect( state.kleiner:GetManipulateBonePosition( state.headBone ) ).to.equal( Vector( 0, 0, 0 ) )
            end
        },

        {
            name = "Only returns the manipulation of the given bone",
            func = function( state )
                state.kleiner:ManipulateBonePosition( state.headBone, Vector( 1, 2, 3 ) )

                expect( state.kleiner:GetManipulateBonePosition( state.headBone ) ).to.equal( Vector( 1, 2, 3 ) )
                expect( state.kleiner:GetManipulateBonePosition( state.headBone - 1 ) ).to.equal( Vector( 0, 0, 0 ) )
                expect( state.kleiner:GetManipulateBonePosition( state.headBone + 1 ) ).to.equal( Vector( 0, 0, 0 ) )
            end
        },

        {
            name = "Returns the default for a bone that doesn't exist",
            func = function( state )
                local pastEnd = state.kleiner:GetBoneCount()
                expect( state.kleiner:GetManipulateBonePosition( pastEnd ) ).to.equal( Vector( 0, 0, 0 ) )
            end
        },

        {
            name = "Returns the default for an entity without a model",
            func = function( state )
                local modelless = state.addEntity( "info_target" )
                expect( modelless:GetManipulateBonePosition( 0 ) ).to.equal( Vector( 0, 0, 0 ) )
            end
        },

        {
            name = "Ignores a missing argument until a bone is manipulated",
            func = function( state )
                expect( state.kleiner:GetManipulateBonePosition() ).to.equal( Vector( 0, 0, 0 ) )
            end
        },

        {
            name = "Errors when given no argument after a bone is manipulated",
            func = function( state )
                state.kleiner:ManipulateBonePosition( 0, Vector( 1, 2, 3 ) )

                local subject = function()
                    state.kleiner:GetManipulateBonePosition()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GetManipulateBonePosition' (number expected, got no value)" )
            end
        }
    }
} )
