--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:FollowBone",

    beforeEach = function( state )
        state.parent = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl", { origin = "100 0 1000" } )
        state.headBone = state.parent:LookupBone( "ValveBiped.Bip01_Head1" )

        state.child = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "150 0 1000" } )
        state.child:GetPhysicsObject():EnableMotion( false )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.FollowBone ).to.beA( "function" )
            end
        },

        {
            name = "Parents the entity to the bone",
            func = function( state )
                state.child:FollowBone( state.parent, state.headBone )

                expect( state.child:GetParent() ).to.equal( state.parent )
                expect( state.child:GetParentAttachment() ).to.equal( state.headBone )
                expect( state.child:IsEffectActive( EF_FOLLOWBONE ) ).to.beTrue()
            end
        },

        {
            name = "Moves the entity, unlike SetParent",
            func = function( state )
                local before = state.child:GetPos()
                state.child:FollowBone( state.parent, state.headBone )

                expect( state.child:GetPos():Distance( before ) ).to.beGreaterThan( 10 )
            end
        },

        {
            name = "Moves the entity because its offset is from the attachment with the same number",
            func = function( state )
                state.child:SetParent( state.parent, state.headBone )
                local attachmentOffset = state.child:GetLocalPos()
                state.child:SetParent( nil )

                state.child:FollowBone( state.parent, state.headBone )
                local boneOffset = state.child:GetLocalPos()
                expect( boneOffset:Distance( attachmentOffset ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Measures its offset from the parent's origin when there's no attachment with the same number",
            func = function( state )
                local bone = #state.parent:GetAttachments() + 5
                state.child:FollowBone( state.parent, bone )

                local offset = state.child:GetLocalPos()
                expect( offset:Distance( Vector( 50, 0, 0 ) ) ).to.aboutEqual( 0, 0.01 )
                expect( state.child:GetPos():Distance( Vector( 150, 0, 1000 ) ) ).to.beGreaterThan( 5 )
            end
        },

        {
            name = "Makes the position and angles relative to the bone",
            func = function( state )
                state.child:FollowBone( state.parent, state.headBone )
                state.child:SetLocalPos( Vector( 0, 0, 0 ) )
                state.child:SetLocalAngles( Angle( 0, 0, 0 ) )

                local headPos, headAng = state.parent:GetBonePosition( state.headBone )
                expect( state.child:GetPos():Distance( headPos ) ).to.aboutEqual( 0, 0.01 )
                expect( state.child:GetAngles():IsEqualTol( headAng, 0.01 ) ).to.beTrue()
            end
        },

        {
            name = "Follows the bone when the parent moves",
            async = true,
            coroutine = true,
            func = function( state )
                state.child:FollowBone( state.parent, state.headBone )
                state.child:SetLocalPos( Vector( 0, 0, 0 ) )

                WaitForTicks( 10 )
                state.parent:SetPos( Vector( 300, 0, 1000 ) )

                WaitForTicks( 10 )
                local headPos = state.parent:GetBonePosition( state.headBone )
                expect( headPos.x ).to.beGreaterThan( 290 )
                expect( state.child:GetPos():Distance( headPos ) ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Stops following when given nil or nothing",
            func = function( state )
                state.child:FollowBone( state.parent, state.headBone )
                state.child:FollowBone( nil, 0 )

                expect( state.child:GetParent() ).to.equal( NULL )
                expect( state.child:IsEffectActive( EF_FOLLOWBONE ) ).to.beFalse()

                state.child:FollowBone( state.parent, state.headBone )
                state.child:FollowBone()

                expect( state.child:GetParent() ).to.equal( NULL )
                expect( state.child:IsEffectActive( EF_FOLLOWBONE ) ).to.beFalse()
            end
        },

        {
            name = "Accepts a bone the parent doesn't have",
            func = function( state )
                state.child:FollowBone( state.parent, 200 )

                expect( state.child:GetParent() ).to.equal( state.parent )
                expect( state.child:GetPos():Distance( Vector( 150, 0, 1000 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Errors when given a parent without a bone",
            func = function( state )
                local subject = function()
                    state.child:FollowBone( state.parent )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'FollowBone' (number expected, got no value)" )
            end
        }
    }
} )
