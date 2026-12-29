return WithDamageTools( {
    groupName = "GM:HandlePlayerArmorReduction",

    cases = {
        {
            name = "Makes armor absorb 80% of the damage by default",
            func = function( state )
                state.victim:SetArmor( 100 )

                state.victim:TakeDamageInfo( state.makeDamage( 50 ) )

                expect( state.victim:Health() ).to.equal( 90 )
                expect( state.victim:Armor() ).to.equal( 60 )
            end
        },

        {
            name = "Lets through the damage that is left when the armor runs out",
            func = function( state )
                state.victim:SetArmor( 10 )

                state.victim:TakeDamageInfo( state.makeDamage( 50 ) )

                expect( state.victim:Health() ).to.equal( 60 )
                expect( state.victim:Armor() ).to.equal( 0 )
            end
        },

        {
            name = "Ignores armor for fall, drown, poison and radiation damage by default",
            func = function( state )
                state.victim:SetArmor( 100 )

                state.victim:TakeDamageInfo( state.makeDamage( 10, DMG_FALL ) )
                state.victim:TakeDamageInfo( state.makeDamage( 10, DMG_DROWN ) )
                state.victim:TakeDamageInfo( state.makeDamage( 10, DMG_POISON ) )
                state.victim:TakeDamageInfo( state.makeDamage( 10, DMG_RADIATION ) )

                expect( state.victim:Health() ).to.equal( 60 )
                expect( state.victim:Armor() ).to.equal( 100 )
            end
        },

        {
            name = "Ignores armor when only one of the damage types does",
            func = function( state )
                state.victim:SetArmor( 100 )

                state.victim:TakeDamageInfo( state.makeDamage( 10, DMG_FALL + DMG_BULLET ) )

                expect( state.victim:Health() ).to.equal( 90 )
                expect( state.victim:Armor() ).to.equal( 100 )
            end
        },

        {
            name = "Does not ignore armor for DMG_DIRECT or DMG_PARALYZE by default",
            func = function( state )
                state.victim:SetArmor( 100 )

                state.victim:TakeDamageInfo( state.makeDamage( 50, DMG_DIRECT ) )
                expect( state.victim:Health() ).to.equal( 90 )
                expect( state.victim:Armor() ).to.equal( 60 )

                state.victim:TakeDamageInfo( state.makeDamage( 50, DMG_PARALYZE ) )
                expect( state.victim:Health() ).to.equal( 80 )
                expect( state.victim:Armor() ).to.equal( 20 )
            end
        },

        {
            name = "Takes a whole point of armor for small hits by default",
            func = function( state )
                local bot = state.addUnusedBot()
                bot:SetArmor( 50 )

                bot:TakeDamage( 0.5 )

                expect( bot:Health() ).to.equal( 100 )
                expect( bot:Armor() ).to.equal( 49 )
            end
        },

        {
            name = "Runs for players without armor",
            func = function( state )
                local calls = state.recordHooks( { "HandlePlayerArmorReduction" } )

                state.victim:TakeDamageInfo( state.makeDamage( 10 ) )
                expect( calls ).to.deepEqual( { "HandlePlayerArmorReduction" } )
            end
        },

        {
            name = "Makes armor useless when a hook returns a value",
            func = function( state )
                state.victim:SetArmor( 100 )

                hook.Add( "HandlePlayerArmorReduction", "GmodTests", function()
                    return true
                end )

                state.victim:TakeDamageInfo( state.makeDamage( 50 ) )

                expect( state.victim:Health() ).to.equal( 50 )
                expect( state.victim:Armor() ).to.equal( 100 )
            end
        },

        {
            name = "Can change how much health is lost",
            func = function( state )
                hook.Add( "HandlePlayerArmorReduction", "GmodTests", function( _, damageInfo )
                    damageInfo:SetDamage( 30 )
                end )

                state.victim:TakeDamageInfo( state.makeDamage( 10 ) )
                expect( state.victim:Health() ).to.equal( 70 )
            end
        }
    }
} )
