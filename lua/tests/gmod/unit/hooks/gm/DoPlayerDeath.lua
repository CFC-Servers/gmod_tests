return WithDamageTools( {
    groupName = "GM:DoPlayerDeath",

    cases = {
        {
            name = "Runs with the player, the attacker and the damage info",
            func = function( state )
                local hookPlayer, hookAttacker, hookDamage

                hook.Add( "DoPlayerDeath", "GmodTests", function( ply, attacker, damageInfo )
                    hookPlayer = ply
                    hookAttacker = attacker
                    hookDamage = damageInfo:GetDamage()
                end )

                state.victim:TakeDamageInfo( state.makeDamage( 150 ) )

                expect( hookPlayer ).to.equal( state.victim )
                expect( hookAttacker ).to.equal( state.attacker )
                expect( hookDamage ).to.equal( 150 )
            end
        },

        {
            name = "Runs after PlayerHurt and before the other death hooks",
            func = function( state )
                local calls = state.recordHooks( {
                    "PostEntityTakeDamage",
                    "PostPlayerDeath",
                    "PlayerDeath",
                    "DoPlayerDeath",
                    "PlayerHurt"
                } )

                state.victim:TakeDamageInfo( state.makeDamage( 150 ) )

                expect( calls ).to.deepEqual( {
                    "PlayerHurt",
                    "DoPlayerDeath",
                    "PlayerDeath",
                    "PostPlayerDeath",
                    "PostEntityTakeDamage"
                } )
            end
        },

        {
            name = "Runs when the player is no longer alive",
            func = function( state )
                local alive

                hook.Add( "DoPlayerDeath", "GmodTests", function( ply )
                    alive = ply:Alive()
                end )

                state.victim:TakeDamageInfo( state.makeDamage( 150 ) )
                expect( alive ).to.beFalse()
            end
        },

        {
            name = "Creates a ragdoll by default",
            func = function( state )
                state.victim:TakeDamageInfo( state.makeDamage( 150 ) )
                expect( state.victim:GetRagdollEntity() ).to.beValid()
            end
        },

        {
            name = "Does not create a ragdoll for DMG_REMOVENORAGDOLL by default",
            func = function( state )
                state.victim:TakeDamageInfo( state.makeDamage( 150, DMG_REMOVENORAGDOLL ) )
                expect( state.victim:GetRagdollEntity() ).to.beInvalid()
            end
        },

        {
            name = "Adds a death to the player and a frag to the attacker by default",
            func = function( state )
                local initialDeaths = state.victim:Deaths()
                local initialFrags = state.attacker:Frags()

                state.victim:TakeDamageInfo( state.makeDamage( 150 ) )

                expect( state.victim:Deaths() ).to.equal( initialDeaths + 1 )
                expect( state.attacker:Frags() ).to.equal( initialFrags + 1 )
            end
        },

        {
            name = "Takes a frag from players who kill themselves by default",
            func = function( state )
                local initialFrags = state.victim:Frags()

                state.victim:Kill()
                expect( state.victim:Frags() ).to.equal( initialFrags - 1 )
            end
        }
    }
} )
