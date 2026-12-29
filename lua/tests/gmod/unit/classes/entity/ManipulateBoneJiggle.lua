--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:ManipulateBoneJiggle",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.ManipulateBoneJiggle ).to.beA( "function" )
            end
        },

        {
            name = "Stores jiggle types that don't exist",
            func = function( state )
                state.ent:ManipulateBoneJiggle( 0, 3 )
                expect( state.ent:GetManipulateBoneJiggle( 0 ) ).to.equal( 3 )
            end
        },

        {
            name = "Wraps the jiggle type at 256",
            func = function( state )
                state.ent:ManipulateBoneJiggle( 0, 257 )
                expect( state.ent:GetManipulateBoneJiggle( 0 ) ).to.equal( 1 )

                state.ent:ManipulateBoneJiggle( 0, -1 )
                expect( state.ent:GetManipulateBoneJiggle( 0 ) ).to.equal( 255 )
            end
        },

        {
            name = "Wraps the bone at 256, so bone 256 changes bone 0",
            func = function( state )
                state.ent:ManipulateBoneJiggle( 256, 2 )
                expect( state.ent:GetManipulateBoneJiggle( 0 ) ).to.equal( 2 )
            end
        },

        {
            name = "Does nothing to an entity without a model",
            func = function( state )
                state.modelless:ManipulateBoneJiggle( 0, 1 )
                expect( state.modelless:GetManipulateBoneJiggle( 0 ) ).to.equal( 0 )
            end
        },

        {
            name = "Still applies on the server when networking is disabled",
            func = function( state )
                state.ent:ManipulateBoneJiggle( state.headBone, 1, false )
                expect( state.ent:GetManipulateBoneJiggle( state.headBone ) ).to.equal( 1 )
            end
        },

        {
            name = "Errors when only given a bone",
            func = function( state )
                local subject = function()
                    state.ent:ManipulateBoneJiggle( 0 )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'ManipulateBoneJiggle' (number expected, got no value)" )
            end
        }
    }
} )
