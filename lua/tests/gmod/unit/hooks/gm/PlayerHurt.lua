return WithDamageTools( {
    groupName = "GM:PlayerHurt",

    cases = {
        {
            name = "Runs with the victim, the attacker, the health left and the damage",
            func = function( state )
                local hookVictim, hookAttacker, hookHealth, hookDamage

                hook.Add( "PlayerHurt", "GmodTests", function( victim, attacker, healthRemaining, damageTaken )
                    hookVictim = victim
                    hookAttacker = attacker
                    hookHealth = healthRemaining
                    hookDamage = damageTaken
                end )

                state.victim:TakeDamageInfo( state.makeDamage( 10 ) )

                expect( hookVictim ).to.equal( state.victim )
                expect( hookAttacker ).to.equal( state.attacker )
                expect( hookHealth ).to.equal( 90 )
                expect( hookDamage ).to.equal( 10 )
            end
        },

        {
            name = "Reports the damage from before armor absorbed any",
            func = function( state )
                state.victim:SetArmor( 100 )

                local hookHealth, hookDamage
                hook.Add( "PlayerHurt", "GmodTests", function( _, _, healthRemaining, damageTaken )
                    hookHealth = healthRemaining
                    hookDamage = damageTaken
                end )

                state.victim:TakeDamageInfo( state.makeDamage( 50 ) )

                expect( hookHealth ).to.equal( 90 )
                expect( hookDamage ).to.equal( 50 )
            end
        },

        {
            name = "Does not run when a player is hurt without an attacker",
            func = function( state )
                local calls = state.recordHooks( { "PlayerHurt" } )

                local damageInfo = DamageInfo()
                damageInfo:SetDamage( 10 )
                state.victim:TakeDamageInfo( damageInfo )

                expect( state.victim:Health() ).to.equal( 90 )
                expect( calls ).to.deepEqual( {} )
            end
        },

        {
            name = "Does not run until the player has lost a whole point of health",
            func = function( state )
                local bot = state.addUnusedBot()
                local calls = state.recordHooks( { "PlayerHurt" } )

                bot:TakeDamage( 0.5 )
                expect( calls ).to.deepEqual( {} )

                bot:TakeDamage( 0.5 )
                expect( calls ).to.deepEqual( { "PlayerHurt" } )
            end
        },

        {
            name = "Does not run when the damage is blocked",
            func = function( state )
                state.victim:GodEnable()

                local calls = state.recordHooks( { "PlayerHurt" } )
                state.victim:TakeDamageInfo( state.makeDamage( 10 ) )

                expect( calls ).to.deepEqual( {} )
            end
        },

        {
            name = "Can save a player from dying by giving them health",
            func = function( state )
                hook.Add( "PlayerHurt", "GmodTests", function( victim )
                    victim:SetHealth( 100 )
                end )

                state.victim:TakeDamageInfo( state.makeDamage( 150 ) )

                expect( state.victim:Alive() ).to.beTrue()
                expect( state.victim:Health() ).to.equal( 100 )
            end
        }
    }
} )
