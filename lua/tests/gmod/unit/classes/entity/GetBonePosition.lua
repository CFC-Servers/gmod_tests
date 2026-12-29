--- @type GLuaTest_TestGroup
return WithBoneTools( {
    groupName = "Entity:GetBonePosition",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetBonePosition ).to.beA( "function" )
            end
        },

        {
            name = "Returns the position and angles of a bone in the world",
            func = function( state )
                local pos, ang = state.ent:GetBonePosition( state.headBone )
                local matrix = state.ent:GetBoneMatrix( state.headBone )

                expect( pos ).to.equal( matrix:GetTranslation() )
                expect( ang:IsEqualTol( matrix:GetAngles(), 0.01 ) ).to.beTrue()
                expect( pos.z ).to.beGreaterThan( 60 )
            end
        },

        {
            name = "Returns the old position for 0.1 seconds after the entity moves (before 2026.12.11)",
            when = VERSION < 261211,
            async = true,
            coroutine = true,
            func = function( state )
                local before = state.ent:GetBonePosition( state.headBone )
                state.ent:SetPos( Vector( 100, 0, 0 ) )

                WaitForTicks( 3 )
                local cached = state.ent:GetBonePosition( state.headBone )
                expect( cached:Distance( before ) ).to.aboutEqual( 0, 0.01 )

                WaitForTicks( 10 )
                local after = state.ent:GetBonePosition( state.headBone )
                expect( after:Distance( before + Vector( 100, 0, 0 ) ) ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Returns the new position in the tick the entity moves (since 2026.12.11)",
            when = VERSION >= 261211,
            func = function( state )
                local before = state.ent:GetBonePosition( state.headBone )
                state.ent:SetPos( Vector( 100, 0, 0 ) )

                local after = state.ent:GetBonePosition( state.headBone )
                expect( after:Distance( before + Vector( 100, 0, 0 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Returns nil for a bone that doesn't exist",
            func = function( state )
                local pos, ang = state.ent:GetBonePosition( state.ent:GetBoneCount() )
                expect( pos ).to.beNil()
                expect( ang ).to.beNil()
            end
        },

        {
            name = "Returns nil for an entity without a model",
            func = function( state )
                local pos = state.modelless:GetBonePosition( 0 )
                expect( pos ).to.beNil()
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.ent:GetBonePosition()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GetBonePosition' (number expected, got no value)" )
            end
        }
    }
} )
