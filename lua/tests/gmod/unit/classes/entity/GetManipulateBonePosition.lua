--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:GetManipulateBonePosition",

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
                expect( state.ent:GetManipulateBonePosition( state.headBone ) ).to.equal( Vector( 0, 0, 0 ) )
            end
        },

        {
            name = "Only returns the manipulation of the given bone",
            func = function( state )
                state.ent:ManipulateBonePosition( state.headBone, Vector( 1, 2, 3 ) )

                expect( state.ent:GetManipulateBonePosition( state.headBone ) ).to.equal( Vector( 1, 2, 3 ) )
                expect( state.ent:GetManipulateBonePosition( state.headBone - 1 ) ).to.equal( Vector( 0, 0, 0 ) )
                expect( state.ent:GetManipulateBonePosition( state.headBone + 1 ) ).to.equal( Vector( 0, 0, 0 ) )
            end
        },

        {
            name = "Returns the default for a bone that doesn't exist",
            func = function( state )
                expect( state.ent:GetManipulateBonePosition( state.ent:GetBoneCount() ) ).to.equal( Vector( 0, 0, 0 ) )
            end
        },

        {
            name = "Returns the default for an entity without a model",
            func = function( state )
                expect( state.modelless:GetManipulateBonePosition( 0 ) ).to.equal( Vector( 0, 0, 0 ) )
            end
        },

        {
            name = "Ignores a missing argument until a bone is manipulated",
            func = function( state )
                expect( state.ent:GetManipulateBonePosition() ).to.equal( Vector( 0, 0, 0 ) )
            end
        },

        {
            name = "Errors when given no argument after a bone is manipulated",
            func = function( state )
                state.ent:ManipulateBonePosition( 0, Vector( 1, 2, 3 ) )

                local subject = function()
                    state.ent:GetManipulateBonePosition()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GetManipulateBonePosition' (number expected, got no value)" )
            end
        }
    }
} )
