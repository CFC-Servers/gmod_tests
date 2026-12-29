--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:IsValid",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.IsValid ).to.beA( "function" )
            end
        },

        {
            name = "Returns true for a prop's physics object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local valid = physObj:IsValid()
                expect( valid ).to.beTrue()
            end
        },

        {
            name = "Returns true for the world",
            func = function()
                local physObj = game.GetWorld():GetPhysicsObject()

                local valid = physObj:IsValid()
                expect( valid ).to.beTrue()
            end
        },

        {
            name = "Returns false for the physics object of an entity that hasn't spawned",
            func = function( state )
                state.unspawned = MakeTestEntity()

                local physObj = state.unspawned:GetPhysicsObject()
                local valid = physObj:IsValid()
                expect( valid ).to.beFalse()
            end,
            cleanup = function( state )
                SafeRemoveEntity( state.unspawned )
            end
        },

        {
            name = "Returns false after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                state.ent:PhysicsDestroy()

                local valid = physObj:IsValid()
                expect( valid ).to.beFalse()
            end
        },

        {
            name = "Returns false after the entity gets a new physics object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                state.ent:PhysicsInitSphere( 10 )

                local oldValid = physObj:IsValid()
                expect( oldValid ).to.beFalse()

                local newValid = state.ent:GetPhysicsObject():IsValid()
                expect( newValid ).to.beTrue()
            end
        },

        {
            name = "Returns true until the tick after the entity is removed",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                state.ent:Remove()

                local validBefore = physObj:IsValid()
                expect( validBefore ).to.beTrue()

                WaitForTicks( 3 )

                local validAfter = physObj:IsValid()
                expect( validAfter ).to.beFalse()

                done()
            end
        }
    }
}, { shouldSpawn = true } )
