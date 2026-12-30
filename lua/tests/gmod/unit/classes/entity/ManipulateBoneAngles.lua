--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:ManipulateBoneAngles",

    beforeEach = function( state )
        state.kleiner = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.headBone = state.kleiner:LookupBone( "ValveBiped.Bip01_Head1" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.ManipulateBoneAngles ).to.beA( "function" )
            end
        },

        {
            name = "Rotates the bone and swings the bones attached to it",
            async = true,
            coroutine = true,
            func = function( state )
                local kleiner = state.kleiner
                local neck = kleiner:GetBoneParent( state.headBone )
                local neckPos, neckAng = kleiner:GetBonePosition( neck )
                local headPos = kleiner:GetBonePosition( state.headBone )
                kleiner:ManipulateBoneAngles( neck, Angle( 0, 90, 0 ) )

                WaitForTicks( 10 )
                local newNeckPos, newNeckAng = kleiner:GetBonePosition( neck )
                local newHeadPos = kleiner:GetBonePosition( state.headBone )

                expect( newNeckPos:Distance( neckPos ) ).to.aboutEqual( 0, 0.01 )
                expect( newNeckAng:IsEqualTol( neckAng, 1 ) ).to.beFalse()
                expect( newHeadPos:Distance( headPos ) ).to.beGreaterThan( 1 )
                expect( newHeadPos:Distance( newNeckPos ) ).to.aboutEqual( headPos:Distance( neckPos ), 0.01 )

                done()
            end
        },

        {
            name = "Does not rotate the bone until its position is recalculated 0.1 seconds later",
            async = true,
            coroutine = true,
            func = function( state )
                local _, before = state.kleiner:GetBonePosition( state.headBone )
                state.kleiner:ManipulateBoneAngles( state.headBone, Angle( 0, 90, 0 ) )

                WaitForTicks( 3 )
                local _, cached = state.kleiner:GetBonePosition( state.headBone )
                expect( cached:IsEqualTol( before, 0.01 ) ).to.beTrue()

                WaitForTicks( 10 )
                local _, after = state.kleiner:GetBonePosition( state.headBone )
                expect( after:IsEqualTol( before, 1 ) ).to.beFalse()

                done()
            end
        },

        {
            name = "Keeps angles beyond a full turn",
            func = function( state )
                state.kleiner:ManipulateBoneAngles( 0, Angle( 400, -720, 1000 ) )
                expect( state.kleiner:GetManipulateBoneAngles( 0 ) ).to.equal( Angle( 400, -720, 1000 ) )
            end
        },

        {
            name = "Does nothing to an entity without a model",
            func = function( state )
                local modelless = state.addEntity( "info_target" )
                modelless:ManipulateBoneAngles( 0, Angle( 10, 20, 30 ) )
                expect( modelless:GetManipulateBoneAngles( 0 ) ).to.equal( Angle( 0, 0, 0 ) )
            end
        },

        {
            name = "Still applies on the server when networking is disabled",
            func = function( state )
                state.kleiner:ManipulateBoneAngles( state.headBone, Angle( 10, 20, 30 ), false )
                expect( state.kleiner:GetManipulateBoneAngles( state.headBone ) ).to.equal( Angle( 10, 20, 30 ) )
            end
        },

        {
            name = "Errors when only given a bone",
            func = function( state )
                local subject = function()
                    state.kleiner:ManipulateBoneAngles( 0 )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'ManipulateBoneAngles' (Angle expected, got no value)" )
            end
        }
    }
} )
