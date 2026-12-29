--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:GetBoneMatrix",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetBoneMatrix ).to.beA( "function" )
            end
        },

        {
            name = "Returns the transform of a bone in the world",
            func = function( state )
                local matrix = state.ent:GetBoneMatrix( state.headBone )
                local pos = state.ent:GetBonePosition( state.headBone )

                expect( matrix ).to.beA( "VMatrix" )
                expect( matrix:GetTranslation() ).to.equal( pos )
                expect( matrix:GetScale():Distance( Vector( 1, 1, 1 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Returns a copy, so changing it doesn't move the bone",
            func = function( state )
                local matrix = state.ent:GetBoneMatrix( state.headBone )
                local before = matrix:GetTranslation()
                matrix:SetTranslation( Vector( 1, 2, 3 ) )

                local after = state.ent:GetBoneMatrix( state.headBone ):GetTranslation()
                expect( after ).to.equal( before )
            end
        },

        {
            name = "Returns the old transform for 0.1 seconds after the entity moves (before 2026.12.11)",
            when = VERSION < 261211,
            async = true,
            coroutine = true,
            func = function( state )
                local before = state.ent:GetBoneMatrix( 0 ):GetTranslation()
                state.ent:SetPos( Vector( 100, 0, 0 ) )

                WaitForTicks( 3 )
                local cached = state.ent:GetBoneMatrix( 0 ):GetTranslation()
                expect( cached:Distance( before ) ).to.aboutEqual( 0, 0.01 )

                WaitForTicks( 10 )
                local after = state.ent:GetBoneMatrix( 0 ):GetTranslation()
                expect( after:Distance( before + Vector( 100, 0, 0 ) ) ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Returns the new transform in the tick the entity moves (since 2026.12.11)",
            when = VERSION >= 261211,
            func = function( state )
                local before = state.ent:GetBoneMatrix( 0 ):GetTranslation()
                state.ent:SetPos( Vector( 100, 0, 0 ) )

                local after = state.ent:GetBoneMatrix( 0 ):GetTranslation()
                expect( after:Distance( before + Vector( 100, 0, 0 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Returns nil for a bone that doesn't exist",
            func = function( state )
                local pastEnd = state.ent:GetBoneMatrix( state.ent:GetBoneCount() )
                expect( pastEnd ).to.beNil()
            end
        },

        {
            name = "Returns nil for an entity without a model",
            func = function( state )
                local matrix = state.modelless:GetBoneMatrix( 0 )
                expect( matrix ).to.beNil()
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.ent:GetBoneMatrix()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GetBoneMatrix' (number expected, got no value)" )
            end
        }
    }
} )
