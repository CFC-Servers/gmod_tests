return WithDamageTools( {
    groupName = "GM:OnNPCKilled",

    beforeEach = function( state )
        state.npc = state.addEntity( "npc_citizen" )
    end,

    cases = {
        {
            name = "Runs with the NPC, the attacker and the inflictor",
            func = function( state )
                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl" )
                local hookNPC, hookAttacker, hookInflictor

                hook.Add( "OnNPCKilled", "GmodTests", function( npc, attacker, inflictor )
                    hookNPC = npc
                    hookAttacker = attacker
                    hookInflictor = inflictor
                end )

                state.npc:TakeDamage( 150, state.attacker, crate )

                expect( hookNPC ).to.equal( state.npc )
                expect( hookAttacker ).to.equal( state.attacker )
                expect( hookInflictor ).to.equal( crate )
            end
        },

        {
            name = "Runs between EntityTakeDamage and PostEntityTakeDamage",
            func = function( state )
                local calls = state.recordHooks( { "PostEntityTakeDamage", "OnNPCKilled", "EntityTakeDamage" } )

                state.npc:TakeDamage( 150, state.attacker )
                expect( calls ).to.deepEqual( { "EntityTakeDamage", "OnNPCKilled", "PostEntityTakeDamage" } )
            end
        },

        {
            name = "Does not run when the NPC survives",
            func = function( state )
                local calls = state.recordHooks( { "OnNPCKilled" } )

                state.npc:TakeDamage( 1, state.attacker )
                expect( calls ).to.deepEqual( {} )
            end
        }
    }
} )
