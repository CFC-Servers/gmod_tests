--- @type GLuaTest_TestGroup
return WithBotTestTools( WithEntityTools( {
    groupName = "Entity:Use",

    beforeAll = function()
        scripted_ents.Register( {
            Type = "anim",
            Base = "base_anim",

            Initialize = function( self )
                self.uses = {}
            end,

            Use = function( self, activator, caller, useType, value )
                table.insert( self.uses, {
                    activator = activator,
                    caller = caller,
                    useType = useType,
                    value = value
                } )
            end
        }, "gmod_tests_use" )
    end,

    beforeEach = function( state )
        state.button = state.addEntity( "gmod_tests_use", "models/props_c17/oildrum001.mdl" )
        state.crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.Use ).to.beA( "function" )
            end
        },

        {
            name = "Runs ENT:Use right away with its arguments, and returns nothing",
            func = function( state )
                local bot = state.addBot()

                local returnCount = select( "#", state.button:Use( bot, state.crate, USE_TOGGLE, 1.5 ) )
                expect( returnCount ).to.equal( 0 )

                local use = state.button.uses[1]
                expect( use.activator ).to.equal( bot )
                expect( use.caller ).to.equal( state.crate )
                expect( use.useType ).to.equal( USE_TOGGLE )
                expect( use.value ).to.equal( 1.5 )
            end
        },

        {
            name = "Uses the activator as the caller without one, with USE_ON and a value of 0",
            func = function( state )
                local bot = state.addBot()
                state.button:Use( bot )

                local use = state.button.uses[1]
                expect( use.caller ).to.equal( bot )
                expect( use.useType ).to.equal( USE_ON )
                expect( use.value ).to.equal( 0 )
            end
        },

        {
            name = "Uses the activator as the caller when it's given NULL",
            func = function( state )
                state.button:Use( state.crate, NULL )
                expect( state.button.uses[1].caller ).to.equal( state.crate )
            end
        },

        {
            name = "Accepts an activator that isn't a player",
            func = function( state )
                state.button:Use( state.crate )
                expect( state.button.uses[1].activator ).to.equal( state.crate )
            end
        },

        {
            name = "Runs ENT:Use every time, whatever the use type is",
            func = function( state )
                local useTypes = { CONTINUOUS_USE, ONOFF_USE, DIRECTIONAL_USE, SIMPLE_USE }

                for _, useType in ipairs( useTypes ) do
                    state.button.uses = {}
                    state.button:SetUseType( useType )
                    state.button:Use( state.crate )
                    state.button:Use( state.crate )

                    expect( #state.button.uses ).to.equal( 2 )
                end
            end
        },

        {
            name = "Can't be stopped with GM:PlayerUse",
            func = function( state )
                local hookCount = 0
                hook.Add( "PlayerUse", "gmod_tests", function()
                    hookCount = hookCount + 1
                    return false
                end )

                state.button:Use( state.addBot() )
                expect( hookCount ).to.equal( 0 )
                expect( #state.button.uses ).to.equal( 1 )
            end
        },

        {
            name = "Puts a player into a seat",
            func = function( state )
                state.bot = state.addBot()
                state.bot:Spawn()

                local seat = state.addEntity( "prop_vehicle_prisoner_pod", "models/nova/airboat_seat.mdl", {
                    origin = "500 0 1000",
                    vehiclescript = "scripts/vehicles/prisoner_pod.txt"
                } )

                seat:Use( state.bot )
                expect( state.bot:InVehicle() ).to.beTrue()
                expect( seat:GetDriver() ).to.equal( state.bot )
            end,

            cleanup = function( state )
                if not IsValid( state.bot ) then return end

                if state.bot:InVehicle() then state.bot:ExitVehicle() end
                state.bot:Spawn()
            end
        },

        {
            name = "Errors without an activator",
            func = function( state )
                local subject = function()
                    state.button:Use()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'Use' (Entity expected, got no value)" )
            end
        }
    }
} ) )
