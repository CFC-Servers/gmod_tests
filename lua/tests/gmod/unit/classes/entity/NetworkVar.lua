local setupDataTables

--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:NetworkVar",

    beforeAll = function()
        scripted_ents.Register( {
            Type = "anim",
            Base = "base_anim",

            SetupDataTables = function( self )
                if setupDataTables then setupDataTables( self ) end
            end
        }, "gmod_tests_network_var" )
    end,

    beforeEach = function( state )
        state.addWithVars = function( setup )
            setupDataTables = setup
            local ent = state.addEntity( "gmod_tests_network_var", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
            setupDataTables = nil

            return ent
        end
    end,

    afterEach = function()
        setupDataTables = nil
    end,

    cases = {
        {
            name = "Exists on scripted entities, but not on the Entity metatable or on props",
            func = function( state )
                local scripted = state.addWithVars()
                expect( scripted.NetworkVar ).to.beA( "function" )

                local meta = FindMetaTable( "Entity" )
                expect( meta.NetworkVar ).to.beNil()

                local oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
                expect( oilDrum.NetworkVar ).to.beNil()
            end
        },

        {
            name = "Adds functions to set and get the value",
            func = function( state )
                local ent = state.addWithVars( function( self )
                    self:NetworkVar( "Int", 0, "Amount" )
                end )

                ent:SetAmount( 5 )
                expect( ent:GetAmount() ).to.equal( 5 )
                expect( ent:GetDTInt( 0 ) ).to.equal( 5 )
            end
        },

        {
            name = "Starts with an empty value for each type",
            func = function( state )
                local ent = state.addWithVars( function( self )
                    self:NetworkVar( "Int", 0, "Amount" )
                    self:NetworkVar( "String", 0, "Title" )
                    self:NetworkVar( "Bool", 0, "Enabled" )
                    self:NetworkVar( "Vector", 0, "Target" )
                    self:NetworkVar( "Entity", 0, "Buyer" )
                    self:NetworkVar( "Float", 0, "Speed" )
                    self:NetworkVar( "Angle", 0, "Aim" )
                end )

                expect( ent:GetAmount() ).to.equal( 0 )
                expect( ent:GetTitle() ).to.equal( "" )
                expect( ent:GetEnabled() ).to.beFalse()
                expect( ent:GetTarget() ).to.equal( Vector( 0, 0, 0 ) )
                expect( ent:GetBuyer() ).to.equal( NULL )
                expect( ent:GetSpeed() ).to.equal( 0 )
                expect( ent:GetAim() ).to.equal( Angle( 0, 0, 0 ) )
            end
        },

        {
            name = "Keeps the decimals of a Float but cuts them off for an Int",
            func = function( state )
                local ent = state.addWithVars( function( self )
                    self:NetworkVar( "Float", 0, "Speed" )
                    self:NetworkVar( "Int", 0, "Amount" )
                end )

                ent:SetSpeed( 1.75 )
                expect( ent:GetSpeed() ).to.equal( 1.75 )

                ent:SetAmount( 1.75 )
                expect( ent:GetAmount() ).to.equal( 1 )
            end
        },

        {
            name = "Uses the next free slot of its type without a slot",
            func = function( state )
                local ent = state.addWithVars( function( self )
                    self:NetworkVar( "Int", 0, "First" )
                    self:NetworkVar( "Int", "Second" )
                    self:NetworkVar( "Bool", "Enabled" )
                end )

                ent:SetSecond( 5 )
                expect( ent:GetDTInt( 1 ) ).to.equal( 5 )

                ent:SetEnabled( true )
                expect( ent:GetDTBool( 0 ) ).to.beTrue()
            end
        },

        {
            name = "Shares the value of two variables with the same slot",
            func = function( state )
                local ent = state.addWithVars( function( self )
                    self:NetworkVar( "Int", 0, "First" )
                    self:NetworkVar( "Int", 0, "Second" )
                end )

                ent:SetFirst( 5 )
                expect( ent:GetSecond() ).to.equal( 5 )
            end
        },

        {
            name = "Silently loses the value of a fifth string",
            func = function( state )
                local ent = state.addWithVars( function( self )
                    self:NetworkVar( "String", "First" )
                    self:NetworkVar( "String", "Second" )
                    self:NetworkVar( "String", "Third" )
                    self:NetworkVar( "String", "Fourth" )
                    self:NetworkVar( "String", "Fifth" )
                end )

                ent:SetFourth( "fourth" )
                expect( ent:GetFourth() ).to.equal( "fourth" )

                ent:SetFifth( "fifth" )
                expect( ent:GetFifth() ).to.equal( "" )
            end
        },

        {
            name = "Errors for a 33rd Int without a slot, unlike for a fifth string",
            func = function( state )
                local addOneMore

                local ent = state.addWithVars( function( self )
                    for i = 1, 32 do
                        self:NetworkVar( "Int", "Number" .. i )
                    end

                    addOneMore = function()
                        self:NetworkVar( "Int", "Number33" )
                    end
                end )

                ent:SetNumber32( 5 )
                expect( ent:GetDTInt( 31 ) ).to.equal( 5 )

                expect( addOneMore ).to.err()
            end
        },

        {
            name = "Cuts off a string after 511 characters",
            func = function( state )
                local ent = state.addWithVars( function( self )
                    self:NetworkVar( "String", 0, "Title" )
                end )

                ent:SetTitle( string.rep( "a", 511 ) )
                expect( #ent:GetTitle() ).to.equal( 511 )

                ent:SetTitle( string.rep( "a", 600 ) )
                expect( #ent:GetTitle() ).to.equal( 511 )
            end
        },

        {
            name = "Does not replace a function that the engine already has",
            func = function( state )
                local ent = state.addWithVars( function( self )
                    self:NetworkVar( "Vector", 0, "Pos" )
                end )

                ent:SetPos( Vector( 1, 2, 3 ) )
                expect( ent:GetPos() ).to.equal( Vector( 1, 2, 3 ) )
                expect( ent:GetDTVector( 0 ) ).to.equal( Vector( 0, 0, 0 ) )
            end
        },

        {
            name = "Adds functions that always use the entity they were made for",
            func = function( state )
                local setup = function( self )
                    self:NetworkVar( "Int", 0, "Amount" )
                end

                local first = state.addWithVars( setup )
                local second = state.addWithVars( setup )

                first.SetAmount( second, 5 )
                expect( first:GetAmount() ).to.equal( 5 )
                expect( second:GetAmount() ).to.equal( 0 )
            end
        },

        {
            name = "Does not let SetKeyValue change a variable with a KeyName on its own",
            func = function( state )
                local ent = state.addWithVars( function( self )
                    self:NetworkVar( "Int", 0, "Amount", { KeyName = "amount" } )
                end )

                ent:SetKeyValue( "amount", "5" )
                expect( ent:GetAmount() ).to.equal( 0 )
            end
        },

        {
            name = "Lets SetKeyValue change a variable when ENT:KeyValue calls SetNetworkKeyValue",
            func = function( state )
                local ent = state.addWithVars( function( self )
                    self:NetworkVar( "Int", 0, "Amount", { KeyName = "amount" } )
                end )

                ent.KeyValue = function( self, key, value )
                    self:SetNetworkKeyValue( key, value )
                end

                ent:SetKeyValue( "amount", "5" )
                expect( ent:GetAmount() ).to.equal( 5 )
            end
        },

        {
            name = "Only lets an input change a variable when ENT:AcceptInput calls SetNetworkVarsFromMapInput",
            func = function( state )
                local ent = state.addWithVars( function( self )
                    self:NetworkVar( "Int", 0, "Amount", { KeyName = "amount", Edit = { type = "Int" } } )
                end )

                ent:Input( "SetAmount", nil, nil, "5" )
                expect( ent:GetAmount() ).to.equal( 0 )

                ent.AcceptInput = function( self, name, _, _, data )
                    return self:SetNetworkVarsFromMapInput( name, data )
                end

                ent:Input( "SetAmount", nil, nil, "5" )
                expect( ent:GetAmount() ).to.equal( 5 )
            end
        },

        {
            name = "Names the input after the KeyName, and only has one for a variable with Edit",
            func = function( state )
                local ent = state.addWithVars( function( self )
                    self:NetworkVar( "Int", 0, "Price", { KeyName = "cost", Edit = { type = "Int" } } )
                    self:NetworkVar( "Int", 1, "Amount", { KeyName = "amount" } )
                end )

                ent.AcceptInput = function( self, name, _, _, data )
                    return self:SetNetworkVarsFromMapInput( name, data )
                end

                ent:Input( "SetPrice", nil, nil, "5" )
                expect( ent:GetPrice() ).to.equal( 0 )

                ent:Input( "SetCost", nil, nil, "5" )
                expect( ent:GetPrice() ).to.equal( 5 )

                ent:Input( "SetAmount", nil, nil, "5" )
                expect( ent:GetAmount() ).to.equal( 0 )
            end
        },

        {
            name = "Errors when the value has the wrong type",
            func = function( state )
                local ent = state.addWithVars( function( self )
                    self:NetworkVar( "Int", 0, "Amount" )
                end )

                local text = function()
                    ent:SetAmount( "many" )
                end

                expect( text ).to.err()

                local nothing = function()
                    ent:SetAmount( nil )
                end

                expect( nothing ).to.err()
            end
        }
    }
} )
