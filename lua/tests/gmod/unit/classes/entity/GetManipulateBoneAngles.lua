--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:GetManipulateBoneAngles",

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
                expect( state.ent:GetManipulateBoneAngles( state.headBone ) ).to.equal( Angle( 0, 0, 0 ) )
            end
        },

        {
            name = "Only returns the manipulation of the given bone",
            func = function( state )
                state.ent:ManipulateBoneAngles( state.headBone, Angle( 10, 20, 30 ) )

                expect( state.ent:GetManipulateBoneAngles( state.headBone ) ).to.equal( Angle( 10, 20, 30 ) )
                expect( state.ent:GetManipulateBoneAngles( state.headBone - 1 ) ).to.equal( Angle( 0, 0, 0 ) )
                expect( state.ent:GetManipulateBoneAngles( state.headBone + 1 ) ).to.equal( Angle( 0, 0, 0 ) )
            end
        },

        {
            name = "Returns the default for a bone that doesn't exist",
            func = function( state )
                expect( state.ent:GetManipulateBoneAngles( state.ent:GetBoneCount() ) ).to.equal( Angle( 0, 0, 0 ) )
            end
        },

        {
            name = "Returns the default for an entity without a model",
            func = function( state )
                expect( state.modelless:GetManipulateBoneAngles( 0 ) ).to.equal( Angle( 0, 0, 0 ) )
            end
        },

        {
            name = "Ignores a missing argument until a bone is manipulated",
            func = function( state )
                expect( state.ent:GetManipulateBoneAngles() ).to.equal( Angle( 0, 0, 0 ) )
            end
        },

        {
            name = "Errors when given no argument after a bone is manipulated",
            func = function( state )
                state.ent:ManipulateBoneAngles( 0, Angle( 10, 20, 30 ) )

                local subject = function()
                    state.ent:GetManipulateBoneAngles()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GetManipulateBoneAngles' (number expected, got no value)" )
            end
        }
    }
} )
