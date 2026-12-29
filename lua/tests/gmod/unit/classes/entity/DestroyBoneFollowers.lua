--- @type GLuaTest_TestGroup
return WithBoneFollowerEntity( {
    groupName = "Entity:DestroyBoneFollowers",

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
                state.ent:CreateBoneFollowers()
                local followers = state.ent:GetBoneFollowers()
                expect( #followers ).to.equal( 15 )

                state.ent:DestroyBoneFollowers()
                expect( state.ent:GetBoneFollowers() ).to.deepEqual( {} )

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
                state.ent:CreateBoneFollowers()
                state.ent:DestroyBoneFollowers()
                state.ent:CreateBoneFollowers( { state.headBoneName } )

                expect( #state.ent:GetBoneFollowers() ).to.equal( 1 )
            end
        },

        {
            name = "Does nothing without followers",
            func = function( state )
                local subject = function()
                    state.ent:DestroyBoneFollowers()
                end

                expect( subject ).to.succeed()
            end
        }
    }
} )
