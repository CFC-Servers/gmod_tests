local class = "gmod_tests_damage_target"

return WithDamageTools( {
    groupName = "ENTITY:OnTraceAttack",

    beforeAll = function()
        scripted_ents.Register( {
            Type = "anim",
            Base = "base_anim",

            Initialize = function( self )
                self:SetModel( "models/props_junk/wood_crate001a.mdl" )
                self:PhysicsInit( SOLID_VPHYSICS )
            end,

            OnTraceAttack = function( self, damageInfo, direction, trace )
                self.traceDamage = damageInfo:GetDamage()
                self.traceDirection = direction
                self.traceHitGroup = trace.HitGroup

                damageInfo:ScaleDamage( 2 )
            end,

            OnTakeDamage = function( self, damageInfo )
                self.receivedDamage = damageInfo:GetDamage()
            end
        }, class )
    end,

    beforeEach = function( state )
        state.ent = state.addEntity( class )
        state.ent:SetHealth( 100 )
    end,


    cases = {
        {
            name = "Runs with the damage, the direction and the trace",
            func = function( state )
                local direction = Vector( 0, 1, 0 )
                state.ent:DispatchTraceAttack( state.makeDamage( 10 ), { HitGroup = HITGROUP_CHEST }, direction )

                expect( state.ent.traceDamage ).to.equal( 10 )
                expect( state.ent.traceDirection ).to.equal( direction )
                expect( state.ent.traceHitGroup ).to.equal( HITGROUP_CHEST )
            end
        },

        {
            name = "Can change the damage before OnTakeDamage runs",
            func = function( state )
                state.ent:DispatchTraceAttack( state.makeDamage( 10 ), {} )
                expect( state.ent.receivedDamage ).to.equal( 20 )
            end
        },

        {
            name = "Gets the direction from the trace's positions when none is given",
            func = function( state )
                state.ent:DispatchTraceAttack( state.makeDamage( 10 ), {
                    StartPos = Vector( 100, 0, 0 ),
                    HitPos = Vector( 300, 0, 0 ),
                    HitNormal = Vector( 0, 0, 1 )
                } )

                expect( state.ent.traceDirection ).to.equal( Vector( 1, 0, 0 ) )
            end
        },

        {
            name = "Does not run for TakeDamageInfo",
            func = function( state )
                state.ent:TakeDamageInfo( state.makeDamage( 10 ) )

                expect( state.ent.traceDamage ).to.beNil()
                expect( state.ent.receivedDamage ).to.equal( 10 )
            end
        }
    }
} )
