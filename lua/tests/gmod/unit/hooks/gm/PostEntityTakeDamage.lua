return WithDamageTools( {
    groupName = "GM:PostEntityTakeDamage",

    beforeEach = function( state )
        hook.Add( "PostEntityTakeDamage", "GmodTests_Setup", function( ent, damageInfo, wasDamageTaken )
            state.hookEntity = ent
            state.hookDamage = damageInfo:GetDamage()
            state.hookHealth = ent:Health()
            state.wasDamageTaken = wasDamageTaken
        end )
    end,

    cases = {
        {
            name = "Runs after the entity has lost health",
            func = function( state )
                state.victim:TakeDamageInfo( state.makeDamage( 10 ) )

                expect( state.hookEntity ).to.equal( state.victim )
                expect( state.hookDamage ).to.equal( 10 )
                expect( state.hookHealth ).to.equal( 90 )
                expect( state.wasDamageTaken ).to.beTrue()
            end
        },

        {
            name = "Includes changes made in EntityTakeDamage",
            func = function( state )
                hook.Add( "EntityTakeDamage", "GmodTests", function( _, damageInfo )
                    damageInfo:ScaleDamage( 2 )
                end )

                state.victim:TakeDamageInfo( state.makeDamage( 10 ) )
                expect( state.hookDamage ).to.equal( 20 )
            end
        },

        {
            name = "Reports the damage from before armor absorbed any",
            func = function( state )
                state.victim:SetArmor( 100 )

                state.victim:TakeDamageInfo( state.makeDamage( 50 ) )

                expect( state.hookHealth ).to.equal( 90 )
                expect( state.hookDamage ).to.equal( 50 )
            end
        },

        {
            name = "Says no damage was taken when god mode blocks it",
            func = function( state )
                state.victim:GodEnable()

                state.victim:TakeDamageInfo( state.makeDamage( 10 ) )
                expect( state.wasDamageTaken ).to.beFalse()
            end
        },

        {
            name = "Says no damage was taken when PlayerShouldTakeDamage blocks it",
            func = function( state )
                hook.Add( "PlayerShouldTakeDamage", "GmodTests", function()
                    return false
                end )

                state.victim:TakeDamageInfo( state.makeDamage( 10 ) )
                expect( state.wasDamageTaken ).to.beFalse()
            end
        },

        {
            name = "Says no damage was taken for zero damage",
            func = function( state )
                state.victim:TakeDamageInfo( state.makeDamage( 0 ) )
                expect( state.wasDamageTaken ).to.beFalse()
            end
        },

        {
            name = "Says no damage was taken when a player is hurt without an attacker",
            func = function( state )
                local damageInfo = DamageInfo()
                damageInfo:SetDamage( 10 )

                state.victim:TakeDamageInfo( damageInfo )

                expect( state.hookHealth ).to.equal( 90 )
                expect( state.wasDamageTaken ).to.beFalse()
            end
        },

        {
            name = "Says damage was taken by props that can't break",
            async = true,
            coroutine = true,
            func = function( state )
                local barrel = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
                WaitForTicks( 2 )

                barrel:TakeDamageInfo( state.makeDamage( 10 ) )

                expect( state.hookEntity ).to.equal( barrel )
                expect( state.wasDamageTaken ).to.beTrue()

                done()
            end
        }
    }
} )
