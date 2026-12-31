--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:SetNW2VarProxy",

    beforeEach = function( state )
        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.SetNW2VarProxy ).to.beA( "function" )
            end
        },

        {
            name = "Runs the callback with the entity, key, old value and new value",
            func = function( state )
                state.oilDrum:SetNW2Int( "amount", 5 )

                local received
                state.oilDrum:SetNW2VarProxy( "amount", function( ... )
                    received = { ... }
                end )

                state.oilDrum:SetNW2Int( "amount", 6 )
                expect( received ).to.deepEqual( { state.oilDrum, "amount", 5, 6 } )
            end
        },

        {
            name = "Runs before the value changes, unlike SetNWVarProxy",
            func = function( state )
                state.oilDrum:SetNW2Int( "amount", 5 )

                local amountInside
                state.oilDrum:SetNW2VarProxy( "amount", function( ent )
                    amountInside = ent:GetNW2Int( "amount" )
                end )

                state.oilDrum:SetNW2Int( "amount", 6 )
                expect( amountInside ).to.equal( 5 )
                expect( state.oilDrum:GetNW2Int( "amount" ) ).to.equal( 6 )
            end
        },

        {
            name = "Overwrites a value that the callback sets for the same key",
            func = function( state )
                local callCount = 0
                state.oilDrum:SetNW2VarProxy( "amount", function( ent )
                    callCount = callCount + 1
                    if callCount == 1 then ent:SetNW2Int( "amount", 100 ) end
                end )

                state.oilDrum:SetNW2Int( "amount", 6 )
                expect( callCount ).to.equal( 2 )
                expect( state.oilDrum:GetNW2Int( "amount" ) ).to.equal( 6 )
            end
        },

        {
            name = "Does not run when the value stays the same",
            func = function( state )
                local callCount = 0
                state.oilDrum:SetNW2VarProxy( "amount", function()
                    callCount = callCount + 1
                end )

                state.oilDrum:SetNW2Int( "amount", 5 )
                state.oilDrum:SetNW2Int( "amount", 5 )
                expect( callCount ).to.equal( 1 )
            end
        },

        {
            name = "Replaces the previous callback of the key",
            func = function( state )
                local calls = {}
                state.oilDrum:SetNW2VarProxy( "amount", function()
                    table.insert( calls, "first" )
                end )

                state.oilDrum:SetNW2VarProxy( "amount", function()
                    table.insert( calls, "second" )
                end )

                state.oilDrum:SetNW2Int( "amount", 5 )
                expect( calls ).to.deepEqual( { "second" } )
            end
        },

        {
            name = "Stops running after the callback is set to nil",
            func = function( state )
                local callCount = 0
                state.oilDrum:SetNW2VarProxy( "amount", function()
                    callCount = callCount + 1
                end )

                state.oilDrum:SetNW2Int( "amount", 5 )
                expect( callCount ).to.equal( 1 )

                state.oilDrum:SetNW2VarProxy( "amount", nil )
                state.oilDrum:SetNW2Int( "amount", 6 )
                expect( callCount ).to.equal( 1 )
            end
        },

        {
            name = "Does not run for other keys, or for its own key in another case",
            func = function( state )
                local receivedValues = {}
                state.oilDrum:SetNW2VarProxy( "Amount", function( _, _, _, new )
                    table.insert( receivedValues, new )
                end )

                state.oilDrum:SetNW2Int( "price", 1 )
                state.oilDrum:SetNW2Int( "amount", 5 )
                state.oilDrum:SetNW2Int( "Amount", 6 )
                expect( receivedValues ).to.deepEqual( { 6 } )
            end
        },

        {
            name = "Misses a change to its own value when the key is written in another case",
            func = function( state )
                local callCount = 0
                state.oilDrum:SetNW2VarProxy( "Amount", function()
                    callCount = callCount + 1
                end )

                state.oilDrum:SetNW2Int( "amount", 5 )
                expect( state.oilDrum:GetNW2Int( "Amount" ) ).to.equal( 5 )
                expect( callCount ).to.equal( 0 )
            end
        },

        {
            name = "Does not run for SetNWInt",
            func = function( state )
                local callCount = 0
                state.oilDrum:SetNW2VarProxy( "amount", function()
                    callCount = callCount + 1
                end )

                state.oilDrum:SetNWInt( "amount", 5 )
                expect( callCount ).to.equal( 0 )
            end
        },

        {
            name = "Errors without a key",
            func = function( state )
                local subject = function()
                    state.oilDrum:SetNW2VarProxy()
                end

                expect( subject ).to.err()
            end
        }
    }
} )
