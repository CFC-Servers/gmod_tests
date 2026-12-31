--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:ClearAllOutputs",

    beforeAll = function()
        scripted_ents.Register( {
            Type = "anim",
            Base = "base_anim",

            Initialize = function( self )
                self.inputNames = {}
            end,

            AcceptInput = function( self, name )
                table.insert( self.inputNames, name )
            end
        }, "gmod_tests_clear_all_outputs" )
    end,

    beforeEach = function( state )
        state.receiver = state.addEntity( "gmod_tests_clear_all_outputs", "models/props_c17/oildrum001.mdl" )
        state.receiver:SetName( "gmod_tests_output_receiver" )

        state.relay = state.addEntity( "logic_relay" )
        state.relay:SetKeyValue( "OnTrigger", "gmod_tests_output_receiver,Triggered,,0,-1" )
        state.relay:SetKeyValue( "OnUser1", "gmod_tests_output_receiver,User1,,0,-1" )
        state.relay:SetKeyValue( "OnUser2", "gmod_tests_output_receiver,User2,,0,-1" )

        state.runOutputs = function()
            state.relay:Input( "Trigger" )
            state.relay:Input( "FireUser1" )
            state.relay:Input( "FireUser2" )
        end
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.ClearAllOutputs ).to.beA( "function" )
            end
        },

        {
            name = "Clears every output without a name and returns nothing",
            async = true,
            coroutine = true,
            func = function( state )
                local returnCount = select( "#", state.relay:ClearAllOutputs() )
                expect( returnCount ).to.equal( 0 )

                state.runOutputs()

                WaitForTicks( 3 )
                expect( state.receiver.inputNames ).to.deepEqual( {} )

                done()
            end
        },

        {
            name = "Only clears the output with the given name",
            async = true,
            coroutine = true,
            func = function( state )
                state.relay:ClearAllOutputs( "OnUser1" )
                state.runOutputs()

                WaitForTicks( 3 )
                expect( state.receiver.inputNames ).to.deepEqual( { "Triggered", "User2" } )

                done()
            end
        },

        {
            name = "Clears several outputs with a wildcard",
            async = true,
            coroutine = true,
            func = function( state )
                state.relay:ClearAllOutputs( "OnUser*" )
                state.runOutputs()

                WaitForTicks( 3 )
                expect( state.receiver.inputNames ).to.deepEqual( { "Triggered" } )

                done()
            end
        },

        {
            name = "Clears nothing when the case of the name is wrong",
            async = true,
            coroutine = true,
            func = function( state )
                state.relay:ClearAllOutputs( "onuser1" )
                state.relay:ClearAllOutputs( "onuser*" )
                state.runOutputs()

                WaitForTicks( 3 )
                expect( state.receiver.inputNames ).to.deepEqual( { "Triggered", "User1", "User2" } )

                done()
            end
        },

        {
            name = "Lets outputs be added again",
            async = true,
            coroutine = true,
            func = function( state )
                state.relay:ClearAllOutputs()
                state.relay:SetKeyValue( "OnTrigger", "gmod_tests_output_receiver,AddedLater,,0,-1" )
                state.runOutputs()

                WaitForTicks( 3 )
                expect( state.receiver.inputNames ).to.deepEqual( { "AddedLater" } )

                done()
            end
        },

        {
            name = "Does not clear outputs that a scripted entity saved with StoreOutput",
            async = true,
            coroutine = true,
            func = function( state )
                local sender = state.addEntity( "gmod_tests_clear_all_outputs", "models/props_c17/oildrum001.mdl" )
                sender:StoreOutput( "OnCustom", "gmod_tests_output_receiver,Custom,,0,-1" )

                sender:ClearAllOutputs()
                sender:TriggerOutput( "OnCustom", sender )

                WaitForTicks( 3 )
                expect( state.receiver.inputNames ).to.deepEqual( { "Custom" } )

                done()
            end
        },

        {
            name = "Errors when the name is a table",
            func = function( state )
                local subject = function()
                    state.relay:ClearAllOutputs( { "OnUser1" } )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'ClearAllOutputs' (string expected, got table)" )
            end
        }
    }
} )
