return WithDamageTools( {
    groupName = "GM:PostPlayerDeath",

    cases = {
        {
            name = "Runs with the player when they are killed by damage",
            func = function( state )
                local hookPlayer

                hook.Add( "PostPlayerDeath", "GmodTests", function( ply )
                    hookPlayer = ply
                end )

                state.victim:TakeDamageInfo( state.makeDamage( 150 ) )
                expect( hookPlayer ).to.equal( state.victim )
            end
        },

        {
            name = "Runs with a player who is no longer alive after Player:KillSilent",
            func = function( state )
                local hookPlayer, alive

                hook.Add( "PostPlayerDeath", "GmodTests", function( ply )
                    hookPlayer = ply
                    alive = ply:Alive()
                end )

                state.victim:KillSilent()

                expect( hookPlayer ).to.equal( state.victim )
                expect( alive ).to.beFalse()
            end
        }
    }
} )
