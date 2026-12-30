--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:DestroyBoneFollowers",

    beforeAll = function()
        scripted_ents.Register( { Type = "anim", Base = "base_anim" }, "gmod_tests_bone_follower_parent" )
    end,

    beforeEach = function( state )
        state.kleiner = state.addEntity( "gmod_tests_bone_follower_parent", "models/player/kleiner.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.DestroyBoneFollowers ).to.beA( "function" )
            end
        },

        {
            name = "Removes every follower",
            async = true,
            coroutine = true,
            func = function( state )
                state.kleiner:CreateBoneFollowers()
                local followers = state.kleiner:GetBoneFollowers()
                expect( #followers ).to.equal( 15 )

                state.kleiner:DestroyBoneFollowers()
                expect( state.kleiner:GetBoneFollowers() ).to.deepEqual( {} )

                WaitForTicks( 2 )
                expect( followers[1].follower ).to.beInvalid()
                expect( followers[8].follower ).to.beInvalid()
                expect( followers[15].follower ).to.beInvalid()

                done()
            end
        },

        {
            name = "Allows followers to be created again",
            func = function( state )
                state.kleiner:CreateBoneFollowers()
                state.kleiner:DestroyBoneFollowers()
                state.kleiner:CreateBoneFollowers( { "ValveBiped.Bip01_Head1" } )

                expect( #state.kleiner:GetBoneFollowers() ).to.equal( 1 )
            end
        },

        {
            name = "Does nothing without followers",
            func = function( state )
                local subject = function()
                    state.kleiner:DestroyBoneFollowers()
                end

                expect( subject ).to.succeed()
            end
        }
    }
} )
