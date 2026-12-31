return WithDamageTools( {
    groupName = "Entity:SetVelocity",

    beforeEach = function( state )
        -- Dead bots respawn after 2 seconds, and kill anyone who is on the spawn point
        hook.Add( "PlayerDeathThink", "GmodTests_Setup", function()
            return false
        end )

        state.victim:Spawn()

        state.lift = function()
            state.victim:SetPos( state.victim:GetPos() + Vector( 0, 0, 60 ) )
        end
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = assert( FindMetaTable( "Entity" ) )
                expect( meta.SetVelocity ).to.beA( "function" )
            end
        },

        {
            name = "Does not change a player's velocity until they next move",
            async = true,
            coroutine = true,
            func = function( state )
                WaitForTicks( 5 )

                state.lift()
                state.victim:SetVelocity( Vector( 100, 0, 0 ) )

                expect( state.victim:GetVelocity() ).to.equal( Vector( 0, 0, 0 ) )
                expect( state.victim:GetBaseVelocity() ).to.equal( Vector( 100, 0, 0 ) )

                WaitForTicks( 2 )
                expect( state.victim:GetVelocity().x ).to.aboutEqual( 100, 1 )
                expect( state.victim:GetBaseVelocity() ).to.equal( Vector( 0, 0, 0 ) )

                done()
            end
        },

        {
            name = "Adds to the velocity a player already has",
            async = true,
            coroutine = true,
            func = function( state )
                WaitForTicks( 5 )

                state.lift()
                state.victim:SetLocalVelocity( Vector( 50, 0, 0 ) )
                state.victim:SetVelocity( Vector( 100, 0, 0 ) )

                WaitForTicks( 2 )
                expect( state.victim:GetVelocity().x ).to.aboutEqual( 150, 1 )

                done()
            end
        },

        {
            name = "Replaces an earlier call from the same tick instead of adding to it",
            async = true,
            coroutine = true,
            func = function( state )
                WaitForTicks( 5 )

                state.lift()
                state.victim:SetVelocity( Vector( 100, 0, 0 ) )
                state.victim:SetVelocity( Vector( 0, 100, 0 ) )

                WaitForTicks( 2 )
                expect( state.victim:GetVelocity().x ).to.aboutEqual( 0, 1 )
                expect( state.victim:GetVelocity().y ).to.aboutEqual( 100, 1 )

                done()
            end
        },

        {
            name = "Replaces an earlier call from the same tick on a flying entity too",
            async = true,
            coroutine = true,
            func = function( state )
                local flying = state.addEntity( "info_target", "models/props_c17/oildrum001.mdl" )
                flying:SetMoveType( MOVETYPE_FLY )

                flying:SetVelocity( Vector( 100, 0, 0 ) )
                flying:SetVelocity( Vector( 100, 0, 0 ) )

                WaitForTicks( 3 )
                expect( flying:GetVelocity().x ).to.aboutEqual( 100, 2 )

                flying:SetVelocity( Vector( 100, 0, 0 ) )

                WaitForTicks( 3 )
                expect( flying:GetVelocity().x ).to.aboutEqual( 200, 4 )

                done()
            end
        },

        {
            name = "Still applies when the player respawns before they next move",
            async = true,
            coroutine = true,
            func = function( state )
                WaitForTicks( 5 )

                state.victim:SetVelocity( Vector( 100, 0, 0 ) )
                state.victim:Spawn()
                state.lift()

                WaitForTicks( 2 )
                expect( state.victim:GetVelocity().x ).to.aboutEqual( 100, 1 )

                done()
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.victim:SetVelocity()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetVelocity' (Vector expected, got no value)" )
            end
        }
    }
} )
