--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:GetBoneController",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetBoneController ).to.beA( "function" )
            end
        },

        {
            name = "Only returns the value of the given controller",
            func = function( state )
                state.manhack = MakeTestEntity( "prop_dynamic", "models/manhack.mdl", true )
                state.manhack:SetBoneController( 0, 45 )

                expect( state.manhack:GetBoneController( 0 ) ).to.equal( 45 )
                expect( state.manhack:GetBoneController( 1 ) ).to.equal( 0 )
            end,

            cleanup = function( state )
                SafeRemoveEntity( state.manhack )
            end
        },

        {
            name = "Returns 0 for a model without bone controllers",
            func = function( state )
                expect( state.ent:GetBoneController( 0 ) ).to.equal( 0 )
                expect( state.ent:GetBoneController( 3 ) ).to.equal( 0 )
            end
        },

        {
            name = "Returns 0 for controllers outside of 0 to 3",
            func = function( state )
                expect( state.ent:GetBoneController( 4 ) ).to.equal( 0 )
                expect( state.ent:GetBoneController( -1 ) ).to.equal( 0 )
            end
        },

        {
            name = "Returns nil for an entity that can't be animated",
            func = function( state )
                local controller = state.modelless:GetBoneController( 0 )
                expect( controller ).to.beNil()
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.ent:GetBoneController()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GetBoneController' (number expected, got no value)" )
            end
        }
    }
} )
