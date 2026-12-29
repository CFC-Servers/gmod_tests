--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:HasBoneManipulations",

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
                expect( state.ent:HasBoneManipulations() ).to.beFalse()

                state.ent:ManipulateBonePosition( 0, Vector( 1, 2, 3 ) )
                expect( state.ent:HasBoneManipulations() ).to.beTrue()
            end
        },

        {
            name = "Returns true after a manipulation that changes nothing",
            func = function( state )
                state.ent:ManipulateBoneScale( 0, Vector( 1, 1, 1 ) )
                expect( state.ent:HasBoneManipulations() ).to.beTrue()
            end
        },

        {
            name = "Still returns true after the manipulation is reset",
            func = function( state )
                state.ent:ManipulateBoneAngles( 0, Angle( 10, 20, 30 ) )
                state.ent:ManipulateBoneAngles( 0, Angle( 0, 0, 0 ) )
                expect( state.ent:HasBoneManipulations() ).to.beTrue()
            end
        },

        {
            name = "Returns true for a manipulated bone that doesn't exist",
            func = function( state )
                state.ent:ManipulateBoneJiggle( state.ent:GetBoneCount(), 1 )
                expect( state.ent:HasBoneManipulations() ).to.beTrue()
            end
        },

        {
            name = "Keeps the manipulations when the model changes",
            func = function( state )
                state.ent:ManipulateBonePosition( 0, Vector( 1, 2, 3 ) )
                state.ent:SetModel( "models/props_c17/oildrum001.mdl" )

                expect( state.ent:HasBoneManipulations() ).to.beTrue()
                expect( state.ent:GetManipulateBonePosition( 0 ) ).to.equal( Vector( 1, 2, 3 ) )
            end
        },

        {
            name = "Returns false for an entity without a model, even after manipulating it",
            func = function( state )
                state.modelless:ManipulateBonePosition( 0, Vector( 1, 2, 3 ) )
                expect( state.modelless:HasBoneManipulations() ).to.beFalse()
            end
        }
    }
} )
