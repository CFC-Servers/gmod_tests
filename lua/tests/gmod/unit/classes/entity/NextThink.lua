--- @type GLuaTest_TestGroup
return WithBotTestTools( WithEntityTools( {
    groupName = "Entity:NextThink",

    beforeAll = function()
        scripted_ents.Register( {
            Type = "anim",
            Base = "base_anim",

            Initialize = function( self )
                self.thinkCount = 0
            end,

            Think = function( self )
                self.thinkCount = self.thinkCount + 1
                self.lastThink = CurTime()

                if self.thinkEveryTick then self:NextThink( CurTime() ) end

                return self.thinkResult
            end
        }, "gmod_tests_next_think" )

        weapons.Register( {
            Base = "weapon_base",

            Think = function( self )
                self.thinkCount = ( self.thinkCount or 0 ) + 1
                self:NextThink( CurTime() + 5 )

                return true
            end
        }, "gmod_tests_next_think_weapon" )
    end,

    beforeEach = function( state )
        state.thinker = state.addEntity( "gmod_tests_next_think", "models/props_c17/oildrum001.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.NextThink ).to.beA( "function" )
            end
        },

        {
            name = "Returns nothing",
            func = function( state )
                local returnCount = select( "#", state.thinker:NextThink( CurTime() ) )
                expect( returnCount ).to.equal( 0 )
            end
        },

        {
            name = "Decides when ENT:Think runs next when it's called from outside",
            async = true,
            coroutine = true,
            func = function( state )
                local calledAt = CurTime()
                state.thinker:NextThink( calledAt + 0.3 )

                WaitForTicks( 15 )
                expect( state.thinker.thinkCount ).to.equal( 0 )

                WaitForTicks( 10 )
                expect( state.thinker.thinkCount ).to.equal( 1 )
                expect( state.thinker.lastThink ).to.aboutEqual( calledAt + 0.3, 0.031 )

                done()
            end
        },

        {
            name = "Runs ENT:Think every tick when it sets the current time and returns true",
            async = true,
            coroutine = true,
            func = function( state )
                state.thinker.thinkEveryTick = true
                state.thinker.thinkResult = true
                state.thinker:NextThink( CurTime() )

                WaitForTicks( 20 )
                expect( state.thinker.thinkCount ).to.beGreaterThan( 15 )

                done()
            end
        },

        {
            name = "Is ignored inside of ENT:Think when it doesn't return true",
            async = true,
            coroutine = true,
            func = function( state )
                state.thinker.thinkEveryTick = true
                state.thinker:NextThink( CurTime() )

                WaitForTicks( 20 )
                expect( state.thinker.thinkCount ).to.beBetween( 1, 3 )

                done()
            end
        },

        {
            name = "Is needed for ENT:Think to ever run again when it returns true",
            async = true,
            coroutine = true,
            func = function( state )
                state.thinker.thinkResult = true
                state.thinker:NextThink( CurTime() )

                WaitForTicks( 60 )
                expect( state.thinker.thinkCount ).to.equal( 1 )

                state.thinker:NextThink( CurTime() )

                WaitForTicks( 3 )
                expect( state.thinker.thinkCount ).to.equal( 2 )

                done()
            end
        },

        {
            name = "Stops ENT:Think from running for -1 and 0 until it's called again",
            async = true,
            coroutine = true,
            func = function( state )
                local neverThinks = state.addEntity( "gmod_tests_next_think", "models/props_c17/oildrum001.mdl" )
                neverThinks:NextThink( 0 )
                state.thinker:NextThink( -1 )

                WaitForTicks( 40 )
                expect( neverThinks.thinkCount ).to.equal( 0 )
                expect( state.thinker.thinkCount ).to.equal( 0 )

                neverThinks:NextThink( CurTime() )
                state.thinker:NextThink( CurTime() )

                WaitForTicks( 3 )
                expect( neverThinks.thinkCount ).to.beGreaterThan( 0 )
                expect( state.thinker.thinkCount ).to.beGreaterThan( 0 )

                done()
            end
        },

        {
            name = "Runs ENT:Think on the next tick for a time that already passed",
            async = true,
            coroutine = true,
            func = function( state )
                WaitForTicks( 2 )
                state.thinker:NextThink( CurTime() / 2 )

                WaitForTicks( 2 )
                expect( state.thinker.thinkCount ).to.equal( 1 )

                done()
            end
        },

        {
            name = "Does not delay the Think function of a weapon that a player holds",
            async = true,
            coroutine = true,
            func = function( state )
                state.bot = state.addBot()
                state.bot:Spawn()

                local weapon = state.bot:Give( "gmod_tests_next_think_weapon" )
                state.bot:SelectWeapon( "gmod_tests_next_think_weapon" )

                WaitForTicks( 40 )
                local countAfterDeploy = weapon.thinkCount
                expect( countAfterDeploy ).to.beGreaterThan( 0 )

                WaitForTicks( 20 )
                expect( weapon.thinkCount - countAfterDeploy ).to.beGreaterThan( 15 )

                done()
            end,

            cleanup = function( state )
                if IsValid( state.bot ) then state.bot:StripWeapon( "gmod_tests_next_think_weapon" ) end
            end
        },

        {
            name = "Errors without a time",
            func = function( state )
                local subject = function()
                    state.thinker:NextThink()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'NextThink' (number expected, got no value)" )
            end
        }
    }
} ) )
