--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:CreateBoneFollowers",

    beforeAll = function()
        scripted_ents.Register( { Type = "anim", Base = "base_anim" }, "gmod_tests_bone_follower_parent" )
    end,

    beforeEach = function( state )
        state.kleiner = state.addEntity( "gmod_tests_bone_follower_parent", "models/player/kleiner.mdl" )
        state.headBone = state.kleiner:LookupBone( "ValveBiped.Bip01_Head1" )
    end,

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
                state.kleiner:CreateBoneFollowers()
                local followers = state.kleiner:GetBoneFollowers()

                expect( #followers ).to.equal( 15 )
                expect( followers[1].follower:GetClass() ).to.equal( "phys_bone_follower" )
            end
        },

        {
            name = "Puts each follower on its bone",
            func = function( state )
                state.kleiner:CreateBoneFollowers( { "ValveBiped.Bip01_Head1" } )

                local follower = state.kleiner:GetBoneFollowers()[1].follower
                local headPos = state.kleiner:GetBonePosition( state.headBone )
                expect( follower:GetPos():Distance( headPos ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Only creates followers for the bones in the list",
            func = function( state )
                state.kleiner:CreateBoneFollowers( { "ValveBiped.Bip01_Head1" } )
                local followers = state.kleiner:GetBoneFollowers()

                expect( #followers ).to.equal( 1 )
                expect( followers[1].bone ).to.equal( state.headBone )
            end
        },

        {
            name = "Creates every follower when the list is empty",
            func = function( state )
                state.kleiner:CreateBoneFollowers( {} )
                expect( #state.kleiner:GetBoneFollowers() ).to.equal( 15 )
            end
        },

        {
            name = "Adds an entry with a NULL follower for a bone name that doesn't exist",
            func = function( state )
                state.kleiner:CreateBoneFollowers( { "not_a_bone" } )
                local followers = state.kleiner:GetBoneFollowers()

                expect( #followers ).to.equal( 1 )
                expect( followers[1].bone ).to.equal( -1 )
                expect( followers[1].follower ).to.beInvalid()
            end
        },

        {
            name = "Does not add more followers when called again",
            func = function( state )
                state.kleiner:CreateBoneFollowers()
                state.kleiner:CreateBoneFollowers()
                expect( #state.kleiner:GetBoneFollowers() ).to.equal( 15 )
            end
        },

        {
            name = "Errors when the list isn't a table",
            func = function( state )
                local subject = function()
                    state.kleiner:CreateBoneFollowers( "ValveBiped.Bip01_Head1" )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'CreateBoneFollowers' (table expected, got string)" )
            end
        }
    }
} )
