return WithDamageTools( {
    groupName = "GM:PlayerSilentDeath",

    cases = {
        {
            name = "Runs with a player who is still alive after Player:KillSilent",
            func = function( state )
                local hookPlayer, alive

                hook.Add( "PlayerSilentDeath", "GmodTests", function( ply )
                    hookPlayer = ply
                    alive = ply:Alive()
                end )

                state.victim:KillSilent()

                expect( hookPlayer ).to.equal( state.victim )
                expect( alive ).to.beTrue()
            end
        },

        {
            name = "Does not run after Player:Kill or lethal damage",
            func = function( state )
                local calls = state.recordHooks( { "PlayerSilentDeath" } )

                state.victim:Kill()
                state.attacker:TakeDamage( 150 )

                expect( calls ).to.deepEqual( {} )
            end
        }
    }
} )
