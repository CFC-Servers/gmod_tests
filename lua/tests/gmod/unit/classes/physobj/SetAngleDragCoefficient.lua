--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:SetAngleDragCoefficient",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.SetAngleDragCoefficient ).to.beA( "function" )
            end
        },

        {
            name = "Slows the object down with a coefficient of 1",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableCollisions( false )
                physObj:SetAngleDragCoefficient( 1 )
                physObj:SetAngleVelocity( Vector( 0, 0, 1000 ) )

                WaitForTicks( 20 )

                local spin = physObj:GetAngleVelocity().z
                expect( spin ).to.beBetween( 1, 990 )

                done()
            end
        },

        {
            name = "Stops the object with a very high coefficient (x86-64)",
            when = IS_X86_64_BRANCH,
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableCollisions( false )
                physObj:SetAngleDragCoefficient( 1000 )
                physObj:SetAngleVelocity( Vector( 0, 0, 1000 ) )

                WaitForTicks( 20 )

                local spin = physObj:GetAngleVelocity().z
                expect( spin ).to.aboutEqual( 0, 1 )

                done()
            end
        },

        {
            name = "Ignores a very high coefficient (base)",
            when = not IS_X86_64_BRANCH,
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableCollisions( false )
                physObj:SetAngleDragCoefficient( 1000 )
                physObj:SetAngleVelocity( Vector( 0, 0, 1000 ) )

                WaitForTicks( 20 )

                local spin = physObj:GetAngleVelocity().z
                expect( spin ).to.beBetween( 700, 800 )

                done()
            end
        },

        {
            name = "Doesn't slow the object down with a coefficient of 0 (x86-64)",
            when = IS_X86_64_BRANCH,
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableCollisions( false )
                physObj:SetAngleDragCoefficient( 0 )
                physObj:SetAngleVelocity( Vector( 0, 0, 1000 ) )

                WaitForTicks( 20 )

                local spin = physObj:GetAngleVelocity().z
                expect( spin ).to.aboutEqual( 1000, 1 )

                done()
            end
        },

        {
            name = "Slows the object down even with a coefficient of 0 (base)",
            when = not IS_X86_64_BRANCH,
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableCollisions( false )
                physObj:SetAngleDragCoefficient( 0 )
                physObj:SetAngleVelocity( Vector( 0, 0, 1000 ) )

                WaitForTicks( 20 )

                local spin = physObj:GetAngleVelocity().z
                expect( spin ).to.beBetween( 700, 800 )

                done()
            end
        },

        {
            name = "Doesn't speed the object up with a negative coefficient (x86-64)",
            when = IS_X86_64_BRANCH,
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableCollisions( false )
                physObj:SetAngleDragCoefficient( -5 )
                physObj:SetAngleVelocity( Vector( 0, 0, 1000 ) )

                WaitForTicks( 20 )

                local spin = physObj:GetAngleVelocity().z
                expect( spin ).to.aboutEqual( 1000, 1 )

                done()
            end
        },

        {
            name = "Slows the object down even with a negative coefficient (base)",
            when = not IS_X86_64_BRANCH,
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableCollisions( false )
                physObj:SetAngleDragCoefficient( -5 )
                physObj:SetAngleVelocity( Vector( 0, 0, 1000 ) )

                WaitForTicks( 20 )

                local spin = physObj:GetAngleVelocity().z
                expect( spin ).to.beBetween( 700, 800 )

                done()
            end
        },

        {
            name = "Turns drag back on when it was disabled",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableDrag( false )
                physObj:SetAngleDragCoefficient( 5 )

                local dragEnabled = physObj:IsDragEnabled()
                expect( dragEnabled ).to.beTrue()
            end
        },

        {
            name = "Turns drag off once both coefficients are 0",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetDragCoefficient( 0 )

                local enabledBefore = physObj:IsDragEnabled()
                expect( enabledBefore ).to.beTrue()

                physObj:SetAngleDragCoefficient( 0 )

                local enabledAfter = physObj:IsDragEnabled()
                expect( enabledAfter ).to.beFalse()
            end
        },

        {
            name = "Doesn't wake a sleeping object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Sleep()
                physObj:SetAngleDragCoefficient( 5 )

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beTrue()
            end
        },

        {
            name = "Errors when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetAngleDragCoefficient( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetAngleDragCoefficient' (number expected, got nil)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetAngleDragCoefficient()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetAngleDragCoefficient' (number expected, got no value)" )
            end
        },

        {
            name = "Errors when given a non-numeric string",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetAngleDragCoefficient( "abc" )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetAngleDragCoefficient' (number expected, got string)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:SetAngleDragCoefficient( 1 )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
