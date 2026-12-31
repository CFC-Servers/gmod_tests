--- @type GLuaTest_TestGroup
return WithDamageTools( {
    groupName = "Entity:SetPhysicsAttacker",

    beforeEach = function( state )
        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = assert( FindMetaTable( "Entity" ) )
                expect( meta.SetPhysicsAttacker ).to.beA( "function" )
            end
        },

        {
            name = "Changes the physics attacker and returns nothing",
            func = function( state )
                expect( state.oilDrum:GetPhysicsAttacker() ).to.equal( NULL )

                local returnCount = select( "#", state.oilDrum:SetPhysicsAttacker( state.attacker ) )
                expect( returnCount ).to.equal( 0 )
                expect( state.oilDrum:GetPhysicsAttacker() ).to.equal( state.attacker )
            end
        },

        {
            name = "Makes the player the attacker when the entity hits someone",
            async = true,
            coroutine = true,
            func = function( state )
                local hitAttacker, hitInflictor
                hook.Add( "EntityTakeDamage", "gmod_tests", function( ent, damageInfo )
                    if ent ~= state.victim or hitAttacker then return end

                    hitAttacker = damageInfo:GetAttacker()
                    hitInflictor = damageInfo:GetInflictor()
                end )

                state.oilDrum:SetPos( state.victim:GetPos() + Vector( -200, 0, 10 ) )
                state.oilDrum:SetPhysicsAttacker( state.attacker )

                local physObj = state.oilDrum:GetPhysicsObject()
                physObj:SetMass( 200 )
                physObj:EnableGravity( false )
                physObj:SetVelocity( Vector( 1500, 0, 0 ) )

                WaitForTicks( 25 )
                expect( hitAttacker ).to.equal( state.attacker )
                expect( hitInflictor ).to.equal( state.oilDrum )

                done()
            end
        },

        {
            name = "Always sets the time limit to 5 seconds",
            func = function( state )
                for _, timeLimit in ipairs( { 0.1, 2, 10 } ) do
                    state.oilDrum:SetPhysicsAttacker( state.attacker, timeLimit )

                    local remaining = state.oilDrum:GetInternalVariable( "m_flLastPhysicsInfluenceTime" )
                    expect( remaining ).to.aboutEqual( 5, 0.01 )
                end
            end
        },

        {
            name = "Adds the time limit of GetPhysicsAttacker, which is 1 second by default",
            func = function( state )
                state.oilDrum:SetPhysicsAttacker( state.attacker )

                state.oilDrum:SetSaveValue( "m_flLastPhysicsInfluenceTime", -0.5 )
                expect( state.oilDrum:GetPhysicsAttacker( 0 ) ).to.equal( NULL )
                expect( state.oilDrum:GetPhysicsAttacker() ).to.equal( state.attacker )

                state.oilDrum:SetSaveValue( "m_flLastPhysicsInfluenceTime", -1.5 )
                expect( state.oilDrum:GetPhysicsAttacker() ).to.equal( NULL )
            end
        },

        {
            name = "Still has the attacker after a short time limit",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:SetPhysicsAttacker( state.attacker, 0.1 )

                WaitForTicks( 100 )
                expect( state.oilDrum:GetPhysicsAttacker( 0 ) ).to.equal( state.attacker )

                done()
            end
        },

        {
            name = "Clears the physics attacker when given an entity that isn't a player",
            func = function( state )
                state.oilDrum:SetPhysicsAttacker( state.attacker )
                state.oilDrum:SetPhysicsAttacker( state.oilDrum )

                expect( state.oilDrum:GetPhysicsAttacker() ).to.equal( NULL )
            end
        },

        {
            name = "Does nothing on an NPC",
            func = function( state )
                local kleiner = state.addEntity( "npc_kleiner" )
                kleiner:SetPhysicsAttacker( state.attacker )

                expect( kleiner:GetPhysicsAttacker() ).to.equal( NULL )
            end
        },

        {
            name = "Errors when given a NULL entity",
            func = function( state )
                local subject = function()
                    state.oilDrum:SetPhysicsAttacker( NULL )
                end

                expect( subject ).to.errWith( "Tried to use a NULL entity!" )
            end
        }
    }
} )
