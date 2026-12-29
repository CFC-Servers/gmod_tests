--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:AddGameFlag",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.AddGameFlag ).to.beA( "function" )
            end
        },

        {
            name = "Adds the given flag",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local before = physObj:HasGameFlag( FVPHYSICS_DMG_SLICE )
                expect( before ).to.beFalse()

                physObj:AddGameFlag( FVPHYSICS_DMG_SLICE )
                local after = physObj:HasGameFlag( FVPHYSICS_DMG_SLICE )
                expect( after ).to.beTrue()
            end
        },

        {
            name = "Adds several combined flags at once",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local sliceBefore = physObj:HasGameFlag( FVPHYSICS_DMG_SLICE )
                expect( sliceBefore ).to.beFalse()

                local heavyBefore = physObj:HasGameFlag( FVPHYSICS_HEAVY_OBJECT )
                expect( heavyBefore ).to.beFalse()

                physObj:AddGameFlag( bit.bor( FVPHYSICS_DMG_SLICE, FVPHYSICS_HEAVY_OBJECT ) )

                local sliceAfter = physObj:HasGameFlag( FVPHYSICS_DMG_SLICE )
                expect( sliceAfter ).to.beTrue()

                local heavyAfter = physObj:HasGameFlag( FVPHYSICS_HEAVY_OBJECT )
                expect( heavyAfter ).to.beTrue()
            end
        },

        {
            name = "Keeps flags that were already set",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:AddGameFlag( FVPHYSICS_DMG_SLICE )
                physObj:AddGameFlag( FVPHYSICS_HEAVY_OBJECT )

                local hasSlice = physObj:HasGameFlag( FVPHYSICS_DMG_SLICE )
                expect( hasSlice ).to.beTrue()

                local hasHeavy = physObj:HasGameFlag( FVPHYSICS_HEAVY_OBJECT )
                expect( hasHeavy ).to.beTrue()
            end
        },

        {
            name = "Supports the highest flag",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local before = physObj:HasGameFlag( FVPHYSICS_NO_SELF_COLLISIONS )
                expect( before ).to.beFalse()

                physObj:AddGameFlag( FVPHYSICS_NO_SELF_COLLISIONS )
                local after = physObj:HasGameFlag( FVPHYSICS_NO_SELF_COLLISIONS )
                expect( after ).to.beTrue()
            end
        },

        {
            name = "Ignores bits above the 16th",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:AddGameFlag( 65536 )

                local hasFlag = physObj:HasGameFlag( 65536 )
                expect( hasFlag ).to.beFalse()
            end
        },

        {
            name = "Converts numeric strings to numbers",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local before = physObj:HasGameFlag( FVPHYSICS_HEAVY_OBJECT )
                expect( before ).to.beFalse()

                physObj:AddGameFlag( "32" )
                local after = physObj:HasGameFlag( FVPHYSICS_HEAVY_OBJECT )
                expect( after ).to.beTrue()
            end
        },

        {
            name = "Errors when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:AddGameFlag( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'AddGameFlag' (number expected, got nil)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:AddGameFlag()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'AddGameFlag' (number expected, got no value)" )
            end
        },

        {
            name = "Errors when given a non-numeric string",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:AddGameFlag( "abc" )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'AddGameFlag' (number expected, got string)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:AddGameFlag( FVPHYSICS_NO_IMPACT_DMG )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
