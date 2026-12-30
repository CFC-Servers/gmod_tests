--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:ManipulateBoneScale",

    beforeEach = function( state )
        state.kleiner = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.headBone = state.kleiner:LookupBone( "ValveBiped.Bip01_Head1" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.ManipulateBoneScale ).to.beA( "function" )
            end
        },

        {
            name = "Scales the bone's matrix",
            async = true,
            coroutine = true,
            func = function( state )
                state.kleiner:ManipulateBoneScale( state.headBone, Vector( 2, 3, 4 ) )

                WaitForTicks( 10 )
                local scale = state.kleiner:GetBoneMatrix( state.headBone ):GetScale()
                expect( scale:Distance( Vector( 2, 3, 4 ) ) ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Does not scale the bone until its position is recalculated 0.1 seconds later",
            async = true,
            coroutine = true,
            func = function( state )
                state.kleiner:GetBonePosition( state.headBone )
                state.kleiner:ManipulateBoneScale( state.headBone, Vector( 2, 3, 4 ) )

                WaitForTicks( 3 )
                local scale = state.kleiner:GetBoneMatrix( state.headBone ):GetScale()
                expect( scale:Distance( Vector( 1, 1, 1 ) ) ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Shortens scales to a length of 512",
            func = function( state )
                state.kleiner:ManipulateBoneScale( 0, Vector( 512, 0, 0 ) )
                expect( state.kleiner:GetManipulateBoneScale( 0 ) ).to.equal( Vector( 512, 0, 0 ) )

                state.kleiner:ManipulateBoneScale( 0, Vector( 10, 0, 1000 ) )
                local tooLong = state.kleiner:GetManipulateBoneScale( 0 )
                expect( tooLong:Length() ).to.aboutEqual( 512, 0.01 )
                expect( tooLong.x ).to.aboutEqual( 5.12, 0.01 )
            end
        },

        {
            name = "Accepts zero, negative and NaN scales",
            func = function( state )
                state.kleiner:ManipulateBoneScale( 0, Vector( 0, -1, 0 / 0 ) )
                local scale = state.kleiner:GetManipulateBoneScale( 0 )

                expect( scale.x ).to.equal( 0 )
                expect( scale.y ).to.equal( -1 )
                expect( scale.z ).to.beNaN()
            end
        },

        {
            name = "Does nothing to an entity without a model",
            func = function( state )
                local modelless = state.addEntity( "info_target" )
                modelless:ManipulateBoneScale( 0, Vector( 2, 2, 2 ) )
                expect( modelless:GetManipulateBoneScale( 0 ) ).to.equal( Vector( 1, 1, 1 ) )
            end
        },

        {
            name = "Still applies on the server when networking is disabled",
            func = function( state )
                state.kleiner:ManipulateBoneScale( state.headBone, Vector( 2, 3, 4 ), false )
                expect( state.kleiner:GetManipulateBoneScale( state.headBone ) ).to.equal( Vector( 2, 3, 4 ) )
            end
        },

        {
            name = "Errors when only given a bone",
            func = function( state )
                local subject = function()
                    state.kleiner:ManipulateBoneScale( 0 )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'ManipulateBoneScale' (Vector expected, got no value)" )
            end
        }
    }
} )
