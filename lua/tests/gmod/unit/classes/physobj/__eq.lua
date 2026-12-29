--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:__eq",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.__eq ).to.beA( "function" )
            end
        },

        {
            name = "Returns true for the same physics object from two calls",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local samePhysObj = state.ent:GetPhysicsObject()

                local equal = physObj == samePhysObj
                expect( equal ).to.beTrue()
            end
        },

        {
            name = "Returns false for different physics objects",
            func = function( state )
                state.other = MakeTestEntity( nil, nil, true )

                local physObj = state.ent:GetPhysicsObject()
                local otherPhysObj = state.other:GetPhysicsObject()

                local equal = physObj == otherPhysObj
                expect( equal ).to.beFalse()
            end,
            cleanup = function( state )
                SafeRemoveEntity( state.other )
            end
        },

        {
            name = "Returns false for the entity that owns the physics object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local equal = physObj == state.ent
                expect( equal ).to.beFalse()
            end
        },

        {
            name = "Errors when either physics object has been destroyed",
            func = function( state )
                state.other = MakeTestEntity( nil, nil, true )

                local physObj = state.ent:GetPhysicsObject()
                local destroyed = state.other:GetPhysicsObject()
                state.other:PhysicsDestroy()

                local destroyedSecond = function()
                    return physObj == destroyed
                end
                expect( destroyedSecond ).to.errWith( "Tried to use a NULL physics object!" )

                local destroyedFirst = function()
                    return destroyed == physObj
                end
                expect( destroyedFirst ).to.errWith( "Tried to use a NULL physics object!" )
            end,
            cleanup = function( state )
                SafeRemoveEntity( state.other )
            end
        }
    }
}, { shouldSpawn = true } )
