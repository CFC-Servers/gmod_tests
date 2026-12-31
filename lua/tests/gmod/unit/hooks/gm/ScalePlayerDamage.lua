return WithDamageTools( {
    groupName = "GM:ScalePlayerDamage",

    cases = {
        {
            name = "Runs with the hit group and the damage info",
            func = function( state )
                local hookTarget, hookHitGroup, hookDamageInfo

                hook.Add( "ScalePlayerDamage", "GmodTests", function( target, hitGroup, damageInfo )
                    hookTarget = target
                    hookHitGroup = hitGroup
                    hookDamageInfo = damageInfo
                end )

                state.victim:DispatchTraceAttack( state.makeDamage( 10, DMG_BULLET ), { HitGroup = HITGROUP_CHEST } )

                expect( hookTarget ).to.equal( state.victim )
                expect( hookHitGroup ).to.equal( HITGROUP_CHEST )
                expect( hookDamageInfo ).to.beA( "CTakeDamageInfo" )
            end
        },

        {
            name = "Runs for trace attacks that aren't bullets",
            func = function( state )
                local calls = state.recordHooks( { "ScalePlayerDamage" } )

                state.victim:DispatchTraceAttack( state.makeDamage( 10, DMG_CLUB ), { HitGroup = HITGROUP_CHEST } )
                expect( calls ).to.deepEqual( { "ScalePlayerDamage" } )
            end
        },

        {
            name = "Runs for explosions",
            func = function( state )
                local hookHitGroup, hookDamageType

                hook.Add( "ScalePlayerDamage", "GmodTests", function( _, hitGroup, damageInfo )
                    hookHitGroup = hitGroup
                    hookDamageType = damageInfo:GetDamageType()
                end )

                util.BlastDamage( state.attacker, state.attacker, state.victim:WorldSpaceCenter() + Vector( 50, 0, 0 ), 100, 10 )
                expect( hookHitGroup ).to.equal( HITGROUP_GENERIC )
                expect( hookDamageType ).to.equal( DMG_BLAST )
            end
        },

        {
            name = "Does not run for explosions when the player is the inflictor",
            func = function( state )
                local calls = state.recordHooks( { "ScalePlayerDamage" } )

                util.BlastDamage( state.victim, state.attacker, state.victim:WorldSpaceCenter() + Vector( 50, 0, 0 ), 100, 10 )
                expect( state.victim:Health() ).to.beLessThan( 100 )
                expect( calls ).to.deepEqual( {} )
            end
        },

        {
            name = "Does not run for bullet damage from TakeDamageInfo",
            func = function( state )
                local calls = state.recordHooks( { "ScalePlayerDamage" } )

                state.victim:TakeDamageInfo( state.makeDamage( 10, DMG_BULLET ) )
                expect( calls ).to.deepEqual( {} )
            end
        },

        {
            name = "Runs before EntityTakeDamage",
            func = function( state )
                local calls = state.recordHooks( { "EntityTakeDamage", "ScalePlayerDamage" } )

                state.victim:DispatchTraceAttack( state.makeDamage( 10, DMG_BULLET ), { HitGroup = HITGROUP_CHEST } )
                expect( calls ).to.deepEqual( { "ScalePlayerDamage", "EntityTakeDamage" } )
            end
        },

        {
            name = "Doubles damage to the head by default",
            func = function( state )
                state.victim:DispatchTraceAttack( state.makeDamage( 20, DMG_BULLET ), { HitGroup = HITGROUP_HEAD } )
                expect( state.victim:Health() ).to.equal( 60 )
            end
        },

        {
            name = "Quarters damage to the arms, legs and gear by default",
            func = function( state )
                for _, hitGroup in ipairs( { HITGROUP_LEFTARM, HITGROUP_RIGHTARM, HITGROUP_LEFTLEG, HITGROUP_RIGHTLEG, HITGROUP_GEAR } ) do
                    state.victim:DispatchTraceAttack( state.makeDamage( 20, DMG_BULLET ), { HitGroup = hitGroup } )
                end

                expect( state.victim:Health() ).to.equal( 75 )
            end
        },

        {
            name = "Skips the default scaling when a hook returns false",
            func = function( state )
                hook.Add( "ScalePlayerDamage", "GmodTests", function()
                    return false
                end )

                state.victim:DispatchTraceAttack( state.makeDamage( 20, DMG_BULLET ), { HitGroup = HITGROUP_HEAD } )
                expect( state.victim:Health() ).to.equal( 80 )
            end
        },

        {
            name = "Blocks the damage and the other damage hooks when it returns true",
            func = function( state )
                local calls = state.recordHooks( { "EntityTakeDamage", "PlayerHurt", "PostEntityTakeDamage" } )

                hook.Add( "ScalePlayerDamage", "GmodTests", function()
                    return true
                end )

                state.victim:DispatchTraceAttack( state.makeDamage( 20, DMG_BULLET ), { HitGroup = HITGROUP_HEAD } )

                expect( state.victim:Health() ).to.equal( 100 )
                expect( calls ).to.deepEqual( {} )
            end
        }
    }
} )
