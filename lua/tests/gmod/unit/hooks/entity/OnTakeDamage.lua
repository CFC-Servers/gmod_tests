local class = "gmod_tests_damage_target"

return WithDamageTools( {
    groupName = "ENTITY:OnTakeDamage",

    beforeAll = function()
        scripted_ents.Register( {
            Type = "anim",
            Base = "base_anim",

            Initialize = function( self )
                self:SetModel( "models/props_junk/wood_crate001a.mdl" )
                self:PhysicsInit( SOLID_VPHYSICS )
            end,

            OnTakeDamage = function( self, damageInfo )
                self.receivedDamage = damageInfo:GetDamage()
                if self.changedDamage then damageInfo:SetDamage( self.changedDamage ) end

                return self.damageTaken
            end
        }, class )
    end,

    beforeEach = function( state )
        state.ent = state.addEntity( class )
        state.ent:SetHealth( 100 )
    end,


    cases = {
        {
            name = "Runs with the damage and does not lower the entity's health",
            func = function( state )
                state.ent:TakeDamageInfo( state.makeDamage( 10 ) )

                expect( state.ent.receivedDamage ).to.equal( 10 )
                expect( state.ent:Health() ).to.equal( 100 )
            end
        },

        {
            name = "Runs after changes made in EntityTakeDamage",
            func = function( state )
                hook.Add( "EntityTakeDamage", "GmodTests", function( _, damageInfo )
                    damageInfo:ScaleDamage( 3 )
                end )

                state.ent:TakeDamageInfo( state.makeDamage( 10 ) )
                expect( state.ent.receivedDamage ).to.equal( 30 )
            end
        },

        {
            name = "Does not run when EntityTakeDamage blocks the damage",
            func = function( state )
                hook.Add( "EntityTakeDamage", "GmodTests", function()
                    return true
                end )

                state.ent:TakeDamageInfo( state.makeDamage( 10 ) )
                expect( state.ent.receivedDamage ).to.beNil()
            end
        },

        {
            name = "Decides what PostEntityTakeDamage says about whether damage was taken",
            func = function( state )
                local wasDamageTaken

                hook.Add( "PostEntityTakeDamage", "GmodTests", function( _, _, taken )
                    wasDamageTaken = taken
                end )

                state.ent:TakeDamageInfo( state.makeDamage( 10 ) )
                expect( wasDamageTaken ).to.beFalse()

                state.ent.damageTaken = 0
                state.ent:TakeDamageInfo( state.makeDamage( 10 ) )
                expect( wasDamageTaken ).to.beFalse()

                state.ent.damageTaken = 10
                state.ent:TakeDamageInfo( state.makeDamage( 10 ) )
                expect( wasDamageTaken ).to.beTrue()
            end
        },

        {
            name = "Passes changes to the damage info on to PostEntityTakeDamage",
            func = function( state )
                state.ent.changedDamage = 3

                local hookDamage
                hook.Add( "PostEntityTakeDamage", "GmodTests", function( _, damageInfo )
                    hookDamage = damageInfo:GetDamage()
                end )

                state.ent:TakeDamageInfo( state.makeDamage( 10 ) )
                expect( hookDamage ).to.equal( 3 )
            end
        },

        {
            name = "Runs for zero and negative damage",
            func = function( state )
                state.ent:TakeDamageInfo( state.makeDamage( 0 ) )
                expect( state.ent.receivedDamage ).to.equal( 0 )

                state.ent:TakeDamageInfo( state.makeDamage( -10 ) )
                expect( state.ent.receivedDamage ).to.equal( -10 )
            end
        }
    }
} )
