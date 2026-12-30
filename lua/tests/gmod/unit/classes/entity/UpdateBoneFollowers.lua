--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:UpdateBoneFollowers",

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
                expect( meta.UpdateBoneFollowers ).to.beA( "function" )
            end
        },

        {
            name = "Moves the followers to their bones over the next ticks",
            async = true,
            coroutine = true,
            func = function( state )
                state.kleiner:CreateBoneFollowers( { "ValveBiped.Bip01_Head1" } )
                local follower = state.kleiner:GetBoneFollowers()[1].follower
                local before = follower:GetPos()

                state.kleiner:SetPos( Vector( 100, 0, 0 ) )
                WaitForTicks( 10 )
                state.kleiner:UpdateBoneFollowers()
                expect( follower:GetPos():Distance( before ) ).to.aboutEqual( 0, 0.01 )

                WaitForTicks( 20 )
                expect( follower:GetPos():Distance( before + Vector( 100, 0, 0 ) ) ).to.aboutEqual( 0, 0.1 )

                done()
            end
        },

        {
            name = "Leaves the followers behind until it is called",
            async = true,
            coroutine = true,
            func = function( state )
                state.kleiner:CreateBoneFollowers( { "ValveBiped.Bip01_Head1" } )
                local follower = state.kleiner:GetBoneFollowers()[1].follower
                local before = follower:GetPos()

                state.kleiner:SetPos( Vector( 100, 0, 0 ) )
                WaitForTicks( 20 )
                expect( follower:GetPos():Distance( before ) ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Does nothing without followers",
            func = function( state )
                local subject = function()
                    state.kleiner:UpdateBoneFollowers()
                end

                expect( subject ).to.succeed()
            end
        }
    }
} )
