--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:GetBoneParent",

    beforeEach = function( state )
        state.kleiner = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.headBone = state.kleiner:LookupBone( "ValveBiped.Bip01_Head1" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetBoneParent ).to.beA( "function" )
            end
        },

        {
            name = "Returns the bone that a bone is attached to",
            func = function( state )
                local parent = state.kleiner:GetBoneParent( state.headBone )
                expect( state.kleiner:GetBoneName( parent ) ).to.equal( "ValveBiped.Bip01_Neck1" )
            end
        },

        {
            name = "Returns -1 for the root bone",
            func = function( state )
                expect( state.kleiner:GetBoneParent( 0 ) ).to.equal( -1 )
            end
        },

        {
            name = "Returns -1 for a bone that doesn't exist",
            func = function( state )
                expect( state.kleiner:GetBoneParent( state.kleiner:GetBoneCount() ) ).to.equal( -1 )
                expect( state.kleiner:GetBoneParent( -1 ) ).to.equal( -1 )
            end
        },

        {
            name = "Returns -1 for an entity without a model",
            func = function( state )
                local modelless = state.addEntity( "info_target" )
                expect( modelless:GetBoneParent( 0 ) ).to.equal( -1 )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.kleiner:GetBoneParent()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GetBoneParent' (number expected, got no value)" )
            end
        }
    }
} )
