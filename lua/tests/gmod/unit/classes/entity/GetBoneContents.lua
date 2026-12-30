--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:GetBoneContents",

    beforeEach = function( state )
        state.kleiner = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.headBone = state.kleiner:LookupBone( "ValveBiped.Bip01_Head1" )
    end,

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
                expect( state.kleiner:GetBoneContents( state.headBone ) ).to.equal( CONTENTS_SOLID )
            end
        },

        {
            name = "Returns 0 for a bone that doesn't exist",
            func = function( state )
                expect( state.kleiner:GetBoneContents( state.kleiner:GetBoneCount() ) ).to.equal( 0 )
                expect( state.kleiner:GetBoneContents( -1 ) ).to.equal( 0 )
            end
        },

        {
            name = "Returns 0 for an entity without a model",
            func = function( state )
                local modelless = state.addEntity( "info_target" )
                expect( modelless:GetBoneContents( 0 ) ).to.equal( 0 )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.kleiner:GetBoneContents()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GetBoneContents' (number expected, got no value)" )
            end
        }
    }
} )
