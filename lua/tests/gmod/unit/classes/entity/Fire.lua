--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:Fire",

    beforeAll = function()
        scripted_ents.Register( {
            Type = "anim",
            Base = "base_anim",

            Initialize = function( self )
                self.inputs = {}
                self.inputNames = {}
            end,

            AcceptInput = function( self, name, activator, caller, value )
                table.insert( self.inputNames, name )

                table.insert( self.inputs, {
                    activator = activator,
                    caller = caller,
                    value = value
                } )
            end
        }, "gmod_tests_fire" )
    end,

    beforeEach = function( state )
        state.receiver = state.addEntity( "gmod_tests_fire", "models/props_c17/oildrum001.mdl" )
        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.Fire ).to.beA( "function" )
            end
        },

        {
            name = "Returns nothing",
            func = function( state )
                local returnCount = select( "#", state.receiver:Fire( "Custom" ) )
                expect( returnCount ).to.equal( 0 )
            end
        },

        {
            name = "Runs the input later, even without a delay",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:Fire( "Alpha", 100 )
                expect( state.oilDrum:GetColor().a ).to.equal( 255 )

                WaitForTicks( 2 )
                expect( state.oilDrum:GetColor().a ).to.equal( 100 )

                done()
            end
        },

        {
            name = "Does not mark the entity for deletion right away with Kill",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:Fire( "Kill" )
                expect( state.oilDrum:IsMarkedForDeletion() ).to.beFalse()

                WaitForTicks( 3 )
                expect( state.oilDrum ).to.beInvalid()

                done()
            end
        },

        {
            name = "Waits for the delay",
            async = true,
            coroutine = true,
            func = function( state )
                state.receiver:Fire( "Custom", nil, 0.2 )

                WaitForTicks( 5 )
                expect( #state.receiver.inputs ).to.equal( 0 )

                WaitForTicks( 15 )
                expect( #state.receiver.inputs ).to.equal( 1 )

                done()
            end
        },

        {
            name = "Runs inputs in order of their delay, and then in the order they were fired",
            async = true,
            coroutine = true,
            func = function( state )
                state.receiver:Fire( "Third", nil, 0.1 )
                state.receiver:Fire( "First" )
                state.receiver:Fire( "Second" )

                WaitForTicks( 12 )
                expect( state.receiver.inputNames ).to.deepEqual( { "First", "Second", "Third" } )

                done()
            end
        },

        {
            name = "Passes the activator, caller and value to ENT:AcceptInput",
            async = true,
            coroutine = true,
            func = function( state )
                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl" )
                state.receiver:Fire( "Custom", 1.5, 0, state.oilDrum, crate )

                WaitForTicks( 2 )

                local input = state.receiver.inputs[1]
                expect( input.activator ).to.equal( state.oilDrum )
                expect( input.caller ).to.equal( crate )
                expect( input.value ).to.equal( 1.5 )

                done()
            end
        },

        {
            name = "Passes a NULL activator when it was removed before the input runs",
            async = true,
            coroutine = true,
            func = function( state )
                state.receiver:Fire( "Custom", nil, 0.1, state.oilDrum )
                state.oilDrum:Remove()

                WaitForTicks( 12 )
                expect( state.receiver.inputs[1].activator ).to.equal( NULL )

                done()
            end
        },

        {
            name = "Only runs the input on this entity when another has the same name",
            async = true,
            coroutine = true,
            func = function( state )
                local namesake = state.addEntity( "gmod_tests_fire", "models/props_c17/oildrum001.mdl" )
                state.receiver:SetName( "gmod_tests_fire_receiver" )
                namesake:SetName( "gmod_tests_fire_receiver" )

                state.receiver:Fire( "Custom" )

                WaitForTicks( 2 )
                expect( #state.receiver.inputs ).to.equal( 1 )
                expect( #namesake.inputs ).to.equal( 0 )

                done()
            end
        },

        {
            name = "Can add an output with AddOutput",
            async = true,
            coroutine = true,
            func = function( state )
                state.receiver:SetName( "gmod_tests_fire_receiver" )

                local relay = state.addEntity( "logic_relay" )
                relay:Fire( "AddOutput", "OnTrigger gmod_tests_fire_receiver:Custom:hello:0:-1" )
                relay:Fire( "Trigger", nil, 0.05 )

                WaitForTicks( 10 )
                expect( state.receiver.inputs[1].value ).to.equal( "hello" )

                done()
            end
        },

        {
            name = "Errors when the delay isn't a number",
            func = function( state )
                local subject = function()
                    state.oilDrum:Fire( "Alpha", "100", "soon" )
                end

                expect( subject ).to.errWith( "bad argument #3 to 'Fire' (number expected, got string)" )
            end
        },

        {
            name = "Errors without an input name",
            func = function( state )
                local subject = function()
                    state.oilDrum:Fire()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'Fire' (string expected, got no value)" )
            end
        }
    }
} )
