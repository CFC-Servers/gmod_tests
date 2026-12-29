--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:TranslateBoneToPhysBone",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.TranslateBoneToPhysBone ).to.beA( "function" )
            end
        },

        {
            name = "Returns the physics object that a bone belongs to",
            func = function( state )
                local physBone = state.ent:TranslateBoneToPhysBone( state.headBone )
                expect( state.ent:TranslatePhysBoneToBone( physBone ) ).to.equal( state.headBone )
            end
        },

        {
            name = "Returns the physics object of the nearest parent for a bone without its own",
            func = function( state )
                local ent = state.ent
                local forward = ent:LookupBone( "ValveBiped.forward" )
                expect( ent:GetBoneParent( forward ) ).to.equal( state.headBone )

                local headPhysBone = ent:TranslateBoneToPhysBone( state.headBone )
                expect( ent:TranslateBoneToPhysBone( forward ) ).to.equal( headPhysBone )
            end
        },

        {
            name = "Returns 0 for the only bone of a prop",
            func = function( state )
                expect( state.prop:TranslateBoneToPhysBone( 0 ) ).to.equal( 0 )
            end
        },

        {
            name = "Returns -1 for a bone that doesn't exist",
            func = function( state )
                expect( state.ent:TranslateBoneToPhysBone( state.ent:GetBoneCount() ) ).to.equal( -1 )
                expect( state.ent:TranslateBoneToPhysBone( -1 ) ).to.equal( -1 )
            end
        },

        {
            name = "Returns -1 for an entity without a model",
            func = function( state )
                expect( state.modelless:TranslateBoneToPhysBone( 0 ) ).to.equal( -1 )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.ent:TranslateBoneToPhysBone()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'TranslateBoneToPhysBone' (number expected, got no value)" )
            end
        }
    }
} )
