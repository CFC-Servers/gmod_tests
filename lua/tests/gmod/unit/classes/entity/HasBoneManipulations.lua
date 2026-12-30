--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:HasBoneManipulations",

    beforeEach = function( state )
        state.kleiner = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.HasBoneManipulations ).to.beA( "function" )
            end
        },

        {
            name = "Returns false until a bone is manipulated",
            func = function( state )
                expect( state.kleiner:HasBoneManipulations() ).to.beFalse()

                state.kleiner:ManipulateBonePosition( 0, Vector( 1, 2, 3 ) )
                expect( state.kleiner:HasBoneManipulations() ).to.beTrue()
            end
        },

        {
            name = "Returns true after a manipulation that changes nothing",
            func = function( state )
                state.kleiner:ManipulateBoneScale( 0, Vector( 1, 1, 1 ) )
                expect( state.kleiner:HasBoneManipulations() ).to.beTrue()
            end
        },

        {
            name = "Still returns true after the manipulation is reset",
            func = function( state )
                state.kleiner:ManipulateBoneAngles( 0, Angle( 10, 20, 30 ) )
                state.kleiner:ManipulateBoneAngles( 0, Angle( 0, 0, 0 ) )
                expect( state.kleiner:HasBoneManipulations() ).to.beTrue()
            end
        },

        {
            name = "Returns true for a manipulated bone that doesn't exist",
            func = function( state )
                state.kleiner:ManipulateBoneJiggle( state.kleiner:GetBoneCount(), 1 )
                expect( state.kleiner:HasBoneManipulations() ).to.beTrue()
            end
        },

        {
            name = "Keeps the manipulations when the model changes",
            func = function( state )
                state.kleiner:ManipulateBonePosition( 0, Vector( 1, 2, 3 ) )
                state.kleiner:SetModel( "models/props_c17/oildrum001.mdl" )

                expect( state.kleiner:HasBoneManipulations() ).to.beTrue()
                expect( state.kleiner:GetManipulateBonePosition( 0 ) ).to.equal( Vector( 1, 2, 3 ) )
            end
        },

        {
            name = "Returns false for an entity without a model, even after manipulating it",
            func = function( state )
                local modelless = state.addEntity( "info_target" )
                modelless:ManipulateBonePosition( 0, Vector( 1, 2, 3 ) )
                expect( modelless:HasBoneManipulations() ).to.beFalse()
            end
        }
    }
} )
