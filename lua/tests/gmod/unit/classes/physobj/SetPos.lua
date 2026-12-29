--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:SetPos",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.SetPos ).to.beA( "function" )
            end
        },

        {
            name = "Moves the physics object immediately",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetPos( Vector( 10, 20, 30 ) )

                local pos = physObj:GetPos()
                expect( pos.x ).to.aboutEqual( 10, 0.01 )
                expect( pos.y ).to.aboutEqual( 20, 0.01 )
                expect( pos.z ).to.aboutEqual( 30, 0.01 )
            end
        },

        {
            name = "Moves the entity on the next tick",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableDrag( false )
                physObj:SetPos( Vector( 10, 20, 30 ) )

                local posBefore = state.ent:GetPos()
                expect( posBefore.x ).to.aboutEqual( 0, 0.01 )

                WaitForTicks( 3 )

                local posAfter = state.ent:GetPos()
                expect( posAfter.x ).to.aboutEqual( 10, 0.01 )
                expect( posAfter.y ).to.aboutEqual( 20, 0.01 )
                expect( posAfter.z ).to.aboutEqual( 30, 0.01 )

                done()
            end
        },

        {
            name = "Doesn't move the entity while the physics object is asleep",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Sleep()
                physObj:SetPos( Vector( 10, 20, 30 ) )

                WaitForTicks( 3 )

                local physPos = physObj:GetPos()
                expect( physPos.x ).to.aboutEqual( 10, 0.01 )

                local entPos = state.ent:GetPos()
                expect( entPos.x ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Moves a frozen object and its entity",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( false )
                physObj:SetPos( Vector( 10, 20, 30 ) )

                WaitForTicks( 3 )

                local entPos = state.ent:GetPos()
                expect( entPos.x ).to.aboutEqual( 10, 0.01 )
                expect( entPos.y ).to.aboutEqual( 20, 0.01 )
                expect( entPos.z ).to.aboutEqual( 30, 0.01 )

                done()
            end
        },

        {
            name = "Keeps the angles",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetAngles( Angle( 10, 20, 30 ) )
                physObj:SetPos( Vector( 10, 20, 30 ) )

                local angles = physObj:GetAngles()
                expect( angles.p ).to.aboutEqual( 10, 0.01 )
                expect( angles.y ).to.aboutEqual( 20, 0.01 )
                expect( angles.r ).to.aboutEqual( 30, 0.01 )
            end
        },

        {
            name = "Keeps the velocity",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetVelocity( Vector( 1, 2, 3 ) )
                physObj:SetPos( Vector( 10, 20, 30 ) )

                local velocity = physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( 1, 0.01 )
                expect( velocity.y ).to.aboutEqual( 2, 0.01 )
                expect( velocity.z ).to.aboutEqual( 3, 0.01 )
            end
        },

        {
            name = "Doesn't wake a sleeping object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Sleep()
                physObj:SetPos( Vector( 10, 20, 30 ) )

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beTrue()
            end
        },

        {
            name = "Leaves collisions enabled after teleporting",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetPos( Vector( 10, 20, 30 ), true )

                local pos = physObj:GetPos()
                expect( pos.x ).to.aboutEqual( 10, 0.01 )

                local collisionEnabled = physObj:IsCollisionEnabled()
                expect( collisionEnabled ).to.beTrue()
            end
        },

        {
            name = "Leaves collisions disabled after teleporting",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableCollisions( false )
                physObj:SetPos( Vector( 10, 20, 30 ), true )

                local collisionEnabled = physObj:IsCollisionEnabled()
                expect( collisionEnabled ).to.beFalse()
            end
        },

        {
            name = "Errors when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetPos( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetPos' (Vector expected, got nil)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetPos()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetPos' (Vector expected, got no value)" )
            end
        },

        {
            name = "Errors when given a number",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetPos( 5 )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetPos' (Vector expected, got number)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:SetPos( Vector( 1, 2, 3 ) )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
