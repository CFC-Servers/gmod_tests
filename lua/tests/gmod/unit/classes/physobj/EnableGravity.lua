--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:EnableGravity",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.EnableGravity ).to.beA( "function" )
            end
        },

        {
            name = "Disables when given false",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( true )
                physObj:EnableGravity( false )

                local gravityEnabled = physObj:IsGravityEnabled()
                expect( gravityEnabled ).to.beFalse()
            end
        },

        {
            name = "Enables when given true",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableGravity( true )

                local gravityEnabled = physObj:IsGravityEnabled()
                expect( gravityEnabled ).to.beTrue()
            end
        },

        {
            name = "Disables when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( true )
                physObj:EnableGravity( nil )

                local gravityEnabled = physObj:IsGravityEnabled()
                expect( gravityEnabled ).to.beFalse()
            end
        },

        {
            name = "Disables when given no argument",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( true )
                physObj:EnableGravity()

                local gravityEnabled = physObj:IsGravityEnabled()
                expect( gravityEnabled ).to.beFalse()
            end
        },

        {
            name = "Enables when given 0",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableGravity( 0 )

                local gravityEnabled = physObj:IsGravityEnabled()
                expect( gravityEnabled ).to.beTrue()
            end
        },

        {
            name = "Applies to a frozen object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( false )
                physObj:EnableGravity( false )

                local gravityEnabled = physObj:IsGravityEnabled()
                expect( gravityEnabled ).to.beFalse()
            end
        },

        {
            name = "Does not wake a sleeping object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Sleep()
                physObj:EnableGravity( false )

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beTrue()
            end
        },

        {
            name = "Makes the object fall when enabled",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableCollisions( false )
                physObj:EnableGravity( true )

                WaitForTicks( 20 )

                local height = physObj:GetPos().z
                expect( height ).to.beLessThan( -10 )

                done()
            end
        },

        {
            name = "Keeps the object in the air when disabled",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableCollisions( false )
                physObj:EnableGravity( false )

                WaitForTicks( 20 )

                local height = physObj:GetPos().z
                expect( height ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:EnableGravity( true )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
