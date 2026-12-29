return WithDamageTools( {
    groupName = "GM:OnDamagedByExplosion",

    cases = {
        {
            name = "Runs with the player and the damage info when a player is hurt by an explosion",
            func = function( state )
                local hookPlayer, hookDamageInfo

                hook.Add( "OnDamagedByExplosion", "GmodTests", function( ply, damageInfo )
                    hookPlayer = ply
                    hookDamageInfo = damageInfo
                end )

                state.victim:TakeDamageInfo( state.makeDamage( 10, DMG_BLAST ) )

                expect( hookPlayer ).to.equal( state.victim )
                expect( hookDamageInfo ).to.beA( "CTakeDamageInfo" )
            end
        },

        {
            name = "Runs between PlayerHurt and PostEntityTakeDamage",
            func = function( state )
                local calls = state.recordHooks( { "PostEntityTakeDamage", "OnDamagedByExplosion", "PlayerHurt" } )

                state.victim:TakeDamageInfo( state.makeDamage( 10, DMG_BLAST ) )
                expect( calls ).to.deepEqual( { "PlayerHurt", "OnDamagedByExplosion", "PostEntityTakeDamage" } )
            end
        },

        {
            name = "Does not run for DMG_BLAST_SURFACE",
            func = function( state )
                local calls = state.recordHooks( { "OnDamagedByExplosion" } )

                state.victim:TakeDamageInfo( state.makeDamage( 10, DMG_BLAST_SURFACE ) )
                expect( calls ).to.deepEqual( {} )
            end
        },

        {
            name = "Does not run when the damage is blocked",
            func = function( state )
                state.victim:GodEnable()

                local calls = state.recordHooks( { "OnDamagedByExplosion" } )
                state.victim:TakeDamageInfo( state.makeDamage( 10, DMG_BLAST ) )

                expect( calls ).to.deepEqual( {} )
            end
        }
    }
} )
