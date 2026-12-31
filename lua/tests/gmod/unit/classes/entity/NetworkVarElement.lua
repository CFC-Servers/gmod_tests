local setupDataTables

--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:NetworkVarElement",

    beforeAll = function()
        scripted_ents.Register( {
            Type = "anim",
            Base = "base_anim",

            SetupDataTables = function( self )
                if setupDataTables then setupDataTables( self ) end
            end
        }, "gmod_tests_network_var_element" )
    end,

    beforeEach = function( state )
        state.addWithVars = function( setup )
            setupDataTables = setup
            local ent = state.addEntity( "gmod_tests_network_var_element", "models/props_c17/oildrum001.mdl" )
            setupDataTables = nil

            return ent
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
                expect( scripted.NetworkVarElement ).to.beA( "function" )

                local meta = FindMetaTable( "Entity" )
                expect( meta.NetworkVarElement ).to.beNil()
            end
        },

        {
            name = "Keeps several numbers in one vector",
            func = function( state )
                local ent = state.addWithVars( function( self )
                    self:NetworkVarElement( "Vector", 0, "x", "Width" )
                    self:NetworkVarElement( "Vector", 0, "y", "Height" )
                end )

                ent:SetWidth( 5 )
                ent:SetHeight( 6.5 )

                expect( ent:GetWidth() ).to.equal( 5 )
                expect( ent:GetHeight() ).to.equal( 6.5 )
                expect( ent:GetDTVector( 0 ) ).to.equal( Vector( 5, 6.5, 0 ) )
            end
        },

        {
            name = "Uses up a whole vector for each number without a slot",
            func = function( state )
                local ent = state.addWithVars( function( self )
                    self:NetworkVarElement( "Vector", "x", "Width" )
                    self:NetworkVarElement( "Vector", "y", "Height" )
                end )

                ent:SetWidth( 5 )
                ent:SetHeight( 6 )

                expect( ent:GetDTVector( 0 ) ).to.equal( Vector( 5, 0, 0 ) )
                expect( ent:GetDTVector( 1 ) ).to.equal( Vector( 0, 6, 0 ) )
            end
        },

        {
            name = "Errors for a 33rd number without a slot",
            func = function( state )
                local addOneMore

                state.addWithVars( function( self )
                    for i = 1, 32 do
                        self:NetworkVarElement( "Vector", "x", "Number" .. i )
                    end

                    addOneMore = function()
                        self:NetworkVarElement( "Vector", "x", "Number33" )
                    end
                end )

                expect( addOneMore ).to.err()
            end
        },

        {
            name = "Keeps numbers in an angle without wrapping them around",
            func = function( state )
                local ent = state.addWithVars( function( self )
                    self:NetworkVarElement( "Angle", 0, "p", "Price" )
                    self:NetworkVarElement( "Angle", 0, "y", "Stock" )
                end )

                ent:SetPrice( 500 )
                ent:SetStock( -720 )

                expect( ent:GetPrice() ).to.equal( 500 )
                expect( ent:GetStock() ).to.equal( -720 )
            end
        },

        {
            name = "Rounds whole numbers above 16777216, unlike an Int",
            func = function( state )
                local ent = state.addWithVars( function( self )
                    self:NetworkVar( "Int", 0, "ExactMoney" )
                    self:NetworkVarElement( "Vector", 0, "x", "RoundedMoney" )
                end )

                ent:SetExactMoney( 16777217 )
                expect( ent:GetExactMoney() ).to.equal( 16777217 )

                ent:SetRoundedMoney( 16777217 )
                expect( ent:GetRoundedMoney() ).to.equal( 16777216 )
            end
        },

        {
            name = "Lets SetKeyValue change one number by its KeyName, but only when ENT:KeyValue calls SetNetworkKeyValue",
            func = function( state )
                local ent = state.addWithVars( function( self )
                    self:NetworkVarElement( "Vector", 0, "x", "Width", { KeyName = "width" } )
                    self:NetworkVarElement( "Vector", 0, "y", "Height", { KeyName = "height" } )
                end )

                ent:SetHeight( 6 )
                ent:SetKeyValue( "width", "5.5" )
                expect( ent:GetWidth() ).to.equal( 0 )

                ent.KeyValue = function( self, key, value )
                    self:SetNetworkKeyValue( key, value )
                end

                ent:SetKeyValue( "width", "5.5" )
                expect( ent:GetDTVector( 0 ) ).to.equal( Vector( 5.5, 6, 0 ) )

                ent:SetKeyValue( "width", "7 8 9" )
                expect( ent:GetDTVector( 0 ) ).to.equal( Vector( 5.5, 6, 0 ) )
            end
        },

        {
            name = "Errors when the value isn't a number",
            func = function( state )
                local ent = state.addWithVars( function( self )
                    self:NetworkVarElement( "Vector", 0, "x", "Width" )
                end )

                local subject = function()
                    ent:SetWidth( "wide" )
                end

                expect( subject ).to.err()
            end
        }
    }
} )
