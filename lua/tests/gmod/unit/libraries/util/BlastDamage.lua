return WithDamageTools( {
    groupName = "util.BlastDamage",

    beforeEach = function( state )
        state.victim:SetMoveType( MOVETYPE_NONE )
        state.center = state.victim:WorldSpaceCenter()

        hook.Add( "EntityTakeDamage", "GmodTests_Setup", function( target, damageInfo )
            if target ~= state.victim then return end

            state.damage = damageInfo:GetDamage()
            state.damageType = damageInfo:GetDamageType()
            state.hookAttacker = damageInfo:GetAttacker()
            state.hookInflictor = damageInfo:GetInflictor()
        end )
    end,

    cases = {
        {
            name = "Exists on the util table",
            func = function()
                expect( util.BlastDamage ).to.beA( "function" )
            end
        },

        {
            name = "Deals the full damage at the center",
            func = function( state )
                util.BlastDamage( state.attacker, state.attacker, state.center, 100, 50 )

                expect( state.damage ).to.equal( 50 )
                expect( state.victim:Health() ).to.equal( 50 )
            end
        },

        {
            name = "Returns nothing",
            func = function( state )
                local result = util.BlastDamage( state.attacker, state.attacker, state.center, 100, 50 )
                expect( result ).to.beNil()
            end
        },

        {
            name = "Deals less damage further from the center",
            func = function( state )
                util.BlastDamage( state.attacker, state.attacker, state.center + Vector( 50, 0, 0 ), 150, 50 )
                local near = state.damage

                util.BlastDamage( state.attacker, state.attacker, state.center + Vector( 100, 0, 0 ), 150, 50 )
                local far = state.damage

                expect( near ).to.beLessThan( 50 )
                expect( far ).to.beLessThan( near )
                expect( far ).to.beGreaterThan( 0 )
            end
        },

        {
            name = "Does not hurt entities outside the radius",
            func = function( state )
                util.BlastDamage( state.attacker, state.attacker, state.center - Vector( 300, 0, 0 ), 100, 50 )

                expect( state.damage ).to.beNil()
                expect( state.victim:Health() ).to.equal( 100 )
            end
        },

        {
            name = "Does not hurt entities behind a solid prop",
            func = function( state )
                local wall = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
                wall:PhysicsInitBox( Vector( -4, -80, -80 ), Vector( 4, 80, 80 ) )
                wall:GetPhysicsObject():EnableMotion( false )
                wall:SetPos( state.center - Vector( 60, 0, 0 ) )

                local origin = state.center - Vector( 120, 0, 0 )
                util.BlastDamage( state.attacker, state.attacker, origin, 300, 50 )
                expect( state.damage ).to.beNil()

                wall:SetNotSolid( true )
                util.BlastDamage( state.attacker, state.attacker, origin, 300, 50 )
                expect( state.damage ).to.beGreaterThan( 0 )
            end
        },

        {
            name = "Uses the given inflictor and attacker",
            func = function( state )
                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl" )
                util.BlastDamage( crate, state.attacker, state.center, 100, 50 )

                expect( state.hookInflictor ).to.equal( crate )
                expect( state.hookAttacker ).to.equal( state.attacker )
            end
        },

        {
            name = "Hurts the attacker as much as anyone else",
            func = function( state )
                util.BlastDamage( state.attacker, state.victim, state.center, 100, 50 )
                expect( state.damage ).to.equal( 50 )
            end
        },

        {
            name = "Hurts the inflictor based on the distance from 1 unit above the origin to their eyes",
            func = function( state )
                local origin = state.victim:EyePos() - Vector( 0, 0, 1 )

                util.BlastDamage( state.victim, state.attacker, origin + Vector( 25, 0, 0 ), 100, 40 )
                expect( state.damage ).to.aboutEqual( 30, 0.01 )

                util.BlastDamage( state.victim, state.attacker, origin + Vector( 75, 0, 0 ), 100, 40 )
                expect( state.damage ).to.aboutEqual( 10, 0.01 )

                state.damage = nil
                util.BlastDamage( state.victim, state.attacker, origin + Vector( 100, 0, 0 ), 100, 40 )
                expect( state.damage ).to.beNil()
            end
        },

        {
            name = "Hurts a prop that is the inflictor based on the distance to its center",
            async = true,
            coroutine = true,
            func = function( state )
                local barrel = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
                barrel:GetPhysicsObject():EnableMotion( false )
                WaitForTicks( 2 )

                local damage

                hook.Add( "EntityTakeDamage", "GmodTests", function( target, damageInfo )
                    if target == barrel then damage = damageInfo:GetDamage() end
                end )

                local origin = barrel:WorldSpaceCenter() + Vector( 50, 0, -1 )
                util.BlastDamage( barrel, state.attacker, origin, 100, 40 )
                expect( damage ).to.aboutEqual( 20, 0.01 )

                done()
            end
        },

        {
            name = "Hurts an NPC that is the inflictor based on the distance to its body target",
            func = function( state )
                local kleiner = state.addEntity( "npc_kleiner" )
                local damage

                hook.Add( "EntityTakeDamage", "GmodTests", function( target, damageInfo )
                    if target == kleiner then damage = damageInfo:GetDamage() end
                end )

                local origin = kleiner:WorldSpaceCenter() + Vector( 60, 0, 0 )
                util.BlastDamage( kleiner, state.attacker, origin, 100, 40 )

                local measuredFrom = origin + Vector( 0, 0, 1 )
                local distance = kleiner:BodyTarget( measuredFrom ):Distance( measuredFrom )
                expect( damage ).to.aboutEqual( 40 * ( 1 - distance / 100 ), 0.05 )
            end
        },

        {
            name = "Deals DMG_BLAST by default",
            func = function( state )
                util.BlastDamage( state.attacker, state.attacker, state.center, 100, 50 )
                expect( state.damageType ).to.equal( DMG_BLAST )
            end
        },

        {
            name = "Deals the given damage type",
            when = VERSION >= 261211,
            func = function( state )
                util.BlastDamage( state.attacker, state.attacker, state.center, 100, 50, DMG_CLUB )
                expect( state.damageType ).to.equal( DMG_CLUB )
            end
        },

        {
            name = "Ignores the given damage type (before 2026.12.11)",
            when = VERSION < 261211,
            func = function( state )
                util.BlastDamage( state.attacker, state.attacker, state.center, 100, 50, DMG_CLUB )
                expect( state.damageType ).to.equal( DMG_BLAST )
            end
        },

        {
            name = "Errors when given a NULL inflictor or attacker",
            func = function( state )
                local nullInflictor = function()
                    util.BlastDamage( NULL, state.attacker, state.center, 100, 50 )
                end
                expect( nullInflictor ).to.errWith( "Tried to use a NULL entity!" )

                local nullAttacker = function()
                    util.BlastDamage( state.attacker, NULL, state.center, 100, 50 )
                end
                expect( nullAttacker ).to.errWith( "Tried to use a NULL entity!" )
            end
        },

        {
            name = "Errors when given no damage",
            func = function( state )
                local subject = function()
                    util.BlastDamage( state.attacker, state.attacker, state.center, 100 )
                end

                expect( subject ).to.errWith( "bad argument #5 to 'BlastDamage' (number expected, got no value)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function()
                local subject = function()
                    util.BlastDamage()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'BlastDamage' (Entity expected, got no value)" )
            end
        }
    }
} )
