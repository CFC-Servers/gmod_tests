--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:EnableCollisions",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.EnableCollisions ).to.beA( "function" )
            end
        },

        {
            name = "Disables when given false",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableCollisions( true )
                physObj:EnableCollisions( false )

                local collisionEnabled = physObj:IsCollisionEnabled()
                expect( collisionEnabled ).to.beFalse()
            end
        },

        {
            name = "Enables when given true",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableCollisions( false )
                physObj:EnableCollisions( true )

                local collisionEnabled = physObj:IsCollisionEnabled()
                expect( collisionEnabled ).to.beTrue()
            end
        },

        {
            name = "Disables when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableCollisions( true )
                physObj:EnableCollisions( nil )

                local collisionEnabled = physObj:IsCollisionEnabled()
                expect( collisionEnabled ).to.beFalse()
            end
        },

        {
            name = "Disables when given no argument",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableCollisions( true )
                physObj:EnableCollisions()

                local collisionEnabled = physObj:IsCollisionEnabled()
                expect( collisionEnabled ).to.beFalse()
            end
        },

        {
            name = "Enables when given 0",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableCollisions( false )
                physObj:EnableCollisions( 0 )

                local collisionEnabled = physObj:IsCollisionEnabled()
                expect( collisionEnabled ).to.beTrue()
            end
        },

        {
            name = "Does not wake a sleeping object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Sleep()
                physObj:EnableCollisions( false )

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beTrue()
            end
        },

        {
            name = "Lets the object fall through others when disabled",
            async = true,
            coroutine = true,
            func = function( state )
                state.platform = MakePhysicsBox( Vector( 0, 0, 1000 ), Vector( 40, 40, 5 ) )
                state.platform:GetPhysicsObject():EnableMotion( false )

                local physObj = state.ent:GetPhysicsObject()
                physObj:SetPos( Vector( 0, 0, 1010 ) )
                physObj:EnableCollisions( false )

                WaitForTicks( 40 )

                local height = physObj:GetPos().z
                expect( height ).to.beLessThan( 1000 )

                done()
            end,
            cleanup = function( state )
                SafeRemoveEntity( state.platform )
            end
        },

        {
            name = "Lets the object land on others when enabled",
            async = true,
            coroutine = true,
            func = function( state )
                state.platform = MakePhysicsBox( Vector( 0, 0, 1000 ), Vector( 40, 40, 5 ) )
                state.platform:GetPhysicsObject():EnableMotion( false )

                local physObj = state.ent:GetPhysicsObject()
                physObj:SetPos( Vector( 0, 0, 1010 ) )
                physObj:EnableCollisions( true )

                WaitForTicks( 40 )

                local height = physObj:GetPos().z
                expect( height ).to.beGreaterThan( 1000 )

                done()
            end,
            cleanup = function( state )
                SafeRemoveEntity( state.platform )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:EnableCollisions( true )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
