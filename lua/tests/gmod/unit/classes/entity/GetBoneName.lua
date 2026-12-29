--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:GetBoneName",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetBoneName ).to.beA( "function" )
            end
        },

        {
            name = "Returns the name of a bone, counting from 0",
            func = function( state )
                expect( state.ent:GetBoneName( 0 ) ).to.equal( "ValveBiped.Bip01_Pelvis" )
                expect( state.ent:GetBoneName( 1 ) ).to.equal( "ValveBiped.Bip01_Spine" )
                expect( state.prop:GetBoneName( 0 ) ).to.equal( "static_prop" )
            end
        },

        {
            name = "Returns __INVALIDBONE__ for a bone that doesn't exist",
            func = function( state )
                local lastBone = state.ent:GetBoneCount() - 1

                expect( state.ent:GetBoneName( lastBone ) ).notTo.equal( "__INVALIDBONE__" )
                expect( state.ent:GetBoneName( lastBone + 1 ) ).to.equal( "__INVALIDBONE__" )
                expect( state.ent:GetBoneName( -1 ) ).to.equal( "__INVALIDBONE__" )
            end
        },

        {
            name = "Returns __INVALIDBONE__ for an entity without a model",
            func = function( state )
                expect( state.modelless:GetBoneName( 0 ) ).to.equal( "__INVALIDBONE__" )
            end
        },

        {
            name = "Rounds a fractional bone toward 0",
            func = function( state )
                expect( state.ent:GetBoneName( 1.9 ) ).to.equal( "ValveBiped.Bip01_Spine" )
                expect( state.ent:GetBoneName( -0.9 ) ).to.equal( "ValveBiped.Bip01_Pelvis" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.ent:GetBoneName()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GetBoneName' (number expected, got no value)" )
            end
        }
    }
} )
