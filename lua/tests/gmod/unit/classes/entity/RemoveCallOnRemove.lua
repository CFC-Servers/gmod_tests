--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:RemoveCallOnRemove",

    beforeEach = function( state )
        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
        state.calls = {}

        state.oilDrum:CallOnRemove( "gmod_tests_first", function()
            table.insert( state.calls, "first" )
        end )

        state.oilDrum:CallOnRemove( "gmod_tests_second", function()
            table.insert( state.calls, "second" )
        end )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.RemoveCallOnRemove ).to.beA( "function" )
            end
        },

        {
            name = "Only stops the function with the given identifier, and returns nothing",
            async = true,
            coroutine = true,
            func = function( state )
                local returnCount = select( "#", state.oilDrum:RemoveCallOnRemove( "gmod_tests_first" ) )
                expect( returnCount ).to.equal( 0 )

                state.oilDrum:Remove()

                WaitForTicks( 2 )
                expect( state.calls ).to.deepEqual( { "second" } )

                done()
            end
        },

        {
            name = "Still works after Remove was called in the same tick",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:Remove()
                state.oilDrum:RemoveCallOnRemove( "gmod_tests_first" )

                WaitForTicks( 2 )
                expect( state.calls ).to.deepEqual( { "second" } )

                done()
            end
        },

        {
            name = "Lets the identifier be used again",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:RemoveCallOnRemove( "gmod_tests_first" )
                state.oilDrum:RemoveCallOnRemove( "gmod_tests_second" )

                state.oilDrum:CallOnRemove( "gmod_tests_first", function()
                    table.insert( state.calls, "added again" )
                end )

                state.oilDrum:Remove()

                WaitForTicks( 2 )
                expect( state.calls ).to.deepEqual( { "added again" } )

                done()
            end
        },

        {
            name = "Does nothing for an entity that never used CallOnRemove",
            func = function( state )
                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl" )

                local subject = function()
                    crate:RemoveCallOnRemove( "gmod_tests_first" )
                end

                expect( subject ).to.succeed()
            end
        }
    }
} )
