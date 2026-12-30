return WithDamageTools( {
    groupName = "GM:EntityTakeDamage",

    cases = {
        {
            name = "Runs with the target and the damage info",
            func = function( state )
                local hookTarget, hookDamageInfo

                hook.Add( "EntityTakeDamage", "GmodTests", function( target, damageInfo )
                    hookTarget = target
                    hookDamageInfo = damageInfo
                end )

                state.victim:TakeDamage( 10 )

                expect( hookTarget ).to.equal( state.victim )
                expect( hookDamageInfo ).to.beA( "CTakeDamageInfo" )
            end
        },

        {
            name = "Runs before the other damage hooks",
            func = function( state )
                local calls = state.recordHooks( {
                    "PostEntityTakeDamage",
                    "PlayerHurt",
                    "HandlePlayerArmorReduction",
                    "PlayerShouldTakeDamage",
                    "EntityTakeDamage"
                } )

                state.victim:TakeDamageInfo( state.makeDamage( 10 ) )

                expect( calls ).to.deepEqual( {
                    "EntityTakeDamage",
                    "PlayerShouldTakeDamage",
                    "HandlePlayerArmorReduction",
                    "PlayerHurt",
                    "PostEntityTakeDamage"
                } )
            end
        },

        {
            name = "Blocks the damage and the other damage hooks when it returns true",
            func = function( state )
                state.victim:SetArmor( 50 )

                local calls = state.recordHooks( {
                    "PlayerShouldTakeDamage",
                    "HandlePlayerArmorReduction",
                    "PlayerHurt",
                    "PostEntityTakeDamage"
                } )

                hook.Add( "EntityTakeDamage", "GmodTests", function()
                    return true
                end )

                state.victim:TakeDamageInfo( state.makeDamage( 10 ) )

                expect( state.victim:Health() ).to.equal( 100 )
                expect( state.victim:Armor() ).to.equal( 50 )
                expect( calls ).to.deepEqual( {} )
            end
        },

        {
            name = "Does not block the damage when it returns false",
            func = function( state )
                hook.Add( "EntityTakeDamage", "GmodTests", function()
                    return false
                end )

                state.victim:TakeDamage( 10 )
                expect( state.victim:Health() ).to.equal( 90 )
            end
        },

        {
            name = "Does not block the damage when it returns a truthy value other than true",
            func = function( state )
                hook.Add( "EntityTakeDamage", "GmodTests", function()
                    ---@diagnostic disable-next-line: return-type-mismatch -- intentionally not a boolean
                    return 1
                end )

                state.victim:TakeDamage( 10 )
                expect( state.victim:Health() ).to.equal( 90 )
            end
        },

        {
            name = "Can change how much damage is dealt",
            func = function( state )
                hook.Add( "EntityTakeDamage", "GmodTests", function( _, damageInfo )
                    damageInfo:ScaleDamage( 3 )
                end )

                state.victim:TakeDamage( 10 )
                expect( state.victim:Health() ).to.equal( 70 )
            end
        },

        {
            name = "Does not change the damage info that was given to TakeDamageInfo",
            func = function( state )
                hook.Add( "EntityTakeDamage", "GmodTests", function( _, damageInfo )
                    damageInfo:SetDamage( 20 )
                end )

                local damageInfo = state.makeDamage( 10 )
                state.victim:TakeDamageInfo( damageInfo )

                expect( state.victim:Health() ).to.equal( 80 )
                expect( damageInfo:GetDamage() ).to.equal( 10 )
            end
        },

        {
            name = "Can change who gets the kill",
            func = function( state )
                local killer

                hook.Add( "EntityTakeDamage", "GmodTests", function( target, damageInfo )
                    damageInfo:SetAttacker( target )
                end )

                hook.Add( "PlayerDeath", "GmodTests", function( _, _, attacker )
                    killer = attacker
                end )

                state.victim:TakeDamageInfo( state.makeDamage( 100 ) )
                expect( killer ).to.equal( state.victim )
            end
        },

        {
            name = "Can deal damage to a different entity",
            func = function( state )
                hook.Add( "EntityTakeDamage", "GmodTests", function( target )
                    if target ~= state.victim then return end
                    state.attacker:TakeDamage( 5 )
                end )

                state.victim:TakeDamage( 10 )

                expect( state.victim:Health() ).to.equal( 90 )
                expect( state.attacker:Health() ).to.equal( 95 )
            end
        },

        {
            name = "Runs for players in god mode",
            func = function( state )
                state.victim:GodEnable()

                local calls = state.recordHooks( { "EntityTakeDamage" } )
                state.victim:TakeDamage( 10 )

                expect( calls ).to.deepEqual( { "EntityTakeDamage" } )
            end
        },

        {
            name = "Runs for dead players",
            func = function( state )
                state.victim:Kill()

                local calls = state.recordHooks( { "EntityTakeDamage" } )
                state.victim:TakeDamage( 10 )

                expect( calls ).to.deepEqual( { "EntityTakeDamage" } )
            end
        },

        {
            name = "Runs for zero and negative damage",
            func = function( state )
                local calls = state.recordHooks( { "EntityTakeDamage" } )

                state.victim:TakeDamage( 0 )
                state.victim:TakeDamage( -10 )

                expect( calls ).to.deepEqual( { "EntityTakeDamage", "EntityTakeDamage" } )
            end
        },

        {
            name = "Does not run for damage that the entity's damage filter rejects",
            cleanup = function( state )
                state.victim:Input( "SetDamageFilter", nil, nil, "" )
            end,
            func = function( state )
                state.addEntity( "filter_damage_type", nil, {
                    damagetype = tostring( DMG_BULLET ),
                    targetname = "gmod_tests_damage_filter"
                } )
                state.victim:Input( "SetDamageFilter", nil, nil, "gmod_tests_damage_filter" )

                local calls = state.recordHooks( { "EntityTakeDamage", "PostEntityTakeDamage" } )
                state.victim:TakeDamageInfo( state.makeDamage( 10, DMG_CLUB ) )

                expect( calls ).to.deepEqual( {} )
            end
        }
    }
} )
