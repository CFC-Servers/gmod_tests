--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:GetAttachment",

    beforeEach = function( state )
        state.kleiner = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.headBone = state.kleiner:LookupBone( "ValveBiped.Bip01_Head1" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetAttachment ).to.beA( "function" )
            end
        },

        {
            name = "Returns the position, angles and bone of an attachment",
            func = function( state )
                local eyes = state.kleiner:GetAttachment( 1 )
                local headPos = state.kleiner:GetBonePosition( state.headBone )

                expect( eyes.Bone ).to.equal( state.headBone )
                expect( eyes.Ang ).to.beA( "Angle" )
                expect( eyes.Pos:Distance( headPos ) ).to.beBetween( 1, 10 )
            end
        },

        {
            name = "Returns the old position for 0.1 seconds after the entity moves (before 2026.12.11)",
            when = VERSION < 261211,
            async = true,
            coroutine = true,
            func = function( state )
                local before = state.kleiner:GetAttachment( 1 ).Pos
                state.kleiner:SetPos( Vector( 100, 0, 0 ) )

                WaitForTicks( 3 )
                local cached = state.kleiner:GetAttachment( 1 ).Pos
                expect( cached:Distance( before ) ).to.aboutEqual( 0, 0.01 )

                WaitForTicks( 10 )
                local after = state.kleiner:GetAttachment( 1 ).Pos
                expect( after:Distance( before + Vector( 100, 0, 0 ) ) ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Returns the new position in the tick the entity moves (since 2026.12.11)",
            when = VERSION >= 261211,
            func = function( state )
                local before = state.kleiner:GetAttachment( 1 ).Pos
                state.kleiner:SetPos( Vector( 100, 0, 0 ) )

                local after = state.kleiner:GetAttachment( 1 ).Pos
                expect( after:Distance( before + Vector( 100, 0, 0 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Follows a manipulated bone",
            async = true,
            coroutine = true,
            func = function( state )
                local before = state.kleiner:GetAttachment( 1 ).Pos
                state.kleiner:ManipulateBonePosition( state.headBone, Vector( 10, 0, 0 ) )

                WaitForTicks( 10 )
                local after = state.kleiner:GetAttachment( 1 ).Pos
                expect( after:Distance( before ) ).to.aboutEqual( 10, 0.01 )

                done()
            end
        },

        {
            name = "Returns nil for an attachment that doesn't exist",
            func = function( state )
                local zero = state.kleiner:GetAttachment( 0 )
                expect( zero ).to.beNil()

                local pastEnd = state.kleiner:GetAttachment( #state.kleiner:GetAttachments() + 1 )
                expect( pastEnd ).to.beNil()
            end
        },

        {
            name = "Returns nil for an entity without a model",
            func = function( state )
                local modelless = state.addEntity( "info_target" )
                local attachment = modelless:GetAttachment( 1 )
                expect( attachment ).to.beNil()
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.kleiner:GetAttachment()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GetAttachment' (number expected, got no value)" )
            end
        }
    }
} )
