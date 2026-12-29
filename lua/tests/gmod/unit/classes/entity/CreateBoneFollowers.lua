--- @type GLuaTest_TestGroup
return WithBoneFollowerEntity( {
    groupName = "Entity:CreateBoneFollowers",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.CreateBoneFollowers ).to.beA( "function" )
            end
        },

        {
            name = "Creates a follower for each of the model's physics objects",
            func = function( state )
                state.ent:CreateBoneFollowers()
                local followers = state.ent:GetBoneFollowers()

                expect( #followers ).to.equal( 15 )
                expect( followers[1].follower:GetClass() ).to.equal( "phys_bone_follower" )
            end
        },

        {
            name = "Puts each follower on its bone",
            func = function( state )
                state.ent:CreateBoneFollowers( { state.headBoneName } )

                local follower = state.ent:GetBoneFollowers()[1].follower
                local headPos = state.ent:GetBonePosition( state.headBone )
                expect( follower:GetPos():Distance( headPos ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Only creates followers for the bones in the list",
            func = function( state )
                state.ent:CreateBoneFollowers( { state.headBoneName } )
                local followers = state.ent:GetBoneFollowers()

                expect( #followers ).to.equal( 1 )
                expect( followers[1].bone ).to.equal( state.headBone )
            end
        },

        {
            name = "Creates every follower when the list is empty",
            func = function( state )
                state.ent:CreateBoneFollowers( {} )
                expect( #state.ent:GetBoneFollowers() ).to.equal( 15 )
            end
        },

        {
            name = "Adds an entry with a NULL follower for a bone name that doesn't exist",
            func = function( state )
                state.ent:CreateBoneFollowers( { "not_a_bone" } )
                local followers = state.ent:GetBoneFollowers()

                expect( #followers ).to.equal( 1 )
                expect( followers[1].bone ).to.equal( -1 )
                expect( followers[1].follower ).to.beInvalid()
            end
        },

        {
            name = "Does not add more followers when called again",
            func = function( state )
                state.ent:CreateBoneFollowers()
                state.ent:CreateBoneFollowers()
                expect( #state.ent:GetBoneFollowers() ).to.equal( 15 )
            end
        },

        {
            name = "Errors when the list isn't a table",
            func = function( state )
                local subject = function()
                    state.ent:CreateBoneFollowers( "ValveBiped.Bip01_Head1" )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'CreateBoneFollowers' (table expected, got string)" )
            end
        }
    }
} )
