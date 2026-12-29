--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:GetBoneParent",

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
                local parent = state.ent:GetBoneParent( state.headBone )
                expect( state.ent:GetBoneName( parent ) ).to.equal( "ValveBiped.Bip01_Neck1" )
            end
        },

        {
            name = "Returns -1 for the root bone",
            func = function( state )
                expect( state.ent:GetBoneParent( 0 ) ).to.equal( -1 )
            end
        },

        {
            name = "Returns -1 for a bone that doesn't exist",
            func = function( state )
                expect( state.ent:GetBoneParent( state.ent:GetBoneCount() ) ).to.equal( -1 )
                expect( state.ent:GetBoneParent( -1 ) ).to.equal( -1 )
            end
        },

        {
            name = "Returns -1 for an entity without a model",
            func = function( state )
                expect( state.modelless:GetBoneParent( 0 ) ).to.equal( -1 )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.ent:GetBoneParent()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GetBoneParent' (number expected, got no value)" )
            end
        }
    }
} )
