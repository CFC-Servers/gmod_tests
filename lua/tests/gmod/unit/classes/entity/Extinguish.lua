--- @type GLuaTest_TestGroup
return WithBotTestTools( WithEntityTools( {
    groupName = "Entity:Extinguish",

    beforeEach = function( state )
        state.crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl", { origin = "0 0 1000" } )
        state.crate:GetPhysicsObject():EnableMotion( false )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.Extinguish ).to.beA( "function" )
            end
        },

        {
            name = "Puts out the fire right away and returns nothing",
            func = function( state )
                state.crate:Ignite( 5 )

                local returnCount = select( "#", state.crate:Extinguish() )
                expect( returnCount ).to.equal( 0 )
                expect( state.crate:IsOnFire() ).to.beFalse()
                expect( #state.crate:GetChildren() ).to.equal( 0 )
            end
        },

        {
            name = "Stops the damage",
            async = true,
            coroutine = true,
            func = function( state )
                WaitForTicks( 2 )
                state.crate:Ignite( 5 )

                WaitForTicks( 40 )
                state.crate:Extinguish()

                local healthAfterFire = state.crate:Health()
                expect( healthAfterFire ).to.beLessThan( 30 )

                WaitForTicks( 40 )
                expect( state.crate:Health() ).to.equal( healthAfterFire )

                done()
            end
        },

        {
            name = "Puts out a burning player and stops the damage",
            async = true,
            coroutine = true,
            func = function( state )
                state.bot = state.addBot()
                state.bot:Spawn()
                state.bot:SetHealth( 100 )
                state.bot:SetMoveType( MOVETYPE_NONE )
                state.bot:SetPos( Vector( 0, 300, 1000 ) )

                WaitForTicks( 2 )
                state.bot:Ignite( 5 )

                WaitForTicks( 40 )
                state.bot:Extinguish()
                expect( state.bot:IsOnFire() ).to.beFalse()

                local healthAfterFire = state.bot:Health()
                expect( healthAfterFire ).to.beLessThan( 100 )

                WaitForTicks( 40 )
                expect( state.bot:Health() ).to.equal( healthAfterFire )

                done()
            end,

            cleanup = function( state )
                if not IsValid( state.bot ) then return end

                state.bot:Extinguish()
                state.bot:Spawn()
            end
        },

        {
            name = "Lets the entity be ignited again right away",
            func = function( state )
                state.crate:Ignite( 5 )
                state.crate:Extinguish()
                state.crate:Ignite( 5 )

                expect( state.crate:IsOnFire() ).to.beTrue()
            end
        },

        {
            name = "Does not put out the fire inside of GM:EntityTakeDamage when the flame deals the damage",
            async = true,
            coroutine = true,
            func = function( state )
                WaitForTicks( 2 )

                local extinguishCount = 0
                hook.Add( "EntityTakeDamage", "gmod_tests", function( ent )
                    if ent ~= state.crate then return end

                    ent:Extinguish()
                    extinguishCount = extinguishCount + 1
                end )

                state.crate:Ignite( 5 )

                WaitForTicks( 40 )
                expect( extinguishCount ).to.beGreaterThan( 1 )
                expect( state.crate:IsOnFire() ).to.beTrue()

                done()
            end
        },

        {
            name = "Does nothing to an entity that isn't on fire",
            func = function( state )
                state.crate:Extinguish()
                expect( state.crate:IsOnFire() ).to.beFalse()
            end
        }
    }
} ) )
