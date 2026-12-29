return WithDamageTools( {
    groupName = "Entity:TakeDamage",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = assert( FindMetaTable( "Entity" ) )
                expect( meta.TakeDamage ).to.beA( "function" )
            end
        },

        {
            name = "Lowers the health of a player",
            func = function( state )
                state.victim:TakeDamage( 10 )
                expect( state.victim:Health() ).to.equal( 90 )
            end
        },

        {
            name = "Lowers the health of an NPC",
            func = function( state )
                local npc = state.addEntity( "npc_citizen" )
                npc:SetHealth( 100 )

                npc:TakeDamage( 10 )
                expect( npc:Health() ).to.equal( 90 )
            end
        },

        {
            name = "Lowers the health of a breakable prop",
            async = true,
            coroutine = true,
            func = function( state )
                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl" )
                WaitForTicks( 2 )

                local initialHealth = crate:Health()
                crate:TakeDamage( 10 )

                expect( initialHealth ).to.equal( 30 )
                expect( crate:Health() ).to.equal( 20 )

                done()
            end
        },

        {
            name = "Returns nothing",
            func = function( state )
                local result = state.victim:TakeDamage( 10 )
                expect( result ).to.beNil()
            end
        },

        {
            name = "Kills a player when their health reaches zero",
            func = function( state )
                state.victim:TakeDamage( 99 )
                expect( state.victim:Alive() ).to.beTrue()

                state.victim:TakeDamage( 1 )
                expect( state.victim:Alive() ).to.beFalse()
            end
        },

        {
            name = "Leaves a player with negative health when the damage is more than they had",
            func = function( state )
                state.victim:TakeDamage( 150 )
                expect( state.victim:Health() ).to.equal( -50 )
            end
        },

        {
            name = "Does not hurt a dead player",
            func = function( state )
                state.victim:TakeDamage( 150 )
                state.victim:TakeDamage( 10 )

                expect( state.victim:Health() ).to.equal( -50 )
            end
        },

        {
            name = "Does nothing with zero damage",
            func = function( state )
                state.victim:TakeDamage( 0 )
                expect( state.victim:Health() ).to.equal( 100 )
            end
        },

        {
            name = "Does not heal with negative damage",
            func = function( state )
                state.victim:SetHealth( 50 )

                state.victim:TakeDamage( -10 )
                expect( state.victim:Health() ).to.equal( 50 )
            end
        },

        {
            name = "Saves up fractions of damage on players until they add up to a whole point",
            func = function( state )
                local bot = state.addUnusedBot()

                bot:TakeDamage( 0.5 )
                local afterFirstHit = bot:Health()

                bot:TakeDamage( 0.5 )
                local afterSecondHit = bot:Health()

                expect( afterFirstHit ).to.equal( 100 )
                expect( afterSecondHit ).to.equal( 99 )
            end
        },

        {
            name = "Keeps a player's saved fractions of damage after they respawn",
            func = function( state )
                local bot = state.addUnusedBot()
                bot:TakeDamage( 0.5 )
                bot:Spawn()

                bot:TakeDamage( 0.5 )
                expect( bot:Health() ).to.equal( 99 )
            end
        },

        {
            name = "Saves up fractions of damage on NPCs until they add up to a whole point",
            func = function( state )
                local npc = state.addEntity( "npc_citizen" )
                npc:SetHealth( 100 )

                npc:TakeDamage( 0.5 )
                local afterFirstHit = npc:Health()

                npc:TakeDamage( 0.5 )
                local afterSecondHit = npc:Health()

                expect( afterFirstHit ).to.equal( 100 )
                expect( afterSecondHit ).to.equal( 99 )
            end
        },

        {
            name = "Drops fractions of damage on props",
            async = true,
            coroutine = true,
            func = function( state )
                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl" )
                WaitForTicks( 2 )

                crate:TakeDamage( 1.5 )
                crate:TakeDamage( 0.5 )
                expect( crate:Health() ).to.equal( 29 )

                done()
            end
        },

        {
            name = "Does not hurt a prop in the tick it spawned",
            async = true,
            coroutine = true,
            func = function( state )
                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl" )

                crate:TakeDamage( 500 )
                expect( crate:Health() ).to.equal( 30 )

                WaitForTicks( 2 )
                expect( crate ).to.beValid()

                done()
            end
        },

        {
            name = "Breaks and removes a prop when its health runs out",
            async = true,
            coroutine = true,
            func = function( state )
                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl" )
                WaitForTicks( 2 )

                crate:TakeDamage( 30 )
                expect( crate:IsMarkedForDeletion() ).to.beTrue()

                WaitForTicks( 2 )
                expect( crate ).to.beInvalid()

                done()
            end
        },

        {
            name = "Does not change the health of props that can't break",
            async = true,
            coroutine = true,
            func = function( state )
                local barrel = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
                barrel:SetHealth( 50 )
                WaitForTicks( 2 )

                barrel:TakeDamage( 10 )
                expect( barrel:Health() ).to.equal( 50 )

                done()
            end
        },

        {
            name = "Deals generic damage from the world when no attacker is given",
            func = function( state )
                local world = game.GetWorld()
                local attacker, inflictor, damageType

                hook.Add( "EntityTakeDamage", "GmodTests", function( _, damageInfo )
                    attacker = damageInfo:GetAttacker()
                    inflictor = damageInfo:GetInflictor()
                    damageType = damageInfo:GetDamageType()
                end )

                state.victim:TakeDamage( 10 )

                expect( attacker ).to.equal( world )
                expect( inflictor ).to.equal( world )
                expect( damageType ).to.equal( DMG_GENERIC )
            end
        },

        {
            name = "Uses the attacker as the inflictor when no inflictor is given",
            func = function( state )
                local attacker, inflictor

                hook.Add( "EntityTakeDamage", "GmodTests", function( _, damageInfo )
                    attacker = damageInfo:GetAttacker()
                    inflictor = damageInfo:GetInflictor()
                end )

                state.victim:TakeDamage( 10, state.attacker )

                expect( attacker ).to.equal( state.attacker )
                expect( inflictor ).to.equal( state.attacker )
            end
        },

        {
            name = "Uses the given attacker and inflictor",
            func = function( state )
                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl" )
                local attacker, inflictor

                hook.Add( "EntityTakeDamage", "GmodTests", function( _, damageInfo )
                    attacker = damageInfo:GetAttacker()
                    inflictor = damageInfo:GetInflictor()
                end )

                state.victim:TakeDamage( 10, state.attacker, crate )

                expect( attacker ).to.equal( state.attacker )
                expect( inflictor ).to.equal( crate )
            end
        },

        {
            name = "Succeeds when given a numeric string",
            func = function( state )
                state.victim:TakeDamage( "10" )
                expect( state.victim:Health() ).to.equal( 90 )
            end
        },

        {
            name = "Errors when given a non-numeric string",
            func = function( state )
                local subject = function()
                    state.victim:TakeDamage( "abc" )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'TakeDamage' (number expected, got string)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.victim:TakeDamage()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'TakeDamage' (number expected, got no value)" )
            end
        },

        {
            name = "Errors when called on a NULL entity",
            func = function()
                local subject = function()
                    NULL:TakeDamage( 10 )
                end

                expect( subject ).to.errWith( "Tried to use a NULL entity!" )
            end
        }
    }
} )
