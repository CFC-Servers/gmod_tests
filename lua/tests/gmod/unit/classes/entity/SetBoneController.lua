--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:SetBoneController",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.SetBoneController ).to.beA( "function" )
            end
        },

        {
            name = "Sets the value for a Half-Life 2 model with bone controllers",
            func = function( state )
                state.manhack = MakeTestEntity( "prop_dynamic", "models/manhack.mdl", true )
                state.manhack:SetBoneController( 0, 45 )
                expect( state.manhack:GetBoneController( 0 ) ).to.equal( 45 )
            end,

            cleanup = function( state )
                SafeRemoveEntity( state.manhack )
            end
        },

        {
            name = "Wraps negative values for a controller that turns all the way around",
            func = function( state )
                state.manhack = MakeTestEntity( "prop_dynamic", "models/manhack.mdl", true )
                state.manhack:SetBoneController( 0, -45 )
                expect( state.manhack:GetBoneController( 0 ) ).to.equal( 315 )
            end,

            cleanup = function( state )
                SafeRemoveEntity( state.manhack )
            end
        },

        {
            name = "Keeps negative values for a controller with a limited range",
            func = function( state )
                state.barnacle = MakeTestEntity( "prop_dynamic", "models/barnacle.mdl", true )
                state.barnacle:SetBoneController( 0, -45 )
                expect( state.barnacle:GetBoneController( 0 ) ).to.equal( -45 )
            end,

            cleanup = function( state )
                SafeRemoveEntity( state.barnacle )
            end
        },

        {
            name = "Does nothing for a model without bone controllers",
            func = function( state )
                state.ent:SetBoneController( 0, 45 )
                expect( state.ent:GetBoneController( 0 ) ).to.equal( 0 )
            end
        },

        {
            name = "Errors when only given a bone",
            func = function( state )
                local subject = function()
                    state.ent:SetBoneController( 0 )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'SetBoneController' (number expected, got no value)" )
            end
        }
    }
} )
