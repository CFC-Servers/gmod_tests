--- @type GLuaTest_TestGroup
return WithBotTestTools( WithEntityTools( {
    groupName = "Entity:SetUseType",

    beforeAll = function()
        scripted_ents.Register( {
            Type = "anim",
            Base = "base_anim",

            Initialize = function( self )
                self.useTypes = {}
                self:PhysicsInitStatic( SOLID_VPHYSICS )
            end,

            Use = function( self, _, _, useType )
                table.insert( self.useTypes, useType )
            end
        }, "gmod_tests_set_use_type" )
    end,

    beforeEach = function( state )
        state.button = state.addEntity( "gmod_tests_set_use_type", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )

        state.bot = state.addBot()
        state.bot:Spawn()
        state.bot:SetMoveType( MOVETYPE_NONE )
        state.bot:SetPos( Vector( -50, 0, 960 ) )
        state.bot:SetEyeAngles( Angle( 0, 0, 0 ) )

        state.isHoldingUse = false
        hook.Add( "StartCommand", "gmod_tests", function( ply, command )
            if ply ~= state.bot then return end

            command:ClearButtons()
            if state.isHoldingUse then command:SetButtons( IN_USE ) end
        end )
    end,

    afterEach = function( state )
        if IsValid( state.bot ) then state.bot:Spawn() end
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.SetUseType ).to.beA( "function" )
            end
        },

        {
            name = "Returns nothing",
            func = function( state )
                local returnCount = select( "#", state.button:SetUseType( SIMPLE_USE ) )
                expect( returnCount ).to.equal( 0 )
            end
        },

        {
            name = "Runs ENT:Use every tick while the key is held by default",
            async = true,
            coroutine = true,
            func = function( state )
                WaitForTicks( 5 )
                state.isHoldingUse = true

                WaitForTicks( 10 )
                expect( #state.button.useTypes ).to.beGreaterThan( 5 )

                done()
            end
        },

        {
            name = "Runs ENT:Use once for each key press with SIMPLE_USE",
            async = true,
            coroutine = true,
            func = function( state )
                WaitForTicks( 5 )
                state.button:SetUseType( SIMPLE_USE )
                state.isHoldingUse = true

                WaitForTicks( 10 )
                expect( state.button.useTypes ).to.deepEqual( { USE_ON } )

                state.isHoldingUse = false
                WaitForTicks( 5 )

                state.isHoldingUse = true
                WaitForTicks( 5 )
                expect( state.button.useTypes ).to.deepEqual( { USE_ON, USE_ON } )

                done()
            end
        },

        {
            name = "Runs ENT:Use when the key is pressed and when it's released with ONOFF_USE",
            async = true,
            coroutine = true,
            func = function( state )
                WaitForTicks( 5 )
                state.button:SetUseType( ONOFF_USE )
                state.isHoldingUse = true

                WaitForTicks( 10 )
                expect( state.button.useTypes ).to.deepEqual( { USE_ON } )

                state.isHoldingUse = false

                WaitForTicks( 5 )
                expect( state.button.useTypes ).to.deepEqual( { USE_ON, USE_OFF } )

                done()
            end
        },

        {
            name = "Never runs ENT:Use for a normal key press with DIRECTIONAL_USE",
            async = true,
            coroutine = true,
            func = function( state )
                WaitForTicks( 5 )
                state.button:SetUseType( DIRECTIONAL_USE )
                state.isHoldingUse = true

                WaitForTicks( 10 )
                state.isHoldingUse = false

                WaitForTicks( 5 )
                expect( state.button.useTypes ).to.deepEqual( {} )

                done()
            end
        },

        {
            name = "Errors without a use type",
            func = function( state )
                local subject = function()
                    state.button:SetUseType()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetUseType' (number expected, got no value)" )
            end
        }
    }
} ) )
