--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:SetDragCoefficient",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.SetDragCoefficient ).to.beA( "function" )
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
                physObj:SetDragCoefficient( 1 )
                physObj:SetVelocity( Vector( 1000, 0, 0 ) )

                WaitForTicks( 20 )

                local speed = physObj:GetVelocity().x
                expect( speed ).to.beBetween( 1, 990 )

                done()
            end
        },

        {
            name = "Stops the object with a very high coefficient",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableCollisions( false )
                physObj:SetDragCoefficient( 1000 )
                physObj:SetVelocity( Vector( 1000, 0, 0 ) )

                WaitForTicks( 20 )

                local speed = physObj:GetVelocity().x
                expect( speed ).to.aboutEqual( 0, 1 )

                done()
            end
        },

        {
            name = "Doesn't slow the object down with a coefficient of 0",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableCollisions( false )
                physObj:SetDragCoefficient( 0 )
                physObj:SetVelocity( Vector( 1000, 0, 0 ) )

                WaitForTicks( 20 )

                local speed = physObj:GetVelocity().x
                expect( speed ).to.aboutEqual( 1000, 1 )

                done()
            end
        },

        {
            name = "Doesn't slow a spinning object down with a coefficient of 0 (x86-64)",
            when = IS_X86_64_BRANCH,
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableCollisions( false )
                physObj:SetDragCoefficient( 0 )
                physObj:SetVelocity( Vector( 1000, 0, 0 ) )
                physObj:SetAngleVelocity( Vector( 0, 0, 1000 ) )

                WaitForTicks( 20 )

                local speed = physObj:GetVelocity():Length()
                expect( speed ).to.aboutEqual( 1000, 1 )

                done()
            end
        },

        {
            name = "Slows a spinning object down even with a coefficient of 0 (base)",
            when = not IS_X86_64_BRANCH,
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableCollisions( false )
                physObj:SetDragCoefficient( 0 )
                physObj:SetVelocity( Vector( 1000, 0, 0 ) )
                physObj:SetAngleVelocity( Vector( 0, 0, 1000 ) )

                WaitForTicks( 20 )

                local speed = physObj:GetVelocity():Length()
                expect( speed ).to.beBetween( 850, 950 )

                done()
            end
        },

        {
            name = "Doesn't speed the object up with a negative coefficient",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableCollisions( false )
                physObj:SetDragCoefficient( -5 )
                physObj:SetVelocity( Vector( 1000, 0, 0 ) )

                WaitForTicks( 20 )

                local speed = physObj:GetVelocity().x
                expect( speed ).to.aboutEqual( 1000, 1 )

                done()
            end
        },

        {
            name = "Turns drag back on when it was disabled",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableDrag( false )
                physObj:SetDragCoefficient( 5 )

                local dragEnabled = physObj:IsDragEnabled()
                expect( dragEnabled ).to.beTrue()
            end
        },

        {
            name = "Turns drag off once both coefficients are 0",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetAngleDragCoefficient( 0 )

                local enabledBefore = physObj:IsDragEnabled()
                expect( enabledBefore ).to.beTrue()

                physObj:SetDragCoefficient( 0 )

                local enabledAfter = physObj:IsDragEnabled()
                expect( enabledAfter ).to.beFalse()
            end
        },

        {
            name = "Doesn't wake a sleeping object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Sleep()
                physObj:SetDragCoefficient( 5 )

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beTrue()
            end
        },

        {
            name = "Errors when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetDragCoefficient( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetDragCoefficient' (number expected, got nil)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetDragCoefficient()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetDragCoefficient' (number expected, got no value)" )
            end
        },

        {
            name = "Errors when given a non-numeric string",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetDragCoefficient( "abc" )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetDragCoefficient' (number expected, got string)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:SetDragCoefficient( 1 )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
