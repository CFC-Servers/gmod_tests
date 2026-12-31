--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:PhysicsDestroy",

    beforeEach = function( state )
        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
        state.physObj = state.oilDrum:GetPhysicsObject()
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.PhysicsDestroy ).to.beA( "function" )
            end
        },

        {
            name = "Destroys the physics object right away and returns nothing",
            func = function( state )
                local returnCount = select( "#", state.oilDrum:PhysicsDestroy() )
                expect( returnCount ).to.equal( 0 )

                expect( state.physObj ).to.beInvalid()
                expect( state.oilDrum:GetPhysicsObject() ).to.beInvalid()
                expect( state.oilDrum:GetPhysicsObjectCount() ).to.equal( 0 )
            end
        },

        {
            name = "Returns a NULL physics object from GetPhysicsObject afterwards, not nil",
            func = function( state )
                state.oilDrum:PhysicsDestroy()

                local physObj = state.oilDrum:GetPhysicsObject()
                expect( physObj ).to.exist()
                expect( tostring( physObj ) ).to.equal( "[NULL PhysObject]" )
            end
        },

        {
            name = "Leaves the solid type and move type alone",
            func = function( state )
                state.oilDrum:PhysicsDestroy()

                expect( state.oilDrum:GetSolid() ).to.equal( SOLID_VPHYSICS )
                expect( state.oilDrum:GetMoveType() ).to.equal( MOVETYPE_VPHYSICS )
            end
        },

        {
            name = "Lets things fall through",
            async = true,
            coroutine = true,
            func = function( state )
                state.physObj:EnableMotion( false )
                state.oilDrum:PhysicsDestroy()

                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl", { origin = "0 0 1070" } )
                crate:GetPhysicsObject():Wake()

                WaitForTicks( 60 )
                expect( crate:GetPos().z ).to.beLessThan( 1000 )

                done()
            end
        },

        {
            name = "Does nothing when there is no physics object",
            func = function( state )
                state.oilDrum:PhysicsDestroy()
                state.oilDrum:PhysicsDestroy()

                expect( state.oilDrum ).to.beValid()
                expect( state.oilDrum:GetPhysicsObject() ).to.beInvalid()
            end
        },

        {
            name = "Prints an error and does nothing inside of a physics callback",
            async = true,
            coroutine = true,
            func = function( state )
                local printedError
                hook.Add( "OnLuaError", "gmod_tests", function( message )
                    printedError = printedError or message
                end )

                state.physObj:EnableMotion( false )

                local collisionCount = 0
                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl", { origin = "0 0 1070" } )
                crate:AddCallback( "PhysicsCollide", function()
                    collisionCount = collisionCount + 1
                    if collisionCount == 1 then crate:PhysicsDestroy() end
                end )

                crate:GetPhysicsObject():Wake()

                WaitForTicks( 30 )
                expect( collisionCount ).to.beGreaterThan( 0 )
                expect( crate:GetPhysicsObject() ).to.beValid()
                expect( printedError ).to.beA( "string" )
                expect( string.find( printedError, "Cannot destroy physics in a physics callback!", 1, true ) ).to.exist()

                done()
            end
        },

        {
            name = "Does nothing to ragdolls",
            func = function( state )
                local ragdoll = state.addEntity( "prop_ragdoll", "models/player/kleiner.mdl", { origin = "200 0 1000" } )
                ragdoll:PhysicsDestroy()

                expect( ragdoll:GetPhysicsObjectCount() ).to.equal( 15 )
                expect( ragdoll:GetPhysicsObject() ).to.beValid()
            end
        },

        {
            name = "Does nothing to the world",
            func = function()
                local world = game.GetWorld()
                world:PhysicsDestroy()

                expect( world:GetPhysicsObject() ).to.beValid()
            end
        }
    }
} )
