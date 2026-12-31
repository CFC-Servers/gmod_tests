--- @type GLuaTest_TestGroup
return WithBotTestTools( WithEntityTools( {
    groupName = "Entity:SetTrigger",

    beforeAll = function()
        scripted_ents.Register( {
            Type = "anim",
            Base = "base_anim",

            Initialize = function( self )
                self.events = {}
                self.touchCount = 0

                self:SetSolid( SOLID_BBOX )
                self:SetCollisionBounds( Vector( -30, -30, -30 ), Vector( 30, 30, 30 ) )
                self:SetNotSolid( true )
            end,

            StartTouch = function( self, ent )
                table.insert( self.events, "StartTouch " .. ent:GetClass() )
            end,

            Touch = function( self )
                self.touchCount = self.touchCount + 1
            end,

            EndTouch = function( self, ent )
                table.insert( self.events, "EndTouch " .. ent:GetClass() )
            end
        }, "gmod_tests_set_trigger" )
    end,

    beforeEach = function( state )
        state.zone = state.addEntity( "gmod_tests_set_trigger", nil, { origin = "0 0 1000" } )

        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "300 0 1000" } )
        state.oilDrum:GetPhysicsObject():EnableMotion( false )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.SetTrigger ).to.beA( "function" )
            end
        },

        {
            name = "Toggles the trigger flag without touching the others, and returns nothing",
            func = function( state )
                local flagsBefore = state.zone:GetSolidFlags()

                local returnCount = select( "#", state.zone:SetTrigger( true ) )
                expect( returnCount ).to.equal( 0 )
                expect( state.zone:GetSolidFlags() ).to.equal( bit.bor( flagsBefore, FSOLID_TRIGGER ) )

                state.zone:SetTrigger( false )
                expect( state.zone:GetSolidFlags() ).to.equal( flagsBefore )
            end
        },

        {
            name = "Runs StartTouch and EndTouch when a prop enters and leaves",
            async = true,
            coroutine = true,
            func = function( state )
                state.zone:SetTrigger( true )
                state.oilDrum:SetPos( Vector( 0, 0, 1000 ) )

                WaitForTicks( 5 )
                expect( state.zone.events ).to.deepEqual( { "StartTouch prop_physics" } )

                state.oilDrum:SetPos( Vector( 300, 0, 1000 ) )

                WaitForTicks( 5 )
                expect( state.zone.events ).to.deepEqual( { "StartTouch prop_physics", "EndTouch prop_physics" } )

                done()
            end
        },

        {
            name = "Detects a player that enters and leaves",
            async = true,
            coroutine = true,
            func = function( state )
                state.bot = state.addBot()
                state.bot:Spawn()
                state.bot:SetMoveType( MOVETYPE_NOCLIP )
                state.bot:SetPos( Vector( 0, 300, 1000 ) )

                WaitForTicks( 2 )
                state.zone:SetTrigger( true )
                state.bot:SetPos( Vector( 0, 0, 1000 ) )

                WaitForTicks( 5 )
                expect( state.zone.events ).to.deepEqual( { "StartTouch player" } )

                state.bot:SetPos( Vector( 0, 300, 1000 ) )

                WaitForTicks( 5 )
                expect( state.zone.events ).to.deepEqual( { "StartTouch player", "EndTouch player" } )

                done()
            end,

            cleanup = function( state )
                if IsValid( state.bot ) then state.bot:Spawn() end
            end
        },

        {
            name = "Keeps running Touch while a prop is inside, even if it doesn't move",
            async = true,
            coroutine = true,
            func = function( state )
                state.zone:SetTrigger( true )
                state.oilDrum:SetPos( Vector( 0, 0, 1000 ) )

                WaitForTicks( 5 )
                local earlyCount = state.zone.touchCount

                WaitForTicks( 10 )
                expect( state.zone.touchCount ).to.beGreaterThan( earlyCount + 5 )

                done()
            end
        },

        {
            name = "Is needed for touches to run on an entity that isn't solid",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:SetPos( Vector( 0, 0, 1000 ) )

                WaitForTicks( 5 )

                expect( state.zone.events ).to.deepEqual( {} )
                expect( state.zone.touchCount ).to.equal( 0 )

                done()
            end
        },

        {
            name = "Does not detect anything with SOLID_NONE",
            async = true,
            coroutine = true,
            func = function( state )
                state.zone:SetSolid( SOLID_NONE )
                state.zone:SetTrigger( true )
                state.oilDrum:SetPos( Vector( 0, 0, 1000 ) )

                WaitForTicks( 5 )
                expect( state.zone.events ).to.deepEqual( {} )

                done()
            end
        },

        {
            name = "Detects a prop that was already inside",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:SetPos( Vector( 0, 0, 1000 ) )

                WaitForTicks( 5 )
                state.zone:SetTrigger( true )

                WaitForTicks( 5 )
                expect( state.zone.events ).to.deepEqual( { "StartTouch prop_physics" } )

                done()
            end
        },

        {
            name = "Runs EndTouch for the props inside when it's turned off",
            async = true,
            coroutine = true,
            func = function( state )
                state.zone:SetTrigger( true )
                state.oilDrum:SetPos( Vector( 0, 0, 1000 ) )

                WaitForTicks( 5 )
                state.zone:SetTrigger( false )

                WaitForTicks( 5 )
                expect( state.zone.events ).to.deepEqual( { "StartTouch prop_physics", "EndTouch prop_physics" } )

                done()
            end
        },

        {
            name = "Runs EndTouch when a prop is removed while it's inside",
            async = true,
            coroutine = true,
            func = function( state )
                state.zone:SetTrigger( true )
                state.oilDrum:SetPos( Vector( 0, 0, 1000 ) )

                WaitForTicks( 5 )
                state.oilDrum:Remove()

                WaitForTicks( 5 )
                expect( state.zone.events ).to.deepEqual( { "StartTouch prop_physics", "EndTouch prop_physics" } )

                done()
            end
        },

        {
            name = "Does not run EndTouch when the trigger itself is removed",
            async = true,
            coroutine = true,
            func = function( state )
                state.zone:SetTrigger( true )
                state.oilDrum:SetPos( Vector( 0, 0, 1000 ) )

                WaitForTicks( 5 )
                local events = state.zone.events
                state.zone:Remove()

                WaitForTicks( 5 )
                expect( events ).to.deepEqual( { "StartTouch prop_physics" } )

                done()
            end
        }
    }
} ) )
