return WithDamageTools( {
    groupName = "Player:Kill",

    cases = {
        {
            name = "Exists on the Player metatable",
            func = function()
                local meta = assert( FindMetaTable( "Player" ) )
                expect( meta.Kill ).to.beA( "function" )
            end
        },

        {
            name = "Kills the player",
            func = function( state )
                state.victim:Kill()

                expect( state.victim:Alive() ).to.beFalse()
                expect( state.victim:Health() ).to.equal( 0 )
            end
        },

        {
            name = "Does not run the damage hooks",
            func = function( state )
                local calls = state.recordHooks( {
                    "EntityTakeDamage",
                    "PlayerShouldTakeDamage",
                    "PlayerHurt",
                    "PostEntityTakeDamage"
                } )

                state.victim:Kill()
                expect( calls ).to.deepEqual( {} )
            end
        },

        {
            name = "Runs the death hooks with the player as their own attacker",
            func = function( state )
                local doPlayerDeathAttacker, playerDeathAttacker

                hook.Add( "DoPlayerDeath", "GmodTests", function( _, attacker )
                    doPlayerDeathAttacker = attacker
                end )

                hook.Add( "PlayerDeath", "GmodTests", function( _, _, attacker )
                    playerDeathAttacker = attacker
                end )

                state.victim:Kill()

                expect( doPlayerDeathAttacker ).to.equal( state.victim )
                expect( playerDeathAttacker ).to.equal( state.victim )
            end
        },

        {
            name = "Adds a death each time, even when the player is already dead",
            func = function( state )
                local initialDeaths = state.victim:Deaths()

                state.victim:Kill()
                state.victim:Kill()

                expect( state.victim:Deaths() ).to.equal( initialDeaths + 2 )
            end
        }
    }
} )
