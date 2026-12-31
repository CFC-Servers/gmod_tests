--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:RemoveCallback",

    beforeEach = function( state )
        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
        state.calls = {}

        state.addNamedCallback = function( name )
            return state.oilDrum:AddCallback( "OnAngleChange", function()
                table.insert( state.calls, name )
            end )
        end
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.RemoveCallback ).to.beA( "function" )
            end
        },

        {
            name = "Stops the callback from running and returns nothing",
            func = function( state )
                local id = state.addNamedCallback( "first" )

                local returnCount = select( "#", state.oilDrum:RemoveCallback( "OnAngleChange", id ) )
                expect( returnCount ).to.equal( 0 )

                state.oilDrum:SetAngles( Angle( 0, 90, 0 ) )
                expect( state.calls ).to.deepEqual( {} )
            end
        },

        {
            name = "Keeps the IDs of the other callbacks",
            func = function( state )
                local first = state.addNamedCallback( "first" )
                local second = state.addNamedCallback( "second" )
                local third = state.addNamedCallback( "third" )

                state.oilDrum:RemoveCallback( "OnAngleChange", second )
                state.oilDrum:SetAngles( Angle( 0, 90, 0 ) )
                expect( state.calls ).to.deepEqual( { "first", "third" } )

                local callbacks = state.oilDrum:GetCallbacks( "OnAngleChange" )
                expect( callbacks[first] ).to.beA( "function" )
                expect( callbacks[second] ).to.beNil()
                expect( callbacks[third] ).to.beA( "function" )
            end
        },

        {
            name = "Lets a callback remove itself while it runs",
            func = function( state )
                local callCount = 0
                local id
                id = state.oilDrum:AddCallback( "OnAngleChange", function( ent )
                    callCount = callCount + 1
                    ent:RemoveCallback( "OnAngleChange", id )
                end )

                state.addNamedCallback( "later" )
                state.oilDrum:SetAngles( Angle( 0, 90, 0 ) )
                state.oilDrum:SetAngles( Angle( 0, 45, 0 ) )

                expect( callCount ).to.equal( 1 )
                expect( state.calls ).to.deepEqual( { "later", "later" } )
            end
        },

        {
            name = "Does nothing for an ID or a hook that doesn't exist",
            func = function( state )
                local id = state.addNamedCallback( "first" )
                state.oilDrum:RemoveCallback( "OnAngleChange", id + 1 )
                state.oilDrum:RemoveCallback( "NotAHook", id )

                state.oilDrum:SetAngles( Angle( 0, 90, 0 ) )
                expect( state.calls ).to.deepEqual( { "first" } )
            end
        },

        {
            name = "Errors when given the function instead of its ID",
            func = function( state )
                local callback = function() end
                state.oilDrum:AddCallback( "OnAngleChange", callback )

                local subject = function()
                    state.oilDrum:RemoveCallback( "OnAngleChange", callback )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'RemoveCallback' (number expected, got function)" )
            end
        }
    }
} )
