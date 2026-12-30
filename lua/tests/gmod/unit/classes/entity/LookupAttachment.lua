--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:LookupAttachment",

    beforeEach = function( state )
        state.kleiner = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
    end,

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
                expect( state.kleiner:LookupAttachment( "eyes" ) ).to.equal( 1 )
                expect( state.kleiner:LookupAttachment( "lefteye" ) ).to.equal( 2 )
            end
        },

        {
            name = "Ignores case",
            func = function( state )
                expect( state.kleiner:LookupAttachment( "EYES" ) ).to.equal( 1 )
            end
        },

        {
            name = "Returns 0 for a name the model doesn't have",
            func = function( state )
                expect( state.kleiner:LookupAttachment( "not_an_attachment" ) ).to.equal( 0 )
                expect( state.oilDrum:LookupAttachment( "eyes" ) ).to.equal( 0 )
            end
        },

        {
            name = "Returns 0 for an entity without a model",
            func = function( state )
                local modelless = state.addEntity( "info_target" )
                expect( modelless:LookupAttachment( "eyes" ) ).to.equal( 0 )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.kleiner:LookupAttachment()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'LookupAttachment' (string expected, got no value)" )
            end
        }
    }
} )
