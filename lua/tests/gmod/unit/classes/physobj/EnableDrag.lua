--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:EnableDrag",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.EnableDrag ).to.beA( "function" )
            end
        },

        {
            name = "Disables when given false",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableDrag( true )
                physObj:EnableDrag( false )

                local dragEnabled = physObj:IsDragEnabled()
                expect( dragEnabled ).to.beFalse()
            end
        },

        {
            name = "Enables when given true",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableDrag( false )
                physObj:EnableDrag( true )

                local dragEnabled = physObj:IsDragEnabled()
                expect( dragEnabled ).to.beTrue()
            end
        },

        {
            name = "Disables when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableDrag( true )
                physObj:EnableDrag( nil )

                local dragEnabled = physObj:IsDragEnabled()
                expect( dragEnabled ).to.beFalse()
            end
        },

        {
            name = "Disables when given no argument",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableDrag( true )
                physObj:EnableDrag()

                local dragEnabled = physObj:IsDragEnabled()
                expect( dragEnabled ).to.beFalse()
            end
        },

        {
            name = "Enables when given 0",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableDrag( false )
                physObj:EnableDrag( 0 )

                local dragEnabled = physObj:IsDragEnabled()
                expect( dragEnabled ).to.beTrue()
            end
        },

        {
            name = "Does not wake a sleeping object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Sleep()
                physObj:EnableDrag( false )

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beTrue()
            end
        },

        {
            name = "Slows a moving object down when enabled",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableCollisions( false )
                physObj:EnableDrag( true )
                physObj:SetVelocity( Vector( 1000, 0, 0 ) )

                WaitForTicks( 20 )

                local speed = physObj:GetVelocity().x
                expect( speed ).to.beBetween( 1, 990 )

                done()
            end
        },

        {
            name = "Keeps a moving object at the same speed when disabled",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableCollisions( false )
                physObj:EnableDrag( false )
                physObj:SetVelocity( Vector( 1000, 0, 0 ) )

                WaitForTicks( 20 )

                local speed = physObj:GetVelocity().x
                expect( speed ).to.aboutEqual( 1000, 1 )

                done()
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:EnableDrag( true )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
