return WithDamageTools( {
    groupName = "GM:PlayerShouldTakeDamage",

    cases = {
        {
            name = "Runs with the player and the attacker",
            func = function( state )
                local hookPlayer, hookAttacker

                hook.Add( "PlayerShouldTakeDamage", "GmodTests", function( ply, attacker )
                    hookPlayer = ply
                    hookAttacker = attacker
                end )

                state.victim:TakeDamageInfo( state.makeDamage( 10 ) )

                expect( hookPlayer ).to.equal( state.victim )
                expect( hookAttacker ).to.equal( state.attacker )
            end
        },

        {
            name = "Runs with a NULL attacker when the damage info has none",
            func = function( state )
                local hookAttacker

                hook.Add( "PlayerShouldTakeDamage", "GmodTests", function( _, attacker )
                    hookAttacker = attacker
                end )

                local damageInfo = DamageInfo()
                damageInfo:SetDamage( 10 )
                state.victim:TakeDamageInfo( damageInfo )

                expect( hookAttacker ).to.equal( NULL )
            end
        },

        {
            name = "Blocks the damage when it returns false",
            func = function( state )
                state.victim:SetArmor( 50 )

                hook.Add( "PlayerShouldTakeDamage", "GmodTests", function()
                    return false
                end )

                state.victim:TakeDamageInfo( state.makeDamage( 10 ) )

                expect( state.victim:Health() ).to.equal( 100 )
                expect( state.victim:Armor() ).to.equal( 50 )
            end
        },

        {
            name = "Skips the armor and hurt hooks when it returns false",
            func = function( state )
                local calls = state.recordHooks( {
                    "EntityTakeDamage",
                    "HandlePlayerArmorReduction",
                    "PlayerHurt",
                    "PostEntityTakeDamage"
                } )

                hook.Add( "PlayerShouldTakeDamage", "GmodTests", function()
                    return false
                end )

                state.victim:TakeDamageInfo( state.makeDamage( 10 ) )
                expect( calls ).to.deepEqual( { "EntityTakeDamage", "PostEntityTakeDamage" } )
            end
        },

        {
            name = "Does not run for players in god mode",
            func = function( state )
                state.victim:GodEnable()

                local calls = state.recordHooks( { "PlayerShouldTakeDamage" } )
                state.victim:TakeDamageInfo( state.makeDamage( 10 ) )

                expect( calls ).to.deepEqual( {} )
            end
        },

        {
            name = "Does not run for dead players",
            func = function( state )
                state.victim:Kill()

                local calls = state.recordHooks( { "PlayerShouldTakeDamage" } )
                state.victim:TakeDamageInfo( state.makeDamage( 10 ) )

                expect( calls ).to.deepEqual( {} )
            end
        }
    }
} )
