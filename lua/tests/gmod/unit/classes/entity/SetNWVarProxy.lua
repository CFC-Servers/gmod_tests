--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:SetNWVarProxy",

    beforeEach = function( state )
        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.SetNWVarProxy ).to.beA( "function" )
            end
        },

        {
            name = "Runs the callback with the entity, key, old value and new value (since 2026.12.11)",
            when = VERSION >= 261211,
            func = function( state )
                state.oilDrum:SetNWInt( "amount", 5 )

                local received
                state.oilDrum:SetNWVarProxy( "amount", function( ... )
                    received = { ... }
                end )

                state.oilDrum:SetNWInt( "amount", 6 )
                expect( received ).to.deepEqual( { state.oilDrum, "amount", 5, 6 } )
            end
        },

        {
            name = "Runs the callback with the new value as the old value (before 2026.12.11)",
            when = VERSION < 261211,
            func = function( state )
                state.oilDrum:SetNWInt( "amount", 5 )

                local received
                state.oilDrum:SetNWVarProxy( "amount", function( ... )
                    received = { ... }
                end )

                state.oilDrum:SetNWInt( "amount", 6 )
                expect( received ).to.deepEqual( { state.oilDrum, "amount", 6, 6 } )
            end
        },

        {
            name = "Passes nil as the old value when the key was never set (since 2026.12.11)",
            when = VERSION >= 261211,
            func = function( state )
                local callCount, oldValue = 0, "unchanged"
                state.oilDrum:SetNWVarProxy( "amount", function( _, _, old )
                    callCount = callCount + 1
                    oldValue = old
                end )

                state.oilDrum:SetNWInt( "amount", 5 )
                expect( callCount ).to.equal( 1 )
                expect( oldValue ).to.beNil()
            end
        },

        {
            name = "Passes the new value as the old value when the key was never set (before 2026.12.11)",
            when = VERSION < 261211,
            func = function( state )
                local callCount, oldValue = 0, "unchanged"
                state.oilDrum:SetNWVarProxy( "amount", function( _, _, old )
                    callCount = callCount + 1
                    oldValue = old
                end )

                state.oilDrum:SetNWInt( "amount", 5 )
                expect( callCount ).to.equal( 1 )
                expect( oldValue ).to.equal( 5 )
            end
        },

        {
            name = "Runs after the value changed, unlike SetNW2VarProxy",
            func = function( state )
                local amountInside
                state.oilDrum:SetNWVarProxy( "amount", function( ent )
                    amountInside = ent:GetNWInt( "amount" )
                end )

                state.oilDrum:SetNWInt( "amount", 5 )
                expect( amountInside ).to.equal( 5 )
            end
        },

        {
            name = "Does not run when the value stays the same",
            func = function( state )
                local callCount = 0
                state.oilDrum:SetNWVarProxy( "amount", function()
                    callCount = callCount + 1
                end )

                state.oilDrum:SetNWInt( "amount", 5 )
                state.oilDrum:SetNWInt( "amount", 5 )
                expect( callCount ).to.equal( 1 )
            end
        },

        {
            name = "Does not run for other keys, but runs for its own key in any case",
            func = function( state )
                local receivedValues = {}
                state.oilDrum:SetNWVarProxy( "Amount", function( _, _, _, new )
                    table.insert( receivedValues, new )
                end )

                state.oilDrum:SetNWInt( "price", 1 )
                state.oilDrum:SetNWInt( "amount", 5 )
                state.oilDrum:SetNWInt( "AMOUNT", 6 )
                expect( receivedValues ).to.deepEqual( { 5, 6 } )
            end
        },

        {
            name = "Stops running after the callback is set to nil",
            func = function( state )
                local callCount = 0
                state.oilDrum:SetNWVarProxy( "amount", function()
                    callCount = callCount + 1
                end )

                state.oilDrum:SetNWInt( "amount", 5 )
                expect( callCount ).to.equal( 1 )

                state.oilDrum:SetNWVarProxy( "amount", nil )
                state.oilDrum:SetNWInt( "amount", 6 )
                expect( callCount ).to.equal( 1 )
            end
        },

        {
            name = "Replaces the previous callback of the key",
            func = function( state )
                local calls = {}
                state.oilDrum:SetNWVarProxy( "amount", function()
                    table.insert( calls, "first" )
                end )

                state.oilDrum:SetNWVarProxy( "amount", function()
                    table.insert( calls, "second" )
                end )

                state.oilDrum:SetNWInt( "amount", 5 )
                expect( calls ).to.deepEqual( { "second" } )
            end
        },

        {
            name = "Does not run for SetNW2Int",
            func = function( state )
                local callCount = 0
                state.oilDrum:SetNWVarProxy( "amount", function()
                    callCount = callCount + 1
                end )

                state.oilDrum:SetNW2Int( "amount", 5 )
                expect( callCount ).to.equal( 0 )
            end
        },

        {
            name = "Errors without a key",
            func = function( state )
                local subject = function()
                    state.oilDrum:SetNWVarProxy()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetNWVarProxy' (string expected, got no value)" )
            end
        }
    }
} )
