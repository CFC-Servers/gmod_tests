--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:SetBoneController",

    beforeEach = function( state )
        state.kleiner = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
    end,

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
                local manhack = state.addEntity( "prop_dynamic", "models/manhack.mdl" )
                manhack:SetBoneController( 0, 45 )
                expect( manhack:GetBoneController( 0 ) ).to.equal( 45 )
            end
        },

        {
            name = "Wraps negative values for a controller that turns all the way around",
            func = function( state )
                local manhack = state.addEntity( "prop_dynamic", "models/manhack.mdl" )
                manhack:SetBoneController( 0, -45 )
                expect( manhack:GetBoneController( 0 ) ).to.equal( 315 )
            end
        },

        {
            name = "Keeps negative values for a controller with a limited range",
            func = function( state )
                local barnacle = state.addEntity( "prop_dynamic", "models/barnacle.mdl" )
                barnacle:SetBoneController( 0, -45 )
                expect( barnacle:GetBoneController( 0 ) ).to.equal( -45 )
            end
        },

        {
            name = "Does nothing for a model without bone controllers",
            func = function( state )
                state.kleiner:SetBoneController( 0, 45 )
                expect( state.kleiner:GetBoneController( 0 ) ).to.equal( 0 )
            end
        },

        {
            name = "Errors when only given a bone",
            func = function( state )
                local subject = function()
                    state.kleiner:SetBoneController( 0 )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'SetBoneController' (number expected, got no value)" )
            end
        }
    }
} )
