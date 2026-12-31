--- @type GLuaTest_TestGroup
return WithBotTestTools( WithEntityTools( {
    groupName = "Entity:FireBullets",

    beforeEach = function( state )
        state.turret = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
        state.turret:GetPhysicsObject():EnableMotion( false )

        state.target = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl", { origin = "200 0 1000" } )
        state.target:GetPhysicsObject():EnableMotion( false )

        state.hits = {}
        hook.Add( "EntityTakeDamage", "gmod_tests", function( ent, damageInfo )
            if ent ~= state.target then return end

            table.insert( state.hits, {
                damage = damageInfo:GetDamage(),
                damageType = damageInfo:GetDamageType(),
                attacker = damageInfo:GetAttacker(),
                inflictor = damageInfo:GetInflictor()
            } )
        end )

        state.fire = function( bulletInfo )
            bulletInfo.Src = bulletInfo.Src or Vector( 50, 0, 1010 )
            bulletInfo.Dir = Vector( 1, 0, 0 )
            state.turret:FireBullets( bulletInfo )
        end
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.FireBullets ).to.beA( "function" )
            end
        },

        {
            name = "Returns nothing",
            func = function( state )
                local returnCount = select( "#", state.turret:FireBullets( {} ) )
                expect( returnCount ).to.equal( 0 )
            end
        },

        {
            name = "Hurts what it hits right away, with 1 damage by default",
            func = function( state )
                state.fire( {} )

                local hit = state.hits[1]
                expect( #state.hits ).to.equal( 1 )
                expect( hit.damage ).to.equal( 1 )
                expect( bit.band( hit.damageType, DMG_BULLET ) ).to.equal( DMG_BULLET )
                expect( hit.attacker ).to.equal( state.turret )
                expect( hit.inflictor ).to.equal( state.turret )
            end
        },

        {
            name = "Uses the given attacker and inflictor",
            func = function( state )
                local shooter = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "0 300 1000" } )
                local gun = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "0 600 1000" } )

                state.fire( { Attacker = shooter, Inflictor = gun } )
                expect( state.hits[1].attacker ).to.equal( shooter )
                expect( state.hits[1].inflictor ).to.equal( gun )
            end
        },

        {
            name = "Passes a NULL inflictor to GM:EntityFireBullets when none is given",
            func = function( state )
                local hookInflictor
                hook.Add( "EntityFireBullets", "gmod_tests", function( _, bulletInfo )
                    hookInflictor = bulletInfo.Inflictor
                end )

                state.fire( {} )
                expect( hookInflictor ).to.equal( NULL )
                expect( state.hits[1].inflictor ).to.equal( state.turret )
            end
        },

        {
            name = "Uses the player as the inflictor when it's called on the weapon_smg1 they hold, but not on their weapon_shotgun",
            func = function( state )
                state.bot = state.addBot()
                state.bot:Spawn()
                state.bot:StripWeapons()

                local smg = state.bot:Give( "weapon_smg1" )
                smg:FireBullets( { Src = Vector( 50, 0, 1010 ), Dir = Vector( 1, 0, 0 ) } )
                expect( state.hits[1].attacker ).to.equal( smg )
                expect( state.hits[1].inflictor ).to.equal( state.bot )

                local shotgun = state.bot:Give( "weapon_shotgun" )
                shotgun:FireBullets( { Src = Vector( 50, 0, 1010 ), Dir = Vector( 1, 0, 0 ) } )
                expect( state.hits[2].attacker ).to.equal( shotgun )
                expect( state.hits[2].inflictor ).to.equal( shotgun )
            end,

            cleanup = function( state )
                if IsValid( state.bot ) then state.bot:Spawn() end
            end
        },

        {
            name = "Runs the callback for each bullet but adds up their damage into one hit",
            func = function( state )
                local callbackCount = 0

                state.fire( {
                    Num = 3,
                    Damage = 2,
                    Callback = function()
                        callbackCount = callbackCount + 1
                    end
                } )

                expect( callbackCount ).to.equal( 3 )
                expect( #state.hits ).to.equal( 1 )
                expect( state.hits[1].damage ).to.equal( 6 )
            end
        },

        {
            name = "Takes the damage from the ammo type when the damage is 0",
            func = function( state )
                state.fire( { Damage = 0 } )
                expect( state.hits[1].damage ).to.equal( 0 )

                state.fire( { Damage = 0, AmmoType = "Pistol" } )
                expect( state.hits[2].damage ).to.beGreaterThan( 0 )
            end
        },

        {
            name = "Lets the callback change the damage before it's dealt",
            func = function( state )
                local callbackAttacker, hitEnt

                state.fire( {
                    Damage = 5,
                    Callback = function( attacker, trace, damageInfo )
                        callbackAttacker = attacker
                        hitEnt = trace.Entity
                        damageInfo:SetDamage( 9 )
                    end
                } )

                expect( callbackAttacker ).to.equal( state.turret )
                expect( hitEnt ).to.equal( state.target )
                expect( state.hits[1].damage ).to.equal( 9 )
            end
        },

        {
            name = "Only skips the damage when the callback returns a table, not for false",
            func = function( state )
                state.fire( {
                    Callback = function()
                        return false
                    end
                } )

                expect( #state.hits ).to.equal( 1 )

                state.fire( {
                    Callback = function()
                        return { damage = false }
                    end
                } )

                expect( #state.hits ).to.equal( 1 )
            end
        },

        {
            name = "Passes through the entity that fires and the ignored entity",
            func = function( state )
                state.fire( { Src = Vector( -100, 0, 1010 ) } )
                expect( #state.hits ).to.equal( 1 )

                state.fire( { IgnoreEntity = state.target } )
                expect( #state.hits ).to.equal( 1 )
            end
        },

        {
            name = "Hits things that are next to its path with a hull size",
            func = function( state )
                local aboveTarget = Vector( 50, 0, 1027 )

                state.fire( { Src = aboveTarget } )
                expect( #state.hits ).to.equal( 0 )

                state.fire( { Src = aboveTarget, HullSize = 20 } )
                expect( #state.hits ).to.equal( 1 )
            end
        },

        {
            name = "Sends each bullet in a slightly different direction with a spread",
            func = function( state )
                local getHitHeights = function( spread )
                    local heights = {}

                    state.fire( {
                        Num = 20,
                        Spread = spread,
                        Callback = function( _, trace )
                            table.insert( heights, trace.HitPos.z )
                        end
                    } )

                    return heights
                end

                local straight = getHitHeights( nil )
                expect( #straight ).to.equal( 20 )
                expect( math.max( unpack( straight ) ) - math.min( unpack( straight ) ) ).to.equal( 0 )

                local spread = getHitHeights( Vector( 0.05, 0.05, 0 ) )
                expect( #spread ).to.equal( 20 )
                expect( math.max( unpack( spread ) ) - math.min( unpack( spread ) ) ).to.beBetween( 1, 20 )
            end
        },

        {
            name = "Multiplies the force of the damage, which is 1 by default",
            func = function( state )
                local getDamageForce = function( force )
                    local damageForce

                    state.fire( {
                        Damage = 5,
                        Force = force,
                        Callback = function( _, _, damageInfo )
                            damageForce = damageInfo:GetDamageForce().x
                        end
                    } )

                    return damageForce
                end

                local normalForce = getDamageForce( 1 )
                expect( normalForce ).to.beGreaterThan( 0 )
                expect( getDamageForce( nil ) ).to.aboutEqual( normalForce, 0.1 )
                expect( getDamageForce( 10 ) ).to.aboutEqual( normalForce * 10, 1 )
                expect( getDamageForce( 0 ) ).to.equal( 0 )
            end
        },

        {
            name = "Does not run the callback when nothing is within the distance",
            func = function( state )
                local callbackCount = 0

                state.fire( {
                    Distance = 20,
                    Callback = function()
                        callbackCount = callbackCount + 1
                    end
                } )

                expect( callbackCount ).to.equal( 0 )
                expect( #state.hits ).to.equal( 0 )
            end
        },

        {
            name = "Lets GM:EntityFireBullets change or stop the bullet without changing the given table",
            func = function( state )
                hook.Add( "EntityFireBullets", "gmod_tests", function( _, bulletInfo )
                    bulletInfo.Damage = 11
                end )

                local bulletInfo = { Damage = 5 }
                state.fire( bulletInfo )
                expect( state.hits[1].damage ).to.equal( 11 )
                expect( bulletInfo.Damage ).to.equal( 5 )

                hook.Add( "EntityFireBullets", "gmod_tests", function()
                    return false
                end )

                state.fire( bulletInfo )
                expect( #state.hits ).to.equal( 1 )
            end
        },

        {
            name = "Errors without a table",
            func = function( state )
                local subject = function()
                    state.turret:FireBullets()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'FireBullets' (table expected, got no value)" )
            end
        }
    }
} ) )
