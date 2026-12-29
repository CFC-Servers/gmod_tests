return WithDamageTools( {
    groupName = "Player:GodDisable",

    cases = {
        {
            name = "Exists on the Player metatable",
            func = function()
                local meta = assert( FindMetaTable( "Player" ) )
                expect( meta.GodDisable ).to.beA( "function" )
            end
        },

        {
            name = "Lets the player take damage again",
            func = function( state )
                state.victim:GodEnable()
                state.victim:GodDisable()

                state.victim:TakeDamage( 10 )
                expect( state.victim:Health() ).to.equal( 90 )
            end
        },

        {
            name = "Removes FL_GODMODE from the player",
            func = function( state )
                state.victim:GodEnable()
                state.victim:GodDisable()

                expect( state.victim:IsFlagSet( FL_GODMODE ) ).to.beFalse()
            end
        }
    }
} )
