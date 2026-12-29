--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:LookupAttachment",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.LookupAttachment ).to.beA( "function" )
            end
        },

        {
            name = "Returns the ID of an attachment",
            func = function( state )
                expect( state.ent:LookupAttachment( "eyes" ) ).to.equal( 1 )
                expect( state.ent:LookupAttachment( "lefteye" ) ).to.equal( 2 )
            end
        },

        {
            name = "Ignores case",
            func = function( state )
                expect( state.ent:LookupAttachment( "EYES" ) ).to.equal( 1 )
            end
        },

        {
            name = "Returns 0 for a name the model doesn't have",
            func = function( state )
                expect( state.ent:LookupAttachment( "not_an_attachment" ) ).to.equal( 0 )
                expect( state.prop:LookupAttachment( "eyes" ) ).to.equal( 0 )
            end
        },

        {
            name = "Returns 0 for an entity without a model",
            func = function( state )
                expect( state.modelless:LookupAttachment( "eyes" ) ).to.equal( 0 )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.ent:LookupAttachment()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'LookupAttachment' (string expected, got no value)" )
            end
        }
    }
} )
