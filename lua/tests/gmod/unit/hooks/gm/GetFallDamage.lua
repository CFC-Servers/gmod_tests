return WithDamageTools( {
    groupName = "GM:GetFallDamage",

    beforeEach = function( state )
        -- Dead bots respawn after 2 seconds, and kill anyone who is on the spawn point
        hook.Add( "PlayerDeathThink", "GmodTests_Setup", function()
            return false
        end )

        state.victim:Spawn()

        state.drop = function( speed )
            state.dropHeight = state.victim:GetPos().z + 40

            state.victim:SetPos( state.victim:GetPos() + Vector( 0, 0, 40 ) )
            state.victim:SetVelocity( Vector( 0, 0, -speed ) )
        end

        state.hasLanded = function()
            return state.victim:OnGround() and state.victim:GetPos().z < state.dropHeight - 30
        end

        hook.Add( "GetFallDamage", "GmodTests_Setup", function( ply, speed )
            state.hookPlayer = ply
            state.hookSpeed = speed

            return state.fallDamage
        end )
    end,

    cases = {
        {
            name = "Runs with the player and how fast they hit the ground",
            async = true,
            coroutine = true,
            func = function( state )
                WaitForTicks( 5 )

                state.drop( 800 )
                while not state.hasLanded() do WaitForTicks( 1 ) end

                expect( state.hookPlayer ).to.equal( state.victim )
                expect( state.hookSpeed ).to.beBetween( 800, 900 )

                done()
            end
        },

        {
            name = "Does not run for slow falls",
            async = true,
            coroutine = true,
            func = function( state )
                WaitForTicks( 5 )

                state.drop( 400 )
                while not state.hasLanded() do WaitForTicks( 1 ) end

                expect( state.hookPlayer ).to.beNil()
                expect( state.victim:Health() ).to.equal( 100 )

                done()
            end
        },

        {
            name = "Makes falls take 10 health by default",
            async = true,
            coroutine = true,
            func = function( state )
                WaitForTicks( 5 )

                state.drop( 800 )
                while not state.hasLanded() do WaitForTicks( 1 ) end

                expect( state.victim:Health() ).to.equal( 90 )

                done()
            end
        },

        {
            name = "Deals the returned damage as DMG_FALL from the world",
            async = true,
            coroutine = true,
            func = function( state )
                WaitForTicks( 5 )

                state.fallDamage = 33

                local attacker, damageType
                hook.Add( "EntityTakeDamage", "GmodTests", function( target, damageInfo )
                    if target ~= state.victim then return end

                    attacker = damageInfo:GetAttacker()
                    damageType = damageInfo:GetDamageType()
                end )

                state.drop( 800 )
                while not state.hasLanded() do WaitForTicks( 1 ) end

                expect( state.victim:Health() ).to.equal( 67 )
                expect( attacker ).to.equal( game.GetWorld() )
                expect( damageType ).to.equal( DMG_FALL )

                done()
            end
        },

        {
            name = "Skips the damage hooks when it returns 0",
            async = true,
            coroutine = true,
            func = function( state )
                WaitForTicks( 5 )

                state.fallDamage = 0

                local calls = state.recordHooks( { "EntityTakeDamage", "PostEntityTakeDamage" } )
                state.drop( 800 )
                while not state.hasLanded() do WaitForTicks( 1 ) end

                expect( state.hookPlayer ).to.equal( state.victim )
                expect( state.victim:Health() ).to.equal( 100 )
                expect( calls ).to.deepEqual( {} )

                done()
            end
        }
    }
} )
