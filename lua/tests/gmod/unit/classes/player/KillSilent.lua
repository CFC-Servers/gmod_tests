return WithDamageTools( {
    groupName = "Player:KillSilent",

    cases = {
        {
            name = "Exists on the Player metatable",
            func = function()
                local meta = assert( FindMetaTable( "Player" ) )
                expect( meta.KillSilent ).to.beA( "function" )
            end
        },

        {
            name = "Kills the player",
            func = function( state )
                state.victim:KillSilent()

                expect( state.victim:Alive() ).to.beFalse()
                expect( state.victim:Health() ).to.equal( 0 )
            end
        },

        {
            name = "Only runs PlayerSilentDeath and PostPlayerDeath",
            func = function( state )
                local calls = state.recordHooks( {
                    "EntityTakeDamage",
                    "PlayerHurt",
                    "DoPlayerDeath",
                    "PlayerDeath",
                    "PlayerSilentDeath",
                    "PostPlayerDeath",
                    "PostEntityTakeDamage"
                } )

                state.victim:KillSilent()
                expect( calls ).to.deepEqual( { "PlayerSilentDeath", "PostPlayerDeath" } )
            end
        },

        {
            name = "Does not add a death",
            func = function( state )
                local initialDeaths = state.victim:Deaths()

                state.victim:KillSilent()
                expect( state.victim:Deaths() ).to.equal( initialDeaths )
            end
        },

        {
            name = "Does not leave a ragdoll",
            func = function( state )
                state.victim:KillSilent()
                expect( state.victim:GetRagdollEntity() ).to.beInvalid()
            end
        },

        {
            name = "Kills a player in god mode",
            func = function( state )
                state.victim:GodEnable()

                state.victim:KillSilent()
                expect( state.victim:Alive() ).to.beFalse()
            end
        }
    }
} )
