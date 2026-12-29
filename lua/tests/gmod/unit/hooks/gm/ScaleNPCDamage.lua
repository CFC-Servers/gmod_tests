return WithDamageTools( {
    groupName = "GM:ScaleNPCDamage",

    cases = {
        {
            name = "Runs with the hit group and the damage info",
            func = function( state )
                local npc = state.addEntity( "npc_citizen" )
                npc:SetHealth( 100 )

                local hookTarget, hookHitGroup, hookDamageInfo

                hook.Add( "ScaleNPCDamage", "GmodTests", function( target, hitGroup, damageInfo )
                    hookTarget = target
                    hookHitGroup = hitGroup
                    hookDamageInfo = damageInfo
                end )

                npc:DispatchTraceAttack( state.makeDamage( 10, DMG_BULLET ), { HitGroup = HITGROUP_CHEST } )

                expect( hookTarget ).to.equal( npc )
                expect( hookHitGroup ).to.equal( HITGROUP_CHEST )
                expect( hookDamageInfo ).to.beA( "CTakeDamageInfo" )
            end
        },

        {
            name = "Runs for trace attacks that aren't bullets",
            func = function( state )
                local npc = state.addEntity( "npc_citizen" )
                npc:SetHealth( 100 )

                local calls = state.recordHooks( { "ScaleNPCDamage" } )

                npc:DispatchTraceAttack( state.makeDamage( 10, DMG_CLUB ), { HitGroup = HITGROUP_CHEST } )
                expect( calls ).to.deepEqual( { "ScaleNPCDamage" } )
            end
        },

        {
            name = "Does not run for bullet damage from TakeDamageInfo",
            func = function( state )
                local npc = state.addEntity( "npc_citizen" )
                npc:SetHealth( 100 )

                local calls = state.recordHooks( { "ScaleNPCDamage" } )

                npc:TakeDamageInfo( state.makeDamage( 10, DMG_BULLET ) )
                expect( calls ).to.deepEqual( {} )
            end
        },

        {
            name = "Runs before EntityTakeDamage",
            func = function( state )
                local npc = state.addEntity( "npc_citizen" )
                npc:SetHealth( 100 )

                local calls = state.recordHooks( { "EntityTakeDamage", "ScaleNPCDamage" } )

                npc:DispatchTraceAttack( state.makeDamage( 10, DMG_BULLET ), { HitGroup = HITGROUP_CHEST } )
                expect( calls ).to.deepEqual( { "ScaleNPCDamage", "EntityTakeDamage" } )
            end
        },

        {
            name = "Doubles damage to the head by default",
            func = function( state )
                local npc = state.addEntity( "npc_citizen" )
                npc:SetHealth( 100 )

                npc:DispatchTraceAttack( state.makeDamage( 20, DMG_BULLET ), { HitGroup = HITGROUP_HEAD } )
                expect( npc:Health() ).to.equal( 60 )
            end
        },

        {
            name = "Quarters damage to the arms, legs and gear by default",
            func = function( state )
                local npc = state.addEntity( "npc_citizen" )
                npc:SetHealth( 100 )

                for _, hitGroup in ipairs( { HITGROUP_LEFTARM, HITGROUP_RIGHTARM, HITGROUP_LEFTLEG, HITGROUP_RIGHTLEG, HITGROUP_GEAR } ) do
                    npc:DispatchTraceAttack( state.makeDamage( 20, DMG_BULLET ), { HitGroup = hitGroup } )
                end

                expect( npc:Health() ).to.equal( 75 )
            end
        },

        {
            name = "Skips the default scaling when a hook returns false",
            func = function( state )
                local npc = state.addEntity( "npc_citizen" )
                npc:SetHealth( 100 )

                hook.Add( "ScaleNPCDamage", "GmodTests", function()
                    return false
                end )

                npc:DispatchTraceAttack( state.makeDamage( 20, DMG_BULLET ), { HitGroup = HITGROUP_HEAD } )
                expect( npc:Health() ).to.equal( 80 )
            end
        },

        {
            name = "Does not block the damage when it returns true",
            func = function( state )
                local npc = state.addEntity( "npc_citizen" )
                npc:SetHealth( 100 )

                hook.Add( "ScaleNPCDamage", "GmodTests", function()
                    return true
                end )

                npc:DispatchTraceAttack( state.makeDamage( 20, DMG_BULLET ), { HitGroup = HITGROUP_CHEST } )
                expect( npc:Health() ).to.equal( 80 )
            end
        }
    }
} )
