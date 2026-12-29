return WithDamageTools( {
    groupName = "util.BlastDamageInfo",

    beforeEach = function( state )
        state.center = state.victim:WorldSpaceCenter()
    end,

    cases = {
        {
            name = "Exists on the util table",
            func = function()
                expect( util.BlastDamageInfo ).to.beA( "function" )
            end
        },

        {
            name = "Deals the full damage at the center",
            func = function( state )
                util.BlastDamageInfo( state.makeDamage( 50 ), state.center, 100 )
                expect( state.victim:Health() ).to.equal( 50 )
            end
        },

        {
            name = "Returns nothing",
            func = function( state )
                local result = util.BlastDamageInfo( state.makeDamage( 50 ), state.center, 100 )
                expect( result ).to.beNil()
            end
        },

        {
            name = "Does not hurt entities outside the radius",
            func = function( state )
                util.BlastDamageInfo( state.makeDamage( 50 ), state.center - Vector( 300, 0, 0 ), 100 )
                expect( state.victim:Health() ).to.equal( 100 )
            end
        },

        {
            name = "Keeps the damage type, attacker and inflictor of the damage info",
            func = function( state )
                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl" )

                local damageInfo = state.makeDamage( 50, DMG_CLUB )
                damageInfo:SetInflictor( crate )

                local damageType, attacker, inflictor
                hook.Add( "EntityTakeDamage", "GmodTests", function( target, hookDamageInfo )
                    if target ~= state.victim then return end

                    damageType = hookDamageInfo:GetDamageType()
                    attacker = hookDamageInfo:GetAttacker()
                    inflictor = hookDamageInfo:GetInflictor()
                end )

                util.BlastDamageInfo( damageInfo, state.center, 100 )

                expect( damageType ).to.equal( DMG_CLUB )
                expect( attacker ).to.equal( state.attacker )
                expect( inflictor ).to.equal( crate )
            end
        },

        {
            name = "Does not change the damage in the given damage info",
            func = function( state )
                local damageInfo = state.makeDamage( 50 )

                util.BlastDamageInfo( damageInfo, state.center + Vector( 50, 0, 0 ), 100 )
                expect( damageInfo:GetDamage() ).to.equal( 50 )
            end
        },

        {
            name = "Errors when given no radius",
            func = function( state )
                local damageInfo = state.makeDamage( 50 )

                local subject = function()
                    util.BlastDamageInfo( damageInfo, state.center )
                end

                expect( subject ).to.errWith( "bad argument #3 to 'BlastDamageInfo' (number expected, got no value)" )
            end
        }
    }
} )
