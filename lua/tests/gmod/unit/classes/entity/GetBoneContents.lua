--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:GetBoneContents",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetBoneContents ).to.beA( "function" )
            end
        },

        {
            name = "Returns the contents of a bone",
            func = function( state )
                expect( state.ent:GetBoneContents( state.headBone ) ).to.equal( CONTENTS_SOLID )
            end
        },

        {
            name = "Returns 0 for a bone that doesn't exist",
            func = function( state )
                expect( state.ent:GetBoneContents( state.ent:GetBoneCount() ) ).to.equal( 0 )
                expect( state.ent:GetBoneContents( -1 ) ).to.equal( 0 )
            end
        },

        {
            name = "Returns 0 for an entity without a model",
            func = function( state )
                expect( state.modelless:GetBoneContents( 0 ) ).to.equal( 0 )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.ent:GetBoneContents()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GetBoneContents' (number expected, got no value)" )
            end
        }
    }
} )
