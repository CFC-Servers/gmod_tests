--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:CallOnRemove",

    beforeAll = function()
        scripted_ents.Register( {
            Type = "anim",
            Base = "base_anim",

            OnRemove = function( self )
                table.insert( self.calls, "OnRemove" )
            end
        }, "gmod_tests_call_on_remove" )
    end,

    beforeEach = function( state )
        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.CallOnRemove ).to.beA( "function" )
            end
        },

        {
            name = "Runs the function with the entity and the extra arguments once it's removed",
            async = true,
            coroutine = true,
            func = function( state )
                local receivedEnt, receivedText, receivedNumber
                state.oilDrum:CallOnRemove( "gmod_tests", function( ent, text, number )
                    receivedEnt = ent:GetClass()
                    receivedText = text
                    receivedNumber = number
                end, "hello", 5 )

                state.oilDrum:Remove()
                expect( receivedEnt ).to.beNil()

                WaitForTicks( 2 )
                expect( receivedEnt ).to.equal( "prop_physics" )
                expect( receivedText ).to.equal( "hello" )
                expect( receivedNumber ).to.equal( 5 )

                done()
            end
        },

        {
            name = "Passes an entity that is still valid but marked for deletion",
            async = true,
            coroutine = true,
            func = function( state )
                local wasValid, wasMarked
                state.oilDrum:CallOnRemove( "gmod_tests", function( ent )
                    wasValid = IsValid( ent )
                    wasMarked = ent:IsMarkedForDeletion()
                end )

                state.oilDrum:Remove()

                WaitForTicks( 2 )
                expect( wasValid ).to.beTrue()
                expect( wasMarked ).to.beTrue()

                done()
            end
        },

        {
            name = "Also runs when an input kills the entity",
            async = true,
            coroutine = true,
            func = function( state )
                local callCount = 0
                state.oilDrum:CallOnRemove( "gmod_tests", function()
                    callCount = callCount + 1
                end )

                state.oilDrum:Fire( "Kill" )

                WaitForTicks( 3 )
                expect( callCount ).to.equal( 1 )

                done()
            end
        },

        {
            name = "Replaces the previous function with the same identifier",
            async = true,
            coroutine = true,
            func = function( state )
                local calls = {}
                state.oilDrum:CallOnRemove( "gmod_tests", function()
                    table.insert( calls, "first" )
                end )

                state.oilDrum:CallOnRemove( "gmod_tests", function()
                    table.insert( calls, "second" )
                end )

                state.oilDrum:Remove()

                WaitForTicks( 2 )
                expect( calls ).to.deepEqual( { "second" } )

                done()
            end
        },

        {
            name = "Runs after ENT:OnRemove",
            async = true,
            coroutine = true,
            func = function( state )
                local calls = {}
                local scripted = state.addEntity( "gmod_tests_call_on_remove", "models/props_c17/oildrum001.mdl" )
                scripted.calls = calls
                scripted:CallOnRemove( "gmod_tests", function()
                    table.insert( calls, "CallOnRemove" )
                end )

                scripted:Remove()

                WaitForTicks( 2 )
                expect( calls ).to.deepEqual( { "OnRemove", "CallOnRemove" } )

                done()
            end
        },

        {
            name = "Keeps running the other functions and EntityRemoved hooks when each function throws an error",
            async = true,
            coroutine = true,
            func = function( state )
                local errorCount = 0
                hook.Add( "OnLuaError", "gmod_tests", function( message )
                    if string.find( message, "gmod_tests removal error", 1, true ) then
                        errorCount = errorCount + 1
                    end
                end )

                local hookRan = false
                hook.Add( "EntityRemoved", "gmod_tests", function( ent )
                    if ent == state.oilDrum then hookRan = true end
                end )

                state.oilDrum:CallOnRemove( "gmod_tests_first", function()
                    error( "gmod_tests removal error" )
                end )

                state.oilDrum:CallOnRemove( "gmod_tests_second", function()
                    error( "gmod_tests removal error" )
                end )

                state.oilDrum:Remove()

                WaitForTicks( 2 )
                expect( errorCount ).to.equal( 2 )
                expect( hookRan ).to.beTrue()

                done()
            end
        },

        {
            name = "Errors when the identifier is nil",
            func = function( state )
                local subject = function()
                    state.oilDrum:CallOnRemove( nil, function() end )
                end

                expect( subject ).to.err()
            end
        }
    }
} )
