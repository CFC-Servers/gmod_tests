--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:GetManipulateBoneScale",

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
                expect( state.ent:GetManipulateBoneScale( state.headBone ) ).to.equal( Vector( 1, 1, 1 ) )
            end
        },

        {
            name = "Only returns the manipulation of the given bone",
            func = function( state )
                state.ent:ManipulateBoneScale( state.headBone, Vector( 2, 3, 4 ) )

                expect( state.ent:GetManipulateBoneScale( state.headBone ) ).to.equal( Vector( 2, 3, 4 ) )
                expect( state.ent:GetManipulateBoneScale( state.headBone - 1 ) ).to.equal( Vector( 1, 1, 1 ) )
                expect( state.ent:GetManipulateBoneScale( state.headBone + 1 ) ).to.equal( Vector( 1, 1, 1 ) )
            end
        },

        {
            name = "Returns the default for a bone that doesn't exist",
            func = function( state )
                expect( state.ent:GetManipulateBoneScale( state.ent:GetBoneCount() ) ).to.equal( Vector( 1, 1, 1 ) )
            end
        },

        {
            name = "Returns the default for an entity without a model",
            func = function( state )
                expect( state.modelless:GetManipulateBoneScale( 0 ) ).to.equal( Vector( 1, 1, 1 ) )
            end
        },

        {
            name = "Ignores a missing argument until a bone is manipulated",
            func = function( state )
                expect( state.ent:GetManipulateBoneScale() ).to.equal( Vector( 1, 1, 1 ) )
            end
        },

        {
            name = "Errors when given no argument after a bone is manipulated",
            func = function( state )
                state.ent:ManipulateBoneScale( 0, Vector( 2, 3, 4 ) )

                local subject = function()
                    state.ent:GetManipulateBoneScale()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GetManipulateBoneScale' (number expected, got no value)" )
            end
        }
    }
} )
