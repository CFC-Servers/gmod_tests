return WithDamageTools( {
    groupName = "Entity:PassesDamageFilter",

    beforeEach = function( state )
        state.filter = state.addEntity( "filter_damage_type", nil, {
            damagetype = tostring( DMG_BULLET ),
            targetname = "gmod_tests_damage_filter"
        } )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = assert( FindMetaTable( "Entity" ) )
                expect( meta.PassesDamageFilter ).to.beA( "function" )
            end
        },

        {
            name = "Returns whether the damage passes the filter",
            func = function( state )
                local bullet = state.filter:PassesDamageFilter( state.makeDamage( 10, DMG_BULLET ) )
                expect( bullet ).to.beTrue()

                local club = state.filter:PassesDamageFilter( state.makeDamage( 10, DMG_CLUB ) )
                expect( club ).to.beFalse()
            end
        },

        {
            name = "Returns false from filter_damage_type when the damage has any extra types",
            func = function( state )
                local mixed = state.filter:PassesDamageFilter( state.makeDamage( 10, DMG_BULLET + DMG_CLUB ) )
                expect( mixed ).to.beFalse()
            end
        },

        {
            name = "Returns the result of a scripted filter",
            func = function( state )
                scripted_ents.Register( {
                    Type = "filter",
                    Base = "base_filter",
                    PassesDamageFilter = function( _, damageInfo )
                        return damageInfo:GetDamage() > 5
                    end
                }, "gmod_tests_damage_filter" )

                local filter = state.addEntity( "gmod_tests_damage_filter" )

                local large = filter:PassesDamageFilter( state.makeDamage( 10 ) )
                expect( large ).to.beTrue()

                local small = filter:PassesDamageFilter( state.makeDamage( 1 ) )
                expect( small ).to.beFalse()
            end
        },

        {
            name = "Returns nothing for entities that aren't filters",
            func = function( state )
                local result = state.victim:PassesDamageFilter( state.makeDamage( 10 ) )
                expect( result ).to.beNil()
            end
        },

        {
            name = "Decides which damage an entity takes after the SetDamageFilter input",
            cleanup = function( state )
                state.victim:Input( "SetDamageFilter", nil, nil, "" )
            end,
            func = function( state )
                state.victim:Input( "SetDamageFilter", nil, nil, "gmod_tests_damage_filter" )

                state.victim:TakeDamageInfo( state.makeDamage( 10, DMG_CLUB ) )
                local afterClub = state.victim:Health()

                state.victim:TakeDamageInfo( state.makeDamage( 10, DMG_BULLET ) )
                local afterBullet = state.victim:Health()

                expect( afterClub ).to.equal( 100 )
                expect( afterBullet ).to.equal( 90 )
            end
        }
    }
} )
