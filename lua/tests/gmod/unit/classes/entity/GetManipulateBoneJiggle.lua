--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:GetManipulateBoneJiggle",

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
                expect( state.ent:GetManipulateBoneJiggle( state.headBone ) ).to.equal( 0 )
            end
        },

        {
            name = "Only returns the manipulation of the given bone",
            func = function( state )
                state.ent:ManipulateBoneJiggle( state.headBone, 2 )

                expect( state.ent:GetManipulateBoneJiggle( state.headBone ) ).to.equal( 2 )
                expect( state.ent:GetManipulateBoneJiggle( state.headBone - 1 ) ).to.equal( 0 )
                expect( state.ent:GetManipulateBoneJiggle( state.headBone + 1 ) ).to.equal( 0 )
            end
        },

        {
            name = "Returns the default for a bone that doesn't exist",
            func = function( state )
                expect( state.ent:GetManipulateBoneJiggle( state.ent:GetBoneCount() ) ).to.equal( 0 )
            end
        },

        {
            name = "Returns the default for an entity without a model",
            func = function( state )
                expect( state.modelless:GetManipulateBoneJiggle( 0 ) ).to.equal( 0 )
            end
        },

        {
            name = "Ignores a missing argument until a bone is manipulated",
            func = function( state )
                expect( state.ent:GetManipulateBoneJiggle() ).to.equal( 0 )
            end
        },

        {
            name = "Errors when given no argument after a bone is manipulated",
            func = function( state )
                state.ent:ManipulateBoneJiggle( 0, 2 )

                local subject = function()
                    state.ent:GetManipulateBoneJiggle()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GetManipulateBoneJiggle' (number expected, got no value)" )
            end
        }
    }
} )
