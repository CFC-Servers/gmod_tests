--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:LookupBone",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.LookupBone ).to.beA( "function" )
            end
        },

        {
            name = "Returns the index that GetBoneName accepts",
            func = function( state )
                local bone = state.ent:LookupBone( "ValveBiped.Bip01_Neck1" )
                expect( state.ent:GetBoneName( bone ) ).to.equal( "ValveBiped.Bip01_Neck1" )
            end
        },

        {
            name = "Ignores case",
            func = function( state )
                expect( state.ent:LookupBone( "VALVEBIPED.BIP01_HEAD1" ) ).to.equal( state.headBone )
            end
        },

        {
            name = "Returns nil for a name the model doesn't have",
            func = function( state )
                local missing = state.ent:LookupBone( "not_a_bone" )
                expect( missing ).to.beNil()

                local empty = state.ent:LookupBone( "" )
                expect( empty ).to.beNil()
            end
        },

        {
            name = "Returns nil for an entity without a model",
            func = function( state )
                local bone = state.modelless:LookupBone( "ValveBiped.Bip01_Head1" )
                expect( bone ).to.beNil()
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.ent:LookupBone()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'LookupBone' (string expected, got no value)" )
            end
        }
    }
} )
