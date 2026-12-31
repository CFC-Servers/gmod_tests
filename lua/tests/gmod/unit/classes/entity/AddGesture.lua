--- @type GLuaTest_TestGroup
return WithBotTestTools( WithEntityTools( {
    groupName = "Entity:AddGesture",

    beforeAll = function()
        scripted_ents.Register( {
            Type = "anim",
            Base = "base_anim",
            AutomaticFrameAdvance = true,

            Think = function( self )
                self:NextThink( CurTime() )
                return true
            end
        }, "gmod_tests_add_gesture" )
    end,

    beforeEach = function( state )
        state.kleiner = state.addEntity( "gmod_tests_add_gesture", "models/player/kleiner.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.AddGesture ).to.beA( "function" )
            end
        },

        {
            name = "Plays the gesture on a layer and returns the layer's ID",
            func = function( state )
                local layer = state.kleiner:AddGesture( ACT_GMOD_GESTURE_WAVE )
                expect( layer ).to.equal( 0 )

                expect( state.kleiner:IsPlayingGesture( ACT_GMOD_GESTURE_WAVE ) ).to.beTrue()

                local sequence = state.kleiner:GetLayerSequence( layer )
                expect( state.kleiner:GetSequenceName( sequence ) ).to.equal( "gesture_wave" )
            end
        },

        {
            name = "Returns the same layer without restarting a gesture that is already playing",
            async = true,
            coroutine = true,
            func = function( state )
                local layer = state.kleiner:AddGesture( ACT_GMOD_GESTURE_WAVE )

                WaitForTicks( 10 )

                local cycle = state.kleiner:GetLayerCycle( layer )
                expect( cycle ).to.beGreaterThan( 0 )

                local sameLayer = state.kleiner:AddGesture( ACT_GMOD_GESTURE_WAVE )
                expect( sameLayer ).to.equal( layer )
                expect( state.kleiner:GetLayerCycle( layer ) ).to.equal( cycle )

                done()
            end
        },

        {
            name = "Removes the layer when the gesture is over",
            async = true,
            coroutine = true,
            func = function( state )
                local layer = state.kleiner:AddGesture( ACT_GMOD_GESTURE_WAVE )
                state.kleiner:SetLayerCycle( layer, 0.97 )

                WaitForTicks( 30 )
                expect( state.kleiner:IsValidLayer( layer ) ).to.beFalse()
                expect( state.kleiner:IsPlayingGesture( ACT_GMOD_GESTURE_WAVE ) ).to.beFalse()

                done()
            end
        },

        {
            name = "Keeps the layer at its last frame when autokill is false",
            async = true,
            coroutine = true,
            func = function( state )
                local layer = state.kleiner:AddGesture( ACT_GMOD_GESTURE_WAVE, false )
                state.kleiner:SetLayerCycle( layer, 0.97 )

                WaitForTicks( 30 )
                expect( state.kleiner:IsPlayingGesture( ACT_GMOD_GESTURE_WAVE ) ).to.beTrue()
                expect( state.kleiner:GetLayerCycle( layer ) ).to.equal( 1 )

                done()
            end
        },

        {
            name = "Plays a gesture on a player and removes it when it's over",
            async = true,
            coroutine = true,
            func = function( state )
                state.bot = state.addBot()
                state.bot:Spawn()
                state.bot:SetModel( "models/player/kleiner.mdl" )
                state.bot:SetMoveType( MOVETYPE_NONE )
                state.bot:SetPos( Vector( 0, 0, 1000 ) )

                WaitForTicks( 2 )

                local layer = state.bot:AddGesture( ACT_GMOD_GESTURE_WAVE )
                expect( state.bot:IsPlayingGesture( ACT_GMOD_GESTURE_WAVE ) ).to.beTrue()

                WaitForTicks( 10 )
                expect( state.bot:GetLayerCycle( layer ) ).to.beGreaterThan( 0 )

                state.bot:SetLayerCycle( layer, 0.97 )

                WaitForTicks( 30 )
                expect( state.bot:IsPlayingGesture( ACT_GMOD_GESTURE_WAVE ) ).to.beFalse()

                done()
            end,

            cleanup = function( state )
                if not IsValid( state.bot ) then return end

                state.bot:RemoveAllGestures()
                state.bot:Spawn()
            end
        },

        {
            name = "Plays a gesture on an NPC and removes it when it's over",
            async = true,
            coroutine = true,
            func = function( state )
                local citizen = state.addEntity( "npc_citizen", nil, { origin = "0 0 1000" } )
                citizen:SetMoveType( MOVETYPE_NONE )

                WaitForTicks( 5 )

                local layer = citizen:AddGesture( ACT_GESTURE_TURN_LEFT )
                expect( citizen:IsPlayingGesture( ACT_GESTURE_TURN_LEFT ) ).to.beTrue()

                WaitForTicks( 10 )
                expect( citizen:GetLayerCycle( layer ) ).to.beGreaterThan( 0 )

                WaitForTicks( 100 )
                expect( citizen:IsPlayingGesture( ACT_GESTURE_TURN_LEFT ) ).to.beFalse()

                done()
            end
        },

        {
            name = "Returns -1 when the model doesn't have the activity",
            func = function( state )
                local layer = state.kleiner:AddGesture( ACT_GESTURE_TURN_LEFT )
                expect( layer ).to.equal( -1 )
                expect( state.kleiner:IsValidLayer( 0 ) ).to.beFalse()
            end
        },

        {
            name = "Returns -1 when all 15 layers are in use",
            func = function( state )
                local wave = state.kleiner:LookupSequence( "gesture_wave" )

                for _ = 1, 14 do
                    state.kleiner:AddGestureSequence( wave, false )
                end

                local lastLayer = state.kleiner:AddGesture( ACT_GMOD_GESTURE_BOW, false )
                expect( lastLayer ).to.equal( 14 )

                local noLayer = state.kleiner:AddGesture( ACT_GMOD_GESTURE_WAVE )
                expect( noLayer ).to.equal( -1 )
            end
        },

        {
            name = "Returns nothing for an entity without animation layers",
            func = function( state )
                local prop = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )

                local returnCount = select( "#", prop:AddGesture( ACT_GMOD_GESTURE_WAVE ) )
                expect( returnCount ).to.equal( 0 )
            end
        },

        {
            name = "Errors without an activity",
            func = function( state )
                local subject = function()
                    state.kleiner:AddGesture()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'AddGesture' (number expected, got no value)" )
            end
        }
    }
} ) )
