--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:RestartGesture",

    beforeAll = function()
        scripted_ents.Register( {
            Type = "anim",
            Base = "base_anim",
            AutomaticFrameAdvance = true,

            Think = function( self )
                self:NextThink( CurTime() )
                return true
            end
        }, "gmod_tests_restart_gesture" )
    end,

    beforeEach = function( state )
        state.kleiner = state.addEntity( "gmod_tests_restart_gesture", "models/player/kleiner.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.RestartGesture ).to.beA( "function" )
            end
        },

        {
            name = "Plays a gesture from the beginning again on the same layer, and returns nothing",
            async = true,
            coroutine = true,
            func = function( state )
                local layer = state.kleiner:AddGesture( ACT_GMOD_GESTURE_WAVE )

                WaitForTicks( 10 )
                expect( state.kleiner:GetLayerCycle( layer ) ).to.beGreaterThan( 0 )

                local returnCount = select( "#", state.kleiner:RestartGesture( ACT_GMOD_GESTURE_WAVE ) )
                expect( returnCount ).to.equal( 0 )
                expect( state.kleiner:GetLayerCycle( layer ) ).to.equal( 0 )
                expect( state.kleiner:IsValidLayer( layer + 1 ) ).to.beFalse()

                done()
            end
        },

        {
            name = "Starts a gesture that isn't playing, unless addIfMissing is false",
            func = function( state )
                state.kleiner:RestartGesture( ACT_GMOD_GESTURE_WAVE, false )
                expect( state.kleiner:IsPlayingGesture( ACT_GMOD_GESTURE_WAVE ) ).to.beFalse()

                state.kleiner:RestartGesture( ACT_GMOD_GESTURE_WAVE )
                expect( state.kleiner:IsPlayingGesture( ACT_GMOD_GESTURE_WAVE ) ).to.beTrue()
            end
        },

        {
            name = "Removes a gesture that it started once it's over, by default",
            async = true,
            coroutine = true,
            func = function( state )
                state.kleiner:RestartGesture( ACT_GMOD_GESTURE_WAVE )

                local layer = state.kleiner:FindGestureLayer( ACT_GMOD_GESTURE_WAVE )
                state.kleiner:SetLayerCycle( layer, 0.97 )

                WaitForTicks( 30 )
                expect( state.kleiner:IsPlayingGesture( ACT_GMOD_GESTURE_WAVE ) ).to.beFalse()

                done()
            end
        },

        {
            name = "Keeps a gesture that it started at its last frame when autokill is false",
            async = true,
            coroutine = true,
            func = function( state )
                state.kleiner:RestartGesture( ACT_GMOD_GESTURE_WAVE, true, false )

                local layer = state.kleiner:FindGestureLayer( ACT_GMOD_GESTURE_WAVE )
                state.kleiner:SetLayerCycle( layer, 0.97 )

                WaitForTicks( 30 )
                expect( state.kleiner:IsPlayingGesture( ACT_GMOD_GESTURE_WAVE ) ).to.beTrue()
                expect( state.kleiner:GetLayerCycle( layer ) ).to.equal( 1 )

                done()
            end
        },

        {
            name = "Does not change the autokill setting of a gesture that is already playing",
            async = true,
            coroutine = true,
            func = function( state )
                local layer = state.kleiner:AddGesture( ACT_GMOD_GESTURE_WAVE, false )
                state.kleiner:RestartGesture( ACT_GMOD_GESTURE_WAVE, true, true )
                state.kleiner:SetLayerCycle( layer, 0.97 )

                WaitForTicks( 30 )
                expect( state.kleiner:IsPlayingGesture( ACT_GMOD_GESTURE_WAVE ) ).to.beTrue()

                done()
            end
        },

        {
            name = "Does nothing when the model doesn't have the activity",
            func = function( state )
                state.kleiner:RestartGesture( ACT_GESTURE_TURN_LEFT )
                expect( state.kleiner:IsValidLayer( 0 ) ).to.beFalse()
            end
        },

        {
            name = "Errors without an activity",
            func = function( state )
                local subject = function()
                    state.kleiner:RestartGesture()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'RestartGesture' (number expected, got no value)" )
            end
        }
    }
} )
