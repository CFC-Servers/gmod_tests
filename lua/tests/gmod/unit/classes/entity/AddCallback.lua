--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:AddCallback",

    beforeEach = function( state )
        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
        state.oilDrum:GetPhysicsObject():EnableMotion( false )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.AddCallback ).to.beA( "function" )
            end
        },

        {
            name = "Returns an ID that counts up from 1 for each hook",
            func = function( state )
                local first = state.oilDrum:AddCallback( "OnAngleChange", function() end )
                local second = state.oilDrum:AddCallback( "OnAngleChange", function() end )
                local otherHook = state.oilDrum:AddCallback( "PhysicsCollide", function() end )

                expect( first ).to.equal( 1 )
                expect( second ).to.equal( 2 )
                expect( otherHook ).to.equal( 1 )
            end
        },

        {
            name = "Does not reuse the ID of a removed callback",
            func = function( state )
                local removed = state.oilDrum:AddCallback( "OnAngleChange", function() end )
                state.oilDrum:RemoveCallback( "OnAngleChange", removed )

                local added = state.oilDrum:AddCallback( "OnAngleChange", function() end )
                expect( added ).to.equal( 2 )
            end
        },

        {
            name = "Runs the callback right away with the entity and the new angles",
            func = function( state )
                local receivedEnt, receivedAngles
                state.oilDrum:AddCallback( "OnAngleChange", function( ent, newAngles )
                    receivedEnt = ent
                    receivedAngles = newAngles
                end )

                state.oilDrum:SetAngles( Angle( 0, 90, 0 ) )

                expect( receivedEnt ).to.equal( state.oilDrum )
                expect( receivedAngles ).to.equal( Angle( 0, 90, 0 ) )
            end
        },

        {
            name = "Does not run OnAngleChange when the angles stay the same",
            func = function( state )
                local callCount = 0
                state.oilDrum:AddCallback( "OnAngleChange", function()
                    callCount = callCount + 1
                end )

                state.oilDrum:SetAngles( Angle( 0, 90, 0 ) )
                state.oilDrum:SetAngles( Angle( 0, 90, 0 ) )
                expect( callCount ).to.equal( 1 )
            end
        },

        {
            name = "Runs PhysicsCollide on an entity that isn't scripted",
            async = true,
            coroutine = true,
            func = function( state )
                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl", { origin = "0 0 1070" } )

                local hitEnt
                crate:AddCallback( "PhysicsCollide", function( _, data )
                    hitEnt = data.HitEntity
                end )

                crate:GetPhysicsObject():Wake()

                WaitForTicks( 40 )
                expect( hitEnt ).to.equal( state.oilDrum )

                done()
            end
        },

        {
            name = "Runs the same function twice when it's added twice",
            func = function( state )
                local callCount = 0
                local callback = function()
                    callCount = callCount + 1
                end

                state.oilDrum:AddCallback( "OnAngleChange", callback )
                state.oilDrum:AddCallback( "OnAngleChange", callback )
                state.oilDrum:SetAngles( Angle( 0, 90, 0 ) )

                expect( callCount ).to.equal( 2 )
            end
        },

        {
            name = "Keeps running the other callbacks when one throws an error",
            func = function( state )
                local printedError
                hook.Add( "OnLuaError", "gmod_tests", function( message )
                    printedError = message
                end )

                local callCount = 0
                state.oilDrum:AddCallback( "OnAngleChange", function()
                    error( "gmod_tests callback error" )
                end )

                state.oilDrum:AddCallback( "OnAngleChange", function()
                    callCount = callCount + 1
                end )

                state.oilDrum:SetAngles( Angle( 0, 90, 0 ) )

                expect( callCount ).to.equal( 1 )
                expect( string.find( printedError, "gmod_tests callback error", 1, true ) ).to.exist()
            end
        },

        {
            name = "Returns nothing for a hook that doesn't exist or has the wrong case",
            func = function( state )
                local unknownCount = select( "#", state.oilDrum:AddCallback( "NotAHook", function() end ) )
                expect( unknownCount ).to.equal( 0 )

                local wrongCaseCount = select( "#", state.oilDrum:AddCallback( "onanglechange", function() end ) )
                expect( wrongCaseCount ).to.equal( 0 )
            end
        },

        {
            name = "Errors when the callback isn't a function",
            func = function( state )
                local subject = function()
                    state.oilDrum:AddCallback( "OnAngleChange", "not a function" )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'AddCallback' (function expected, got string)" )
            end
        },

        {
            name = "Errors when the callback isn't a function, even for a hook that doesn't exist",
            func = function( state )
                local subject = function()
                    state.oilDrum:AddCallback( "NotAHook", "not a function" )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'AddCallback' (function expected, got string)" )
            end
        }
    }
} )
