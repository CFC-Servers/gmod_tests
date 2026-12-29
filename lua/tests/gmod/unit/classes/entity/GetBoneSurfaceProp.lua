--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:GetBoneSurfaceProp",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetBoneSurfaceProp ).to.beA( "function" )
            end
        },

        {
            name = "Returns the name of a bone's surface property",
            func = function( state )
                expect( state.ent:GetBoneSurfaceProp( state.headBone ) ).to.equal( "flesh" )
                expect( state.prop:GetBoneSurfaceProp( 0 ) ).to.equal( "metal_barrel" )
            end
        },

        {
            name = "Returns the number 0 for a bone that doesn't exist",
            func = function( state )
                expect( state.ent:GetBoneSurfaceProp( state.ent:GetBoneCount() ) ).to.equal( 0 )
                expect( state.ent:GetBoneSurfaceProp( -1 ) ).to.equal( 0 )
            end
        },

        {
            name = "Returns an empty string for an entity without a model",
            func = function( state )
                expect( state.modelless:GetBoneSurfaceProp( 0 ) ).to.equal( "" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.ent:GetBoneSurfaceProp()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GetBoneSurfaceProp' (number expected, got no value)" )
            end
        }
    }
} )
