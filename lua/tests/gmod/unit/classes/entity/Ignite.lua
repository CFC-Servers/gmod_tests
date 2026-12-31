--- @type GLuaTest_TestGroup
return WithBotTestTools( WithEntityTools( {
    groupName = "Entity:Ignite",

    beforeEach = function( state )
        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
        state.oilDrum:GetPhysicsObject():EnableMotion( false )

        state.addCrate = function( origin )
            local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl", { origin = origin } )
            crate:GetPhysicsObject():EnableMotion( false )

            return crate
        end
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.Ignite ).to.beA( "function" )
            end
        },

        {
            name = "Sets the entity on fire right away and returns nothing",
            func = function( state )
                local returnCount = select( "#", state.oilDrum:Ignite( 5 ) )
                expect( returnCount ).to.equal( 0 )
                expect( state.oilDrum:IsOnFire() ).to.beTrue()

                local flame = state.oilDrum:GetChildren()[1]
                expect( flame:GetClass() ).to.equal( "entityflame" )
            end
        },

        {
            name = "Hurts the entity with DMG_BURN from the flame",
            async = true,
            coroutine = true,
            func = function( state )
                local crate = state.addCrate( "200 0 1000" )

                WaitForTicks( 2 )

                local attackerClass, damageType
                hook.Add( "EntityTakeDamage", "gmod_tests", function( ent, damageInfo )
                    if ent ~= crate then return end

                    attackerClass = damageInfo:GetAttacker():GetClass()
                    damageType = damageInfo:GetDamageType()
                end )

                crate:Ignite( 5 )

                WaitForTicks( 40 )
                expect( crate:Health() ).to.beLessThan( 30 )
                expect( attackerClass ).to.equal( "entityflame" )
                expect( bit.band( damageType, DMG_BURN ) ).to.equal( DMG_BURN )

                done()
            end
        },

        {
            name = "Burns for longer than the given length, even when it's 0",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:Ignite( 0 )

                WaitForTicks( 25 )
                expect( state.oilDrum:IsOnFire() ).to.beTrue()

                WaitForTicks( 40 )
                expect( state.oilDrum:IsOnFire() ).to.beFalse()

                done()
            end
        },

        {
            name = "Does not hurt a prop while it burns for longer than the given length",
            async = true,
            coroutine = true,
            func = function( state )
                local crate = state.addCrate( "200 0 1000" )

                WaitForTicks( 2 )
                crate:Ignite( 0.5 )

                WaitForTicks( 50 )
                local health = crate:Health()
                expect( health ).to.beLessThan( 30 )
                expect( crate:IsOnFire() ).to.beTrue()

                WaitForTicks( 50 )
                expect( crate:Health() ).to.equal( health )
                expect( crate:IsOnFire() ).to.beFalse()

                done()
            end
        },

        {
            name = "Stops burning players and NPCs soon after the given length",
            async = true,
            coroutine = true,
            func = function( state )
                state.bot = state.addBot()
                state.bot:Spawn()

                local citizen = state.addEntity( "npc_citizen", nil, { origin = "0 500 1000" } )
                citizen:SetMoveType( MOVETYPE_NONE )

                WaitForTicks( 2 )
                state.bot:Ignite( 0.5 )
                citizen:Ignite( 0.5 )

                WaitForTicks( 30 )
                expect( state.bot:IsOnFire() ).to.beTrue()
                expect( citizen:IsOnFire() ).to.beTrue()

                WaitForTicks( 25 )
                expect( state.bot:IsOnFire() ).to.beFalse()
                expect( citizen:IsOnFire() ).to.beFalse()

                done()
            end,

            cleanup = function( state )
                if IsValid( state.bot ) then state.bot:Spawn() end
            end
        },

        {
            name = "Keeps burning a headcrab after the given length when its health is higher than the length",
            async = true,
            coroutine = true,
            func = function( state )
                hook.Add( "EntityTakeDamage", "gmod_tests", function()
                    return true
                end )

                local healthy = state.addEntity( "npc_headcrab", nil, { origin = "0 500 1000" } )
                healthy:SetMoveType( MOVETYPE_NONE )
                healthy:SetHealth( 2 )
                healthy:Ignite( 1 )

                local weak = state.addEntity( "npc_headcrab", nil, { origin = "0 -500 1000" } )
                weak:SetMoveType( MOVETYPE_NONE )
                weak:SetHealth( 1 )
                weak:Ignite( 1 )

                WaitForTicks( 120 )
                expect( healthy:IsOnFire() ).to.beTrue()
                expect( weak:IsOnFire() ).to.beFalse()

                done()
            end
        },

        {
            name = "Does not burn for longer when it's ignited again",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:Ignite( 0.5 )
                state.oilDrum:Ignite( 10 )

                WaitForTicks( 120 )
                expect( state.oilDrum:IsOnFire() ).to.beFalse()

                done()
            end
        },

        {
            name = "Does not burn npc_zombie for longer when it's ignited again",
            async = true,
            coroutine = true,
            func = function( state )
                local zombie = state.addEntity( "npc_zombie", nil, { origin = "0 500 1000" } )
                zombie:SetMoveType( MOVETYPE_NONE )
                zombie:Ignite( 0.5 )
                zombie:Ignite( 10 )

                WaitForTicks( 120 )
                expect( zombie:IsOnFire() ).to.beFalse()

                done()
            end
        },

        {
            name = "Replaces the remaining time when a player or npc_citizen is ignited again",
            async = true,
            coroutine = true,
            func = function( state )
                state.bot = state.addBot()
                state.bot:Spawn()

                local citizen = state.addEntity( "npc_citizen", nil, { origin = "0 500 1000" } )
                citizen:SetMoveType( MOVETYPE_NONE )

                state.bot:Ignite( 0.5 )
                state.bot:Ignite( 10 )
                citizen:Ignite( 0.5 )
                citizen:Ignite( 10 )

                WaitForTicks( 120 )
                expect( state.bot:IsOnFire() ).to.beTrue()
                expect( citizen:IsOnFire() ).to.beTrue()

                state.bot:Ignite( 0 )
                citizen:Ignite( 0 )

                WaitForTicks( 20 )
                expect( state.bot:IsOnFire() ).to.beFalse()
                expect( citizen:IsOnFire() ).to.beFalse()

                done()
            end,

            cleanup = function( state )
                if IsValid( state.bot ) then state.bot:Spawn() end
            end
        },

        {
            name = "Burns for longer when it's extinguished before it's ignited again",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:Ignite( 0.5 )
                state.oilDrum:Extinguish()
                state.oilDrum:Ignite( 10 )

                WaitForTicks( 120 )
                expect( state.oilDrum:IsOnFire() ).to.beTrue()

                done()
            end
        },

        {
            name = "Only hurts and ignites things within half of the radius",
            async = true,
            coroutine = true,
            func = function( state )
                local near = state.addCrate( "90 0 1000" )
                local far = state.addCrate( "-110 0 1000" )

                WaitForTicks( 2 )
                state.oilDrum:Ignite( 5, 200 )

                WaitForTicks( 60 )
                expect( near:Health() ).to.beLessThan( 30 )
                expect( near:IsOnFire() ).to.beTrue()

                expect( far:Health() ).to.equal( 30 )
                expect( far:IsOnFire() ).to.beFalse()

                done()
            end
        },

        {
            name = "Hurts a player in the radius without setting them on fire",
            async = true,
            coroutine = true,
            func = function( state )
                state.bot = state.addBot()
                state.bot:Spawn()
                state.bot:SetHealth( 100 )
                state.bot:SetMoveType( MOVETYPE_NONE )
                state.bot:SetPos( Vector( 60, 0, 1000 ) )

                WaitForTicks( 2 )
                state.oilDrum:Ignite( 5, 300 )

                WaitForTicks( 60 )
                expect( state.bot:Health() ).to.beLessThan( 100 )
                expect( state.bot:IsOnFire() ).to.beFalse()

                done()
            end,

            cleanup = function( state )
                if IsValid( state.bot ) then state.bot:Spawn() end
            end
        },

        {
            name = "Hurts a metal prop in the radius without setting it on fire",
            async = true,
            coroutine = true,
            func = function( state )
                local metalDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "70 0 1000" } )
                metalDrum:GetPhysicsObject():EnableMotion( false )

                local hitCount = 0
                hook.Add( "EntityTakeDamage", "gmod_tests", function( ent )
                    if ent == metalDrum then hitCount = hitCount + 1 end
                end )

                WaitForTicks( 2 )
                state.oilDrum:Ignite( 5, 300 )

                WaitForTicks( 60 )
                expect( hitCount ).to.beGreaterThan( 0 )
                expect( metalDrum:IsOnFire() ).to.beFalse()

                done()
            end
        },

        {
            name = "Does not hurt things nearby without a radius",
            async = true,
            coroutine = true,
            func = function( state )
                local near = state.addCrate( "70 0 1000" )

                WaitForTicks( 2 )
                state.oilDrum:Ignite( 5 )

                WaitForTicks( 60 )
                expect( near:Health() ).to.equal( 30 )

                done()
            end
        },

        {
            name = "Errors without a length",
            func = function( state )
                local subject = function()
                    state.oilDrum:Ignite()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'Ignite' (number expected, got no value)" )
            end
        }
    }
} ) )
