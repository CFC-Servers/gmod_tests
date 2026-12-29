--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:EnableMotion",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.EnableMotion ).to.beA( "function" )
            end
        },

        {
            name = "Disables when given false",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( true )
                physObj:EnableMotion( false )

                local motionEnabled = physObj:IsMotionEnabled()
                expect( motionEnabled ).to.beFalse()
            end
        },

        {
            name = "Enables when given true",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( false )
                physObj:EnableMotion( true )

                local motionEnabled = physObj:IsMotionEnabled()
                expect( motionEnabled ).to.beTrue()
            end
        },

        {
            name = "Disables when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( true )
                physObj:EnableMotion( nil )

                local motionEnabled = physObj:IsMotionEnabled()
                expect( motionEnabled ).to.beFalse()
            end
        },

        {
            name = "Disables when given no argument",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( true )
                physObj:EnableMotion()

                local motionEnabled = physObj:IsMotionEnabled()
                expect( motionEnabled ).to.beFalse()
            end
        },

        {
            name = "Enables when given 0",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( false )
                physObj:EnableMotion( 0 )

                local motionEnabled = physObj:IsMotionEnabled()
                expect( motionEnabled ).to.beTrue()
            end
        },

        {
            name = "Does not put the object to sleep when disabled",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Wake()
                physObj:EnableMotion( false )

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beFalse()
            end
        },

        {
            name = "Does not wake a sleeping object when re-enabled",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Sleep()
                physObj:EnableMotion( false )
                physObj:EnableMotion( true )

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beTrue()
            end
        },

        {
            name = "Stops the object from falling when disabled",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableCollisions( false )
                physObj:EnableMotion( false )

                WaitForTicks( 20 )

                local height = physObj:GetPos().z
                expect( height ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Discards the velocity when disabled",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetVelocity( Vector( 10, 20, 30 ) )
                physObj:EnableMotion( false )
                physObj:EnableMotion( true )

                local velocity = physObj:GetVelocity()
                expect( velocity ).to.equal( Vector( 0, 0, 0 ) )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:EnableMotion( true )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
