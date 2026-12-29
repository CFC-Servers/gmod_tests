--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:ClearGameFlag",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.ClearGameFlag ).to.beA( "function" )
            end
        },

        {
            name = "Removes only the given flag",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:AddGameFlag( bit.bor( FVPHYSICS_DMG_SLICE, FVPHYSICS_HEAVY_OBJECT ) )

                local sliceBefore = physObj:HasGameFlag( FVPHYSICS_DMG_SLICE )
                expect( sliceBefore ).to.beTrue()

                physObj:ClearGameFlag( FVPHYSICS_DMG_SLICE )

                local sliceAfter = physObj:HasGameFlag( FVPHYSICS_DMG_SLICE )
                expect( sliceAfter ).to.beFalse()

                local heavyAfter = physObj:HasGameFlag( FVPHYSICS_HEAVY_OBJECT )
                expect( heavyAfter ).to.beTrue()
            end
        },

        {
            name = "Removes several combined flags at once",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:AddGameFlag( bit.bor( FVPHYSICS_DMG_SLICE, FVPHYSICS_HEAVY_OBJECT ) )

                local sliceBefore = physObj:HasGameFlag( FVPHYSICS_DMG_SLICE )
                expect( sliceBefore ).to.beTrue()

                local heavyBefore = physObj:HasGameFlag( FVPHYSICS_HEAVY_OBJECT )
                expect( heavyBefore ).to.beTrue()

                physObj:ClearGameFlag( bit.bor( FVPHYSICS_DMG_SLICE, FVPHYSICS_HEAVY_OBJECT ) )

                local sliceAfter = physObj:HasGameFlag( FVPHYSICS_DMG_SLICE )
                expect( sliceAfter ).to.beFalse()

                local heavyAfter = physObj:HasGameFlag( FVPHYSICS_HEAVY_OBJECT )
                expect( heavyAfter ).to.beFalse()
            end
        },

        {
            name = "Does not add a flag that wasn't set",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:ClearGameFlag( FVPHYSICS_NO_PLAYER_PICKUP )

                local hasNoPickup = physObj:HasGameFlag( FVPHYSICS_NO_PLAYER_PICKUP )
                expect( hasNoPickup ).to.beFalse()
            end
        },

        {
            name = "Removes every flag when given -1",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:AddGameFlag( bit.bor( FVPHYSICS_DMG_SLICE, FVPHYSICS_NO_SELF_COLLISIONS ) )

                local sliceBefore = physObj:HasGameFlag( FVPHYSICS_DMG_SLICE )
                expect( sliceBefore ).to.beTrue()

                local noSelfCollisionsBefore = physObj:HasGameFlag( FVPHYSICS_NO_SELF_COLLISIONS )
                expect( noSelfCollisionsBefore ).to.beTrue()

                physObj:ClearGameFlag( -1 )

                local hasAnyFlag = physObj:HasGameFlag( 65535 )
                expect( hasAnyFlag ).to.beFalse()
            end
        },

        {
            name = "Errors when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:ClearGameFlag( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'ClearGameFlag' (number expected, got nil)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:ClearGameFlag()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'ClearGameFlag' (number expected, got no value)" )
            end
        },

        {
            name = "Errors when given a non-numeric string",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:ClearGameFlag( "abc" )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'ClearGameFlag' (number expected, got string)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:ClearGameFlag( FVPHYSICS_NO_IMPACT_DMG )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
