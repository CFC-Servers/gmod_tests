return WithDamageTools( {
    groupName = "GM:PlayerDeath",

    cases = {
        {
            name = "Runs with the victim, the inflictor and the attacker",
            func = function( state )
                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl" )
                local hookVictim, hookInflictor, hookAttacker

                hook.Add( "PlayerDeath", "GmodTests", function( victim, inflictor, attacker )
                    hookVictim = victim
                    hookInflictor = inflictor
                    hookAttacker = attacker
                end )

                state.victim:TakeDamage( 150, state.attacker, crate )

                expect( hookVictim ).to.equal( state.victim )
                expect( hookInflictor ).to.equal( crate )
                expect( hookAttacker ).to.equal( state.attacker )
            end
        },

        {
            name = "Runs with a NULL inflictor and attacker when the damage info has none",
            func = function( state )
                local hookInflictor, hookAttacker

                hook.Add( "PlayerDeath", "GmodTests", function( _, inflictor, attacker )
                    hookInflictor = inflictor
                    hookAttacker = attacker
                end )

                local damageInfo = DamageInfo()
                damageInfo:SetDamage( 150 )
                state.victim:TakeDamageInfo( damageInfo )

                expect( hookInflictor ).to.equal( NULL )
                expect( hookAttacker ).to.equal( NULL )
            end
        },

        {
            name = "Runs when the player is no longer alive",
            func = function( state )
                local alive

                hook.Add( "PlayerDeath", "GmodTests", function( victim )
                    alive = victim:Alive()
                end )

                state.victim:TakeDamageInfo( state.makeDamage( 150 ) )
                expect( alive ).to.beFalse()
            end
        }
    }
} )
