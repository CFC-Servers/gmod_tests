local setupDataTables

--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:NetworkVarNotify",

    beforeAll = function()
        scripted_ents.Register( {
            Type = "anim",
            Base = "base_anim",

            SetupDataTables = function( self )
                if setupDataTables then setupDataTables( self ) end
            end
        }, "gmod_tests_network_var_notify" )
    end,

    beforeEach = function( state )
        state.addWithVars = function( setup )
            setupDataTables = setup
            local ent = state.addEntity( "gmod_tests_network_var_notify", "models/props_c17/oildrum001.mdl" )
            setupDataTables = nil

            return ent
        end

        state.addWithAmount = function( callback )
            return state.addWithVars( function( self )
                self:NetworkVar( "Int", 0, "Amount" )
                self:NetworkVarNotify( "Amount", callback )
            end )
        end
    end,

    afterEach = function()
        setupDataTables = nil
    end,

    cases = {
        {
            name = "Exists on scripted entities, but not on the Entity metatable",
            func = function( state )
                local scripted = state.addWithVars()
                expect( scripted.NetworkVarNotify ).to.beA( "function" )

                local meta = FindMetaTable( "Entity" )
                expect( meta.NetworkVarNotify ).to.beNil()
            end
        },

        {
            name = "Runs the callback with the entity, name, old value and new value",
            func = function( state )
                local received
                local ent = state.addWithAmount( function( ... )
                    received = { ... }
                end )

                ent:SetAmount( 5 )
                expect( received ).to.deepEqual( { ent, "Amount", 0, 5 } )
            end
        },

        {
            name = "Runs before the value changes",
            func = function( state )
                local amountInside
                local ent = state.addWithAmount( function( self )
                    amountInside = self:GetAmount()
                end )

                ent:SetAmount( 5 )
                expect( amountInside ).to.equal( 0 )
                expect( ent:GetAmount() ).to.equal( 5 )
            end
        },

        {
            name = "Runs even when the value stays the same",
            func = function( state )
                local callCount = 0
                local ent = state.addWithAmount( function()
                    callCount = callCount + 1
                end )

                ent:SetAmount( 5 )
                ent:SetAmount( 5 )
                expect( callCount ).to.equal( 2 )
            end
        },

        {
            name = "Runs several callbacks in the order they were added",
            func = function( state )
                local calls = {}
                local ent = state.addWithVars( function( self )
                    self:NetworkVar( "Int", 0, "Amount" )

                    self:NetworkVarNotify( "Amount", function()
                        table.insert( calls, "first" )
                    end )

                    self:NetworkVarNotify( "Amount", function()
                        table.insert( calls, "second" )
                    end )
                end )

                ent:SetAmount( 5 )
                expect( calls ).to.deepEqual( { "first", "second" } )
            end
        },

        {
            name = "Does not run when the value is set with SetDTInt",
            func = function( state )
                local callCount = 0
                local ent = state.addWithAmount( function()
                    callCount = callCount + 1
                end )

                ent:SetDTInt( 0, 5 )
                expect( ent:GetAmount() ).to.equal( 5 )
                expect( callCount ).to.equal( 0 )
            end
        },

        {
            name = "Never runs for a variable from NetworkVarElement",
            func = function( state )
                local callCount = 0
                local ent = state.addWithVars( function( self )
                    self:NetworkVarElement( "Vector", 0, "x", "Width" )

                    self:NetworkVarNotify( "Width", function()
                        callCount = callCount + 1
                    end )
                end )

                ent:SetWidth( 5 )
                expect( ent:GetWidth() ).to.equal( 5 )
                expect( callCount ).to.equal( 0 )
            end
        },

        {
            name = "Keeps the old value when the callback throws an error",
            func = function( state )
                local ent = state.addWithAmount( function()
                    error( "gmod_tests notify error" )
                end )

                local subject = function()
                    ent:SetAmount( 5 )
                end

                expect( subject ).to.err()
                expect( ent:GetAmount() ).to.equal( 0 )
            end
        },

        {
            name = "Errors for a variable that doesn't exist",
            func = function( state )
                local ent = state.addWithVars()

                local subject = function()
                    ent:NetworkVarNotify( "Amount", function() end )
                end

                expect( subject ).to.err()
            end
        }
    }
} )
