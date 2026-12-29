--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:TranslatePhysBoneToBone",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.TranslatePhysBoneToBone ).to.beA( "function" )
            end
        },

        {
            name = "Returns the bone that a physics object is attached to",
            func = function( state )
                local spine = state.ent:LookupBone( "ValveBiped.Bip01_Spine2" )

                expect( state.ent:TranslatePhysBoneToBone( 0 ) ).to.equal( 0 )
                expect( state.ent:TranslatePhysBoneToBone( 1 ) ).to.equal( spine )
            end
        },

        {
            name = "Returns -1 for a prop with one physics object",
            func = function( state )
                expect( state.prop:GetPhysicsObjectCount() ).to.equal( 1 )
                expect( state.prop:TranslatePhysBoneToBone( 0 ) ).to.equal( -1 )
            end
        },

        {
            name = "Returns the bone for a character model with one physics object",
            func = function( state )
                state.headcrab = MakeTestEntity( nil, "models/headcrabclassic.mdl", true, true )

                expect( state.headcrab:GetPhysicsObjectCount() ).to.equal( 1 )
                expect( state.headcrab:TranslatePhysBoneToBone( 0 ) ).to.equal( 0 )
            end,

            cleanup = function( state )
                SafeRemoveEntity( state.headcrab )
            end
        },

        {
            name = "Returns 0 for the first physics object past the end",
            func = function( state )
                expect( state.ent:TranslatePhysBoneToBone( 15 ) ).to.equal( 0 )
                expect( state.prop:TranslatePhysBoneToBone( 1 ) ).to.equal( 0 )
            end
        },

        {
            name = "Returns -1 for a negative physics object",
            func = function( state )
                expect( state.ent:TranslatePhysBoneToBone( -1 ) ).to.equal( -1 )
            end
        },

        {
            name = "Returns nil for an entity without a model",
            func = function( state )
                local bone = state.modelless:TranslatePhysBoneToBone( 0 )
                expect( bone ).to.beNil()
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.ent:TranslatePhysBoneToBone()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'TranslatePhysBoneToBone' (number expected, got no value)" )
            end
        }
    }
} )
