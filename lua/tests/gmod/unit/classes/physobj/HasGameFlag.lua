--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:HasGameFlag",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.HasGameFlag ).to.beA( "function" )
            end
        },

        {
            name = "Returns true for a flag that the engine set",
            func = function( state )
                local ragdoll = MakeTestEntity( "prop_ragdoll", "models/player/kleiner.mdl", true )
                state.ragdoll = ragdoll

                local physObj = ragdoll:GetPhysicsObject()

                local partOfRagdoll = physObj:HasGameFlag( FVPHYSICS_PART_OF_RAGDOLL )
                expect( partOfRagdoll ).to.beTrue()
            end,

            cleanup = function( state )
                SafeRemoveEntity( state.ragdoll )
            end
        },

        {
            name = "Returns false for a flag that isn't set",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local hasNoPickup = physObj:HasGameFlag( FVPHYSICS_NO_PLAYER_PICKUP )
                expect( hasNoPickup ).to.beFalse()
            end
        },

        {
            name = "Returns true for a flag that was added",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:AddGameFlag( FVPHYSICS_NO_PLAYER_PICKUP )

                local hasNoPickup = physObj:HasGameFlag( FVPHYSICS_NO_PLAYER_PICKUP )
                expect( hasNoPickup ).to.beTrue()
            end
        },

        {
            name = "Returns true when only some of the given flags are set",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:AddGameFlag( FVPHYSICS_DMG_SLICE )

                local hasNoPickup = physObj:HasGameFlag( FVPHYSICS_NO_PLAYER_PICKUP )
                expect( hasNoPickup ).to.beFalse()

                local hasEither = physObj:HasGameFlag( bit.bor( FVPHYSICS_DMG_SLICE, FVPHYSICS_NO_PLAYER_PICKUP ) )
                expect( hasEither ).to.beTrue()
            end
        },

        {
            name = "Returns false when given 0",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:AddGameFlag( FVPHYSICS_DMG_SLICE )

                local hasNone = physObj:HasGameFlag( 0 )
                expect( hasNone ).to.beFalse()
            end
        },

        {
            name = "Errors when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:HasGameFlag( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'HasGameFlag' (number expected, got nil)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:HasGameFlag()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'HasGameFlag' (number expected, got no value)" )
            end
        },

        {
            name = "Errors when given a non-numeric string",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:HasGameFlag( "abc" )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'HasGameFlag' (number expected, got string)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:HasGameFlag( FVPHYSICS_NO_IMPACT_DMG )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
