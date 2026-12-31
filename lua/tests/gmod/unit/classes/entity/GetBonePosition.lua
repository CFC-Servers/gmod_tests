local function traceToCenter( ent )
    local center = ent:WorldSpaceCenter()

    return util.TraceLine( {
        start = center + Vector( 0, 60, 0 ),
        endpos = center,
        ignoreworld = true
    } ).Entity
end

--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:GetBonePosition",

    beforeEach = function( state )
        state.kleiner = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.headBone = state.kleiner:LookupBone( "ValveBiped.Bip01_Head1" )
    end,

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
                local pos, ang = state.kleiner:GetBonePosition( state.headBone )
                local matrix = state.kleiner:GetBoneMatrix( state.headBone )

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
                local before = state.kleiner:GetBonePosition( state.headBone )
                state.kleiner:SetPos( Vector( 100, 0, 0 ) )

                WaitForTicks( 3 )
                local cached = state.kleiner:GetBonePosition( state.headBone )
                expect( cached:Distance( before ) ).to.aboutEqual( 0, 0.01 )

                WaitForTicks( 10 )
                local after = state.kleiner:GetBonePosition( state.headBone )
                expect( after:Distance( before + Vector( 100, 0, 0 ) ) ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Returns the new position in the tick the entity moves (since 2026.12.11)",
            when = VERSION >= 261211,
            func = function( state )
                local before = state.kleiner:GetBonePosition( state.headBone )
                state.kleiner:SetPos( Vector( 100, 0, 0 ) )

                local after = state.kleiner:GetBonePosition( state.headBone )
                expect( after:Distance( before + Vector( 100, 0, 0 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Returns the spawn position, even if nothing read it before the move (before 2026.12.11)",
            when = VERSION < 261211,
            func = function( state )
                state.kleiner:SetPos( Vector( 100, 0, 0 ) )

                local pos = state.kleiner:GetBonePosition( state.headBone )
                expect( pos.x ).to.beLessThan( 50 )
            end
        },

        {
            name = "Returns the new position when nothing read it before the move (since 2026.12.11)",
            when = VERSION >= 261211,
            func = function( state )
                state.kleiner:SetPos( Vector( 100, 0, 0 ) )

                local pos = state.kleiner:GetBonePosition( state.headBone )
                expect( pos.x ).to.beGreaterThan( 50 )
            end
        },

        {
            name = "Lets line traces miss an entity that just moved (before 2026.12.11)",
            when = VERSION < 261211,
            async = true,
            coroutine = true,
            func = function( state )
                local oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
                oilDrum:GetPhysicsObject():EnableMotion( false )
                expect( traceToCenter( oilDrum ) ).to.equal( oilDrum )

                oilDrum:SetPos( Vector( 500, 0, 1000 ) )
                expect( traceToCenter( oilDrum ) ).to.equal( NULL )

                WaitForTicks( 10 )
                expect( traceToCenter( oilDrum ) ).to.equal( oilDrum )

                done()
            end
        },

        {
            name = "Lets line traces hit an entity that just moved (since 2026.12.11)",
            when = VERSION >= 261211,
            func = function( state )
                local oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
                oilDrum:GetPhysicsObject():EnableMotion( false )
                expect( traceToCenter( oilDrum ) ).to.equal( oilDrum )

                oilDrum:SetPos( Vector( 500, 0, 1000 ) )
                expect( traceToCenter( oilDrum ) ).to.equal( oilDrum )
            end
        },

        {
            name = "Returns the old position for 0.1 seconds after the entity rotates (before 2026.12.11)",
            when = VERSION < 261211,
            async = true,
            coroutine = true,
            func = function( state )
                local before = state.kleiner:GetBonePosition( state.headBone )
                state.kleiner:SetAngles( Angle( 90, 0, 0 ) )

                WaitForTicks( 3 )
                local cached = state.kleiner:GetBonePosition( state.headBone )
                expect( cached:Distance( before ) ).to.aboutEqual( 0, 0.01 )

                WaitForTicks( 10 )
                local after = state.kleiner:GetBonePosition( state.headBone )
                expect( after:Distance( before ) ).to.beGreaterThan( 50 )

                done()
            end
        },

        {
            name = "Returns the new position in the tick the entity rotates (since 2026.12.11)",
            when = VERSION >= 261211,
            func = function( state )
                local before = state.kleiner:GetBonePosition( state.headBone )
                state.kleiner:SetAngles( Angle( 90, 0, 0 ) )

                local after = state.kleiner:GetBonePosition( state.headBone )
                expect( after:Distance( before ) ).to.beGreaterThan( 50 )
            end
        },

        {
            name = "Returns the old position for 0.1 seconds after the entity's parent moves (before 2026.12.11)",
            when = VERSION < 261211,
            async = true,
            coroutine = true,
            func = function( state )
                local parent = state.addEntity( "prop_dynamic", "models/props_c17/oildrum001.mdl" )
                state.kleiner:SetParent( parent )

                local before = state.kleiner:GetBonePosition( state.headBone )
                parent:SetPos( Vector( 100, 0, 0 ) )

                WaitForTicks( 3 )
                local cached = state.kleiner:GetBonePosition( state.headBone )
                expect( cached:Distance( before ) ).to.aboutEqual( 0, 0.01 )

                WaitForTicks( 10 )
                local after = state.kleiner:GetBonePosition( state.headBone )
                expect( after:Distance( before + Vector( 100, 0, 0 ) ) ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Returns the new position in the tick the entity's parent moves (since 2026.12.11)",
            when = VERSION >= 261211,
            func = function( state )
                local parent = state.addEntity( "prop_dynamic", "models/props_c17/oildrum001.mdl" )
                state.kleiner:SetParent( parent )

                local before = state.kleiner:GetBonePosition( state.headBone )
                parent:SetPos( Vector( 100, 0, 0 ) )

                local after = state.kleiner:GetBonePosition( state.headBone )
                expect( after:Distance( before + Vector( 100, 0, 0 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Returns the old position for 0.1 seconds after the model scale changes",
            async = true,
            coroutine = true,
            func = function( state )
                local before = state.kleiner:GetBonePosition( state.headBone )
                state.kleiner:SetModelScale( 2 )

                WaitForTicks( 3 )
                local cached = state.kleiner:GetBonePosition( state.headBone )
                expect( cached:Distance( before ) ).to.aboutEqual( 0, 0.01 )

                WaitForTicks( 10 )
                local after = state.kleiner:GetBonePosition( state.headBone )
                expect( after:Distance( before ) ).to.beGreaterThan( 50 )

                done()
            end
        },

        {
            name = "Returns the old position for 0.1 seconds after the sequence changes",
            async = true,
            coroutine = true,
            func = function( state )
                local before = state.kleiner:GetBonePosition( state.headBone )
                state.kleiner:SetSequence( state.kleiner:LookupSequence( "sit" ) )

                WaitForTicks( 3 )
                local cached = state.kleiner:GetBonePosition( state.headBone )
                expect( cached:Distance( before ) ).to.aboutEqual( 0, 0.01 )

                WaitForTicks( 10 )
                local after = state.kleiner:GetBonePosition( state.headBone )
                expect( after:Distance( before ) ).to.beGreaterThan( 20 )

                done()
            end
        },

        {
            name = "Returns nil for a bone that doesn't exist",
            func = function( state )
                local pos, ang = state.kleiner:GetBonePosition( state.kleiner:GetBoneCount() )
                expect( pos ).to.beNil()
                expect( ang ).to.beNil()
            end
        },

        {
            name = "Returns nil for an entity without a model",
            func = function( state )
                local modelless = state.addEntity( "info_target" )
                local pos = modelless:GetBonePosition( 0 )
                expect( pos ).to.beNil()
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.kleiner:GetBonePosition()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GetBonePosition' (number expected, got no value)" )
            end
        }
    }
} )
