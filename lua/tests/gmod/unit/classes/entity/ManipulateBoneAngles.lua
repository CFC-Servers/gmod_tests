--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:ManipulateBoneAngles",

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
                local ent = state.ent
                local neck = ent:GetBoneParent( state.headBone )
                local neckPos, neckAng = ent:GetBonePosition( neck )
                local headPos = ent:GetBonePosition( state.headBone )
                ent:ManipulateBoneAngles( neck, Angle( 0, 90, 0 ) )

                WaitForTicks( 10 )
                local newNeckPos, newNeckAng = ent:GetBonePosition( neck )
                local newHeadPos = ent:GetBonePosition( state.headBone )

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
                local _, before = state.ent:GetBonePosition( state.headBone )
                state.ent:ManipulateBoneAngles( state.headBone, Angle( 0, 90, 0 ) )

                WaitForTicks( 3 )
                local _, cached = state.ent:GetBonePosition( state.headBone )
                expect( cached:IsEqualTol( before, 0.01 ) ).to.beTrue()

                WaitForTicks( 10 )
                local _, after = state.ent:GetBonePosition( state.headBone )
                expect( after:IsEqualTol( before, 1 ) ).to.beFalse()

                done()
            end
        },

        {
            name = "Keeps angles beyond a full turn",
            func = function( state )
                state.ent:ManipulateBoneAngles( 0, Angle( 400, -720, 1000 ) )
                expect( state.ent:GetManipulateBoneAngles( 0 ) ).to.equal( Angle( 400, -720, 1000 ) )
            end
        },

        {
            name = "Does nothing to an entity without a model",
            func = function( state )
                state.modelless:ManipulateBoneAngles( 0, Angle( 10, 20, 30 ) )
                expect( state.modelless:GetManipulateBoneAngles( 0 ) ).to.equal( Angle( 0, 0, 0 ) )
            end
        },

        {
            name = "Still applies on the server when networking is disabled",
            func = function( state )
                state.ent:ManipulateBoneAngles( state.headBone, Angle( 10, 20, 30 ), false )
                expect( state.ent:GetManipulateBoneAngles( state.headBone ) ).to.equal( Angle( 10, 20, 30 ) )
            end
        },

        {
            name = "Errors when only given a bone",
            func = function( state )
                local subject = function()
                    state.ent:ManipulateBoneAngles( 0 )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'ManipulateBoneAngles' (Angle expected, got no value)" )
            end
        }
    }
} )
