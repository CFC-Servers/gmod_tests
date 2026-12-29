--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:ManipulateBonePosition",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.ManipulateBonePosition ).to.beA( "function" )
            end
        },

        {
            name = "Moves the bone by the length of the offset",
            async = true,
            coroutine = true,
            func = function( state )
                local before = state.ent:GetBonePosition( state.headBone )
                state.ent:ManipulateBonePosition( state.headBone, Vector( 10, 0, 0 ) )

                WaitForTicks( 10 )
                local after = state.ent:GetBonePosition( state.headBone )
                expect( after:Distance( before ) ).to.aboutEqual( 10, 0.01 )

                done()
            end
        },

        {
            name = "Does not move the bone until its position is recalculated 0.1 seconds later",
            async = true,
            coroutine = true,
            func = function( state )
                local before = state.ent:GetBonePosition( state.headBone )
                state.ent:ManipulateBonePosition( state.headBone, Vector( 10, 0, 0 ) )

                WaitForTicks( 3 )
                local after = state.ent:GetBonePosition( state.headBone )
                expect( after:Distance( before ) ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Moves the bones that are attached to it",
            async = true,
            coroutine = true,
            func = function( state )
                local ent = state.ent
                local neck = ent:GetBoneParent( state.headBone )
                local before = ent:GetBonePosition( state.headBone )
                ent:ManipulateBonePosition( neck, Vector( 10, 0, 0 ) )

                WaitForTicks( 10 )
                local after = ent:GetBonePosition( state.headBone )
                expect( after:Distance( before ) ).to.aboutEqual( 10, 0.01 )

                done()
            end
        },

        {
            name = "Shortens offsets to a length of 128",
            func = function( state )
                state.ent:ManipulateBonePosition( 0, Vector( 128, 0, 0 ) )
                expect( state.ent:GetManipulateBonePosition( 0 ) ).to.equal( Vector( 128, 0, 0 ) )

                state.ent:ManipulateBonePosition( 0, Vector( 0, -500, 0 ) )
                local tooLong = state.ent:GetManipulateBonePosition( 0 )
                expect( tooLong:Distance( Vector( 0, -128, 0 ) ) ).to.aboutEqual( 0, 0.01 )

                state.ent:ManipulateBonePosition( 0, Vector( 100, 100, 0 ) )
                local diagonal = state.ent:GetManipulateBonePosition( 0 )
                expect( diagonal:Length() ).to.aboutEqual( 128, 0.01 )
                expect( diagonal.x ).to.aboutEqual( diagonal.y, 0.01 )
            end
        },

        {
            name = "Does nothing to an entity without a model",
            func = function( state )
                state.modelless:ManipulateBonePosition( 0, Vector( 1, 2, 3 ) )
                expect( state.modelless:GetManipulateBonePosition( 0 ) ).to.equal( Vector( 0, 0, 0 ) )
            end
        },

        {
            name = "Still applies on the server when networking is disabled",
            func = function( state )
                state.ent:ManipulateBonePosition( state.headBone, Vector( 1, 2, 3 ), false )
                expect( state.ent:GetManipulateBonePosition( state.headBone ) ).to.equal( Vector( 1, 2, 3 ) )
            end
        },

        {
            name = "Errors when only given a bone",
            func = function( state )
                local subject = function()
                    state.ent:ManipulateBonePosition( 0 )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'ManipulateBonePosition' (Vector expected, got no value)" )
            end
        }
    }
} )
