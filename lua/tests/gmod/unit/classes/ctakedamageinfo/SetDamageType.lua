local typesWithoutForce = {
    DMG_CRUSH, DMG_BURN, DMG_FALL, DMG_PREVENT_PHYSICS_FORCE, DMG_DROWN, DMG_PARALYZE, DMG_NERVEGAS, DMG_POISON,
    DMG_RADIATION, DMG_DROWNRECOVER, DMG_ACID, DMG_SLOWBURN, DMG_PHYSGUN, DMG_PLASMA
}

return WithDamageTools( {
    groupName = "CTakeDamageInfo:SetDamageType",

    beforeEach = function( state )
        state.dmgInfo = DamageInfo()
    end,

    cases = {
        {
            name = "Exists on the CTakeDamageInfo metatable",
            func = function( state )
                local meta = debug.getmetatable( state.dmgInfo )
                expect( meta.SetDamageType ).to.beA( "function" )
            end
        },

        {
            name = "Returns nothing",
            func = function( state )
                local result = state.dmgInfo:SetDamageType( DMG_BULLET )
                expect( result ).to.beNil()
            end
        },

        {
            name = "Sets damage type correctly (single flag number)",
            func = function( state )
                local expectedType = DMG_BULLET

                state.dmgInfo:SetDamageType( expectedType )
                expect( state.dmgInfo:GetDamageType() ).to.equal( expectedType )
            end
        },

        {
            name = "Sets damage type correctly (multiple flags number)",
            func = function( state )
                local expectedType = DMG_BLAST + DMG_CLUB

                state.dmgInfo:SetDamageType( expectedType )
                expect( state.dmgInfo:GetDamageType() ).to.equal( expectedType )
            end
        },

        {
            name = "Sets damage type correctly (zero number)",
            func = function( state )
                state.dmgInfo:SetDamageType( DMG_BULLET )

                local expectedType = 0
                state.dmgInfo:SetDamageType( expectedType )

                expect( state.dmgInfo:GetDamageType() ).to.equal( expectedType )
            end
        },

        {
            name = "Sets damage type correctly (single flag numeric string)",
            func = function( state )
                local expectedType = DMG_SHOCK

                state.dmgInfo:SetDamageType( tostring( expectedType ) )
                expect( state.dmgInfo:GetDamageType() ).to.equal( expectedType )
            end
        },

        {
            name = "Sets damage type correctly (multiple flags numeric string)",
            func = function( state )
                local expectedType = DMG_BURN + DMG_DROWN

                state.dmgInfo:SetDamageType( tostring( expectedType ) )
                expect( state.dmgInfo:GetDamageType() ).to.equal( expectedType )
            end
        },

        {
            name = "Sets damage type correctly (zero numeric string)",
            func = function( state )
                state.dmgInfo:SetDamageType( DMG_BULLET )

                local expectedType = 0
                state.dmgInfo:SetDamageType( tostring( expectedType ) )

                expect( state.dmgInfo:GetDamageType() ).to.equal( expectedType )
            end
        },

        {
            name = "Overwrites previously set damage type",
            func = function( state )
                state.dmgInfo:SetDamageType( DMG_BULLET )

                local expectedType = DMG_BLAST
                state.dmgInfo:SetDamageType( expectedType )

                expect( state.dmgInfo:GetDamageType() ).to.equal( expectedType )
            end
        },

        {
            name = "Errors when given a non-numeric string argument",
            func = function( state )
                local testFunc = function() state.dmgInfo:SetDamageType( "invalid" ) end
                expect( testFunc ).to.errWith( [[bad argument #1 to 'SetDamageType' (number expected, got string)]] )
            end
        },
        {
            name = "Errors when given a table argument",
            func = function( state )
                local testFunc = function() state.dmgInfo:SetDamageType( {} ) end
                expect( testFunc ).to.errWith( [[bad argument #1 to 'SetDamageType' (number expected, got table)]] )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local testFunc = function() state.dmgInfo:SetDamageType() end
                expect( testFunc ).to.errWith( [[bad argument #1 to 'SetDamageType' (number expected, got no value)]] )
            end
        },

        {
            name = "Decides whether the damage force pushes a prop",
            func = function( state )
                local barrel = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
                local physObj = barrel:GetPhysicsObject()
                local mass = physObj:GetMass()

                local pushes = function( damageType )
                    physObj:SetVelocity( Vector( 0, 0, 0 ) )

                    state.dmgInfo:SetDamageType( damageType )
                    state.dmgInfo:SetDamageForce( Vector( 100, 0, 0 ) * mass )
                    barrel:TakeDamageInfo( state.dmgInfo )

                    return physObj:GetVelocity().x > 1
                end

                local withForce = {
                    DMG_BULLET, DMG_SLASH, DMG_VEHICLE, DMG_BLAST, DMG_CLUB, DMG_SHOCK, DMG_SONIC, DMG_ENERGYBEAM,
                    DMG_NEVERGIB, DMG_ALWAYSGIB, DMG_REMOVENORAGDOLL, DMG_AIRBOAT, DMG_DISSOLVE, DMG_BLAST_SURFACE,
                    DMG_DIRECT, DMG_BUCKSHOT, DMG_SNIPER, DMG_MISSILEDEFENSE
                }
                for _, damageType in ipairs( withForce ) do
                    expect( pushes( damageType ) ).to.beTrue()
                end

                expect( pushes( DMG_GENERIC ) ).to.beFalse()

                for _, damageType in ipairs( typesWithoutForce ) do
                    expect( pushes( damageType ) ).to.beFalse()
                end
            end
        },

        {
            name = "Stops the damage force when a type without force is added to one with it",
            func = function( state )
                local barrel = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
                local physObj = barrel:GetPhysicsObject()

                for _, damageType in ipairs( typesWithoutForce ) do
                    state.dmgInfo:SetDamageType( DMG_BULLET + damageType )
                    state.dmgInfo:SetDamageForce( Vector( 100, 0, 0 ) * physObj:GetMass() )
                    barrel:TakeDamageInfo( state.dmgInfo )

                    expect( physObj:GetVelocity().x ).to.equal( 0 )
                end
            end
        },

        {
            name = "Changes how much health a wooden crate loses",
            async = true,
            coroutine = true,
            func = function( state )
                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl" )
                WaitForTicks( 2 )

                local healthLost = function( damageType )
                    crate:SetHealth( 100 )

                    state.dmgInfo:SetDamage( 20 )
                    state.dmgInfo:SetDamageType( damageType )
                    crate:TakeDamageInfo( state.dmgInfo )

                    return 100 - crate:Health()
                end

                expect( healthLost( DMG_GENERIC ) ).to.equal( 20 )
                expect( healthLost( DMG_BULLET ) ).to.equal( 15 )
                expect( healthLost( DMG_BLAST ) ).to.equal( 30 )
                expect( healthLost( DMG_CLUB ) ).to.equal( 40 )

                done()
            end
        }
    }
} )
