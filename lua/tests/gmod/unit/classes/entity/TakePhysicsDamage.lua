return WithDamageTools( {
    groupName = "Entity:TakePhysicsDamage",

    beforeEach = function( state )
        state.barrel = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
        state.physObj = state.barrel:GetPhysicsObject()

        state.damageInfo = state.makeDamage( 10, DMG_BULLET )
        state.damageInfo:SetDamageForce( Vector( 100, 0, 0 ) * state.physObj:GetMass() )
        state.damageInfo:SetDamagePosition( state.physObj:LocalToWorld( state.physObj:GetMassCenter() ) )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = assert( FindMetaTable( "Entity" ) )
                expect( meta.TakePhysicsDamage ).to.beA( "function" )
            end
        },

        {
            name = "Pushes an entity with the damage force",
            func = function( state )
                state.barrel:TakePhysicsDamage( state.damageInfo )
                expect( state.physObj:GetVelocity().x ).to.aboutEqual( 100, 0.01 )
            end
        },

        {
            name = "Returns nothing",
            func = function( state )
                local result = state.barrel:TakePhysicsDamage( state.damageInfo )
                expect( result ).to.beNil()
            end
        },

        {
            name = "Does not deal damage",
            async = true,
            coroutine = true,
            func = function( state )
                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl" )
                WaitForTicks( 2 )

                local calls = state.recordHooks( { "EntityTakeDamage", "PostEntityTakeDamage" } )
                crate:TakePhysicsDamage( state.damageInfo )

                expect( crate:Health() ).to.equal( 30 )
                expect( calls ).to.deepEqual( {} )

                done()
            end
        },

        {
            name = "Does not push with damage types that have no force",
            func = function( state )
                state.damageInfo:SetDamageType( DMG_GENERIC )

                state.barrel:TakePhysicsDamage( state.damageInfo )
                expect( state.physObj:GetVelocity().x ).to.equal( 0 )
            end
        },

        {
            name = "Pushes entities with EFL_NO_DAMAGE_FORCES, unlike TakeDamageInfo",
            func = function( state )
                state.barrel:AddEFlags( EFL_NO_DAMAGE_FORCES )

                state.barrel:TakeDamageInfo( state.damageInfo )
                local afterTakeDamageInfo = state.physObj:GetVelocity().x

                state.barrel:TakePhysicsDamage( state.damageInfo )
                local afterTakePhysicsDamage = state.physObj:GetVelocity().x

                expect( afterTakeDamageInfo ).to.equal( 0 )
                expect( afterTakePhysicsDamage ).to.aboutEqual( 100, 0.01 )
            end
        },

        {
            name = "Does not push frozen entities",
            func = function( state )
                state.physObj:EnableMotion( false )

                state.barrel:TakePhysicsDamage( state.damageInfo )
                state.physObj:EnableMotion( true )

                expect( state.physObj:GetVelocity().x ).to.equal( 0 )
            end
        },

        {
            name = "Does not push players",
            func = function( state )
                state.victim:TakePhysicsDamage( state.damageInfo )

                expect( state.victim:GetVelocity().x ).to.equal( 0 )
                expect( state.victim:Health() ).to.equal( 100 )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.barrel:TakePhysicsDamage()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'TakePhysicsDamage' (CTakeDamageInfo expected, got no value)" )
            end
        },

        {
            name = "Errors when called on a NULL entity",
            func = function( state )
                local subject = function()
                    NULL:TakePhysicsDamage( state.damageInfo )
                end

                expect( subject ).to.errWith( "Tried to use a NULL entity!" )
            end
        }
    }
} )
