return WithDamageTools( {
    groupName = "CTakeDamageInfo:SetDamageForce",

    beforeEach = function( state )
        state.dmgInfo = DamageInfo()
    end,

    cases = {
        {
            name = "Exists on the CTakeDamageInfo metatable",
            func = function( state )
                local meta = debug.getmetatable( state.dmgInfo )
                expect( meta.SetDamageForce ).to.beA( "function" )
            end
        },

        {
            name = "Returns nothing",
            func = function( state )
                local result = state.dmgInfo:SetDamageForce( Vector( 1, 1, 1 ) )
                expect( result ).to.beNil()
            end
        },

        {
            name = "Sets damage force correctly (non-zero vector)",
            func = function( state )
                local expectedForce = Vector( 10, -20, 30.5 )

                state.dmgInfo:SetDamageForce( expectedForce )
                expect( state.dmgInfo:GetDamageForce() ).to.equal( expectedForce )
            end
        },

        {
            name = "Sets damage force correctly (zero vector)",
            func = function( state )
                state.dmgInfo:SetDamageForce( Vector( 1, 1, 1 ) )

                local expectedForce = Vector( 0, 0, 0 )
                state.dmgInfo:SetDamageForce( expectedForce )

                expect( state.dmgInfo:GetDamageForce() ).to.equal( expectedForce )
            end
        },

        {
            name = "Overwrites previously set damage force",
            func = function( state )
                state.dmgInfo:SetDamageForce( Vector( 1, 1, 1 ) )

                local expectedForce = Vector( 5, 5, 5 )
                state.dmgInfo:SetDamageForce( expectedForce )

                expect( state.dmgInfo:GetDamageForce() ).to.equal( expectedForce )
            end
        },

        {
            name = "Errors when given a non-Vector argument (number)",
            func = function( state )
                local testFunc = function() state.dmgInfo:SetDamageForce( 123 ) end
                expect( testFunc ).to.errWith( [[bad argument #1 to 'SetDamageForce' (Vector expected, got number)]] )
            end
        },
        {
            name = "Errors when given a non-Vector argument (string)",
            func = function( state )
                local testFunc = function() state.dmgInfo:SetDamageForce( "invalid" ) end
                expect( testFunc ).to.errWith( [[bad argument #1 to 'SetDamageForce' (Vector expected, got string)]] )
            end
        },
        {
            name = "Errors when given a non-Vector argument (table)",
            func = function( state )
                local testFunc = function() state.dmgInfo:SetDamageForce( {} ) end
                expect( testFunc ).to.errWith( [[bad argument #1 to 'SetDamageForce' (Vector expected, got table)]] )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local testFunc = function() state.dmgInfo:SetDamageForce() end
                expect( testFunc ).to.errWith( [[bad argument #1 to 'SetDamageForce' (Vector expected, got no value)]] )
            end
        },

        {
            name = "Pushes a prop by the force divided by its mass",
            func = function( state )
                local barrel = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
                local physObj = barrel:GetPhysicsObject()

                state.dmgInfo:SetDamageType( DMG_BULLET )
                state.dmgInfo:SetDamageForce( Vector( 100, 0, 0 ) * physObj:GetMass() )
                barrel:TakeDamageInfo( state.dmgInfo )

                expect( physObj:GetVelocity().x ).to.aboutEqual( 100, 0.01 )
            end
        },

        {
            name = "Does not push a prop when no damage type is set",
            func = function( state )
                local barrel = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
                local physObj = barrel:GetPhysicsObject()

                state.dmgInfo:SetDamage( 10 )
                state.dmgInfo:SetDamageForce( Vector( 100, 0, 0 ) * physObj:GetMass() )
                barrel:TakeDamageInfo( state.dmgInfo )

                expect( physObj:GetVelocity().x ).to.equal( 0 )
            end
        },

        {
            name = "Does not push players",
            func = function( state )
                state.dmgInfo:SetDamage( 10 )
                state.dmgInfo:SetDamageType( DMG_BULLET )
                state.dmgInfo:SetDamageForce( Vector( 100000, 0, 0 ) )
                state.victim:TakeDamageInfo( state.dmgInfo )

                expect( state.victim:Health() ).to.equal( 90 )
                expect( state.victim:GetVelocity().x ).to.equal( 0 )
            end
        }
    }
} )
