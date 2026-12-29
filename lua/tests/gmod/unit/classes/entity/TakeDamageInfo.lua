return WithDamageTools( {
    groupName = "Entity:TakeDamageInfo",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = assert( FindMetaTable( "Entity" ) )
                expect( meta.TakeDamageInfo ).to.beA( "function" )
            end
        },

        {
            name = "Lowers the health of a player",
            func = function( state )
                state.victim:TakeDamageInfo( state.makeDamage( 10 ) )
                expect( state.victim:Health() ).to.equal( 90 )
            end
        },

        {
            name = "Returns nothing",
            func = function( state )
                local result = state.victim:TakeDamageInfo( state.makeDamage( 10 ) )
                expect( result ).to.beNil()
            end
        },

        {
            name = "Can deal the same damage info more than once",
            func = function( state )
                local damageInfo = state.makeDamage( 10 )

                state.victim:TakeDamageInfo( damageInfo )
                state.victim:TakeDamageInfo( damageInfo )

                expect( state.victim:Health() ).to.equal( 80 )
            end
        },

        {
            name = "Does not lower the damage in the given damage info when armor absorbs some",
            func = function( state )
                state.victim:SetArmor( 100 )

                local damageInfo = state.makeDamage( 50 )
                state.victim:TakeDamageInfo( damageInfo )

                expect( state.victim:Health() ).to.equal( 90 )
                expect( damageInfo:GetDamage() ).to.equal( 50 )
            end
        },

        {
            name = "Hurts players without an attacker or inflictor",
            func = function( state )
                local damageInfo = DamageInfo()
                damageInfo:SetDamage( 10 )

                state.victim:TakeDamageInfo( damageInfo )
                expect( state.victim:Health() ).to.equal( 90 )
            end
        },

        {
            name = "Only hurts the driver of a jeep with DMG_VEHICLE",
            async = true,
            coroutine = true,
            cleanup = function( state )
                state.victim:ExitVehicle()
            end,
            func = function( state )
                local jeep = state.addEntity( "prop_vehicle_jeep_old", "models/buggy.mdl", {
                    vehiclescript = "scripts/vehicles/jeep_test.txt"
                } )
                WaitForTicks( 2 )

                state.victim:EnterVehicle( jeep )
                WaitForTicks( 2 )
                expect( state.victim:GetVehicle() ).to.equal( jeep )

                for _, damageType in ipairs( { DMG_GENERIC, DMG_CRUSH, DMG_BULLET, DMG_BLAST, DMG_ENERGYBEAM, DMG_DIRECT } ) do
                    state.victim:TakeDamageInfo( state.makeDamage( 10, damageType ) )
                end
                expect( state.victim:Health() ).to.equal( 100 )

                state.victim:TakeDamageInfo( state.makeDamage( 10, DMG_VEHICLE ) )
                expect( state.victim:Health() ).to.equal( 90 )

                done()
            end
        },

        {
            name = "Hurts the driver of a jeep when dealt to the jeep",
            async = true,
            coroutine = true,
            cleanup = function( state )
                state.victim:ExitVehicle()
            end,
            func = function( state )
                local jeep = state.addEntity( "prop_vehicle_jeep_old", "models/buggy.mdl", {
                    vehiclescript = "scripts/vehicles/jeep_test.txt"
                } )
                WaitForTicks( 2 )

                state.victim:EnterVehicle( jeep )
                WaitForTicks( 2 )

                jeep:TakeDamageInfo( state.makeDamage( 10, DMG_BULLET ) )
                expect( state.victim:Health() ).to.equal( 90 )

                done()
            end
        },

        {
            name = "Hurts a player in a seat, except with DMG_BLAST and DMG_RADIATION",
            async = true,
            coroutine = true,
            cleanup = function( state )
                state.victim:ExitVehicle()
            end,
            func = function( state )
                local seat = state.addEntity( "prop_vehicle_prisoner_pod", "models/nova/airboat_seat.mdl", {
                    vehiclescript = "scripts/vehicles/prisoner_pod.txt"
                } )
                WaitForTicks( 2 )

                state.victim:EnterVehicle( seat )
                WaitForTicks( 2 )
                expect( state.victim:GetVehicle() ).to.equal( seat )

                state.victim:TakeDamageInfo( state.makeDamage( 10, DMG_BLAST ) )
                state.victim:TakeDamageInfo( state.makeDamage( 10, DMG_RADIATION ) )
                expect( state.victim:Health() ).to.equal( 100 )

                state.victim:TakeDamageInfo( state.makeDamage( 10, DMG_BULLET ) )
                expect( state.victim:Health() ).to.equal( 90 )

                done()
            end
        },

        {
            name = "Errors when given a number",
            func = function( state )
                local subject = function()
                    state.victim:TakeDamageInfo( 10 )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'TakeDamageInfo' (CTakeDamageInfo expected, got number)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.victim:TakeDamageInfo()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'TakeDamageInfo' (CTakeDamageInfo expected, got no value)" )
            end
        },

        {
            name = "Errors when called on a NULL entity",
            func = function( state )
                local subject = function()
                    NULL:TakeDamageInfo( state.makeDamage( 10 ) )
                end

                expect( subject ).to.errWith( "Tried to use a NULL entity!" )
            end
        }
    }
} )
