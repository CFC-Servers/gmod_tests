return WithDamageTools( {
    groupName = "Entity:DispatchTraceAttack",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = assert( FindMetaTable( "Entity" ) )
                expect( meta.DispatchTraceAttack ).to.beA( "function" )
            end
        },

        {
            name = "Lowers the health of a player",
            func = function( state )
                state.victim:DispatchTraceAttack( state.makeDamage( 10 ), { HitGroup = HITGROUP_CHEST } )
                expect( state.victim:Health() ).to.equal( 90 )
            end
        },

        {
            name = "Returns nothing",
            func = function( state )
                local result = state.victim:DispatchTraceAttack( state.makeDamage( 10 ), { HitGroup = HITGROUP_CHEST } )
                expect( result ).to.beNil()
            end
        },

        {
            name = "Sets the last hit group of a player",
            func = function( state )
                state.victim:DispatchTraceAttack( state.makeDamage( 10 ), { HitGroup = HITGROUP_LEFTLEG } )
                expect( state.victim:LastHitGroup() ).to.equal( HITGROUP_LEFTLEG )
            end
        },

        {
            name = "Uses HITGROUP_GENERIC when given an empty trace",
            func = function( state )
                state.victim:DispatchTraceAttack( state.makeDamage( 10 ), {} )

                expect( state.victim:LastHitGroup() ).to.equal( HITGROUP_GENERIC )
                expect( state.victim:Health() ).to.equal( 90 )
            end
        },

        {
            name = "Sets the last hit group even when the damage is blocked",
            func = function( state )
                state.victim:GodEnable()

                state.victim:DispatchTraceAttack( state.makeDamage( 10 ), { HitGroup = HITGROUP_RIGHTARM } )

                expect( state.victim:LastHitGroup() ).to.equal( HITGROUP_RIGHTARM )
                expect( state.victim:Health() ).to.equal( 100 )
            end
        },

        {
            name = "Errors when given no trace",
            func = function( state )
                local damageInfo = state.makeDamage( 10 )

                local subject = function()
                    state.victim:DispatchTraceAttack( damageInfo )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'DispatchTraceAttack' (table expected, got no value)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.victim:DispatchTraceAttack()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'DispatchTraceAttack' (CTakeDamageInfo expected, got no value)" )
            end
        },

        {
            name = "Errors when called on a NULL entity",
            func = function( state )
                local subject = function()
                    NULL:DispatchTraceAttack( state.makeDamage( 10 ), {} )
                end

                expect( subject ).to.errWith( "Tried to use a NULL entity!" )
            end
        }
    }
} )
