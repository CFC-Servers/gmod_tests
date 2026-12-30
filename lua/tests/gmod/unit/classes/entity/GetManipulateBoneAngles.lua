--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:GetManipulateBoneAngles",

    beforeEach = function( state )
        state.kleiner = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.headBone = state.kleiner:LookupBone( "ValveBiped.Bip01_Head1" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetManipulateBoneAngles ).to.beA( "function" )
            end
        },

        {
            name = "Returns the default for a bone that was never manipulated",
            func = function( state )
                expect( state.kleiner:GetManipulateBoneAngles( state.headBone ) ).to.equal( Angle( 0, 0, 0 ) )
            end
        },

        {
            name = "Only returns the manipulation of the given bone",
            func = function( state )
                state.kleiner:ManipulateBoneAngles( state.headBone, Angle( 10, 20, 30 ) )

                expect( state.kleiner:GetManipulateBoneAngles( state.headBone ) ).to.equal( Angle( 10, 20, 30 ) )
                expect( state.kleiner:GetManipulateBoneAngles( state.headBone - 1 ) ).to.equal( Angle( 0, 0, 0 ) )
                expect( state.kleiner:GetManipulateBoneAngles( state.headBone + 1 ) ).to.equal( Angle( 0, 0, 0 ) )
            end
        },

        {
            name = "Returns the default for a bone that doesn't exist",
            func = function( state )
                local pastEnd = state.kleiner:GetBoneCount()
                expect( state.kleiner:GetManipulateBoneAngles( pastEnd ) ).to.equal( Angle( 0, 0, 0 ) )
            end
        },

        {
            name = "Returns the default for an entity without a model",
            func = function( state )
                local modelless = state.addEntity( "info_target" )
                expect( modelless:GetManipulateBoneAngles( 0 ) ).to.equal( Angle( 0, 0, 0 ) )
            end
        },

        {
            name = "Ignores a missing argument until a bone is manipulated",
            func = function( state )
                expect( state.kleiner:GetManipulateBoneAngles() ).to.equal( Angle( 0, 0, 0 ) )
            end
        },

        {
            name = "Errors when given no argument after a bone is manipulated",
            func = function( state )
                state.kleiner:ManipulateBoneAngles( 0, Angle( 10, 20, 30 ) )

                local subject = function()
                    state.kleiner:GetManipulateBoneAngles()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GetManipulateBoneAngles' (number expected, got no value)" )
            end
        }
    }
} )
