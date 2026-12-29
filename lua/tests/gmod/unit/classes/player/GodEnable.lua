return WithDamageTools( {
    groupName = "Player:GodEnable",

    cases = {
        {
            name = "Exists on the Player metatable",
            func = function()
                local meta = assert( FindMetaTable( "Player" ) )
                expect( meta.GodEnable ).to.beA( "function" )
            end
        },

        {
            name = "Protects the player from damage",
            func = function( state )
                state.victim:GodEnable()

                state.victim:TakeDamage( 500 )
                expect( state.victim:Health() ).to.equal( 100 )
            end
        },

        {
            name = "Adds FL_GODMODE to the player",
            func = function( state )
                state.victim:GodEnable()
                expect( state.victim:IsFlagSet( FL_GODMODE ) ).to.beTrue()
            end
        },

        {
            name = "Does not protect the player from Player:Kill",
            func = function( state )
                state.victim:GodEnable()

                state.victim:Kill()
                expect( state.victim:Alive() ).to.beFalse()
            end
        },

        {
            name = "Stops damage that is already being dealt when called in EntityTakeDamage",
            func = function( state )
                hook.Add( "EntityTakeDamage", "GmodTests", function( target )
                    target:GodEnable()
                end )

                state.victim:TakeDamage( 10 )
                expect( state.victim:Health() ).to.equal( 100 )
            end
        }
    }
} )
