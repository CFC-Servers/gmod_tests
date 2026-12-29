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
        }
    }
}, { shouldSpawn = true } )
