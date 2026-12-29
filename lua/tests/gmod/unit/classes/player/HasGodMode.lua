return WithDamageTools( {
    groupName = "Player:HasGodMode",

    cases = {
        {
            name = "Exists on the Player metatable",
            func = function()
                local meta = assert( FindMetaTable( "Player" ) )
                expect( meta.HasGodMode ).to.beA( "function" )
            end
        },

        {
            name = "Returns false by default",
            func = function( state )
                expect( state.victim:HasGodMode() ).to.beFalse()
            end
        },

        {
            name = "Returns true after GodEnable",
            func = function( state )
                state.victim:GodEnable()
                expect( state.victim:HasGodMode() ).to.beTrue()
            end
        },

        {
            name = "Returns false after GodDisable",
            func = function( state )
                state.victim:GodEnable()
                state.victim:GodDisable()

                expect( state.victim:HasGodMode() ).to.beFalse()
            end
        },

        {
            name = "Returns false after the player respawns",
            func = function( state )
                state.victim:GodEnable()
                state.victim:Spawn()

                expect( state.victim:HasGodMode() ).to.beFalse()
            end
        }
    }
} )
