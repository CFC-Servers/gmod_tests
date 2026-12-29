--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:SetAngles",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.SetAngles ).to.beA( "function" )
            end
        },

        {
            name = "Rotates the physics object immediately",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetAngles( Angle( 10, 20, 30 ) )

                local angles = physObj:GetAngles()
                expect( angles.p ).to.aboutEqual( 10, 0.01 )
                expect( angles.y ).to.aboutEqual( 20, 0.01 )
                expect( angles.r ).to.aboutEqual( 30, 0.01 )
            end
        },

        {
            name = "Rotates the entity on the next tick",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableDrag( false )
                physObj:SetAngles( Angle( 10, 20, 30 ) )

                local anglesBefore = state.ent:GetAngles()
                expect( anglesBefore.y ).to.aboutEqual( 0, 0.01 )

                WaitForTicks( 3 )

                local anglesAfter = state.ent:GetAngles()
                expect( anglesAfter.p ).to.aboutEqual( 10, 0.01 )
                expect( anglesAfter.y ).to.aboutEqual( 20, 0.01 )
                expect( anglesAfter.r ).to.aboutEqual( 30, 0.01 )

                done()
            end
        },

        {
            name = "Doesn't rotate the entity while the physics object is asleep",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Sleep()
                physObj:SetAngles( Angle( 10, 20, 30 ) )

                WaitForTicks( 3 )

                local physAngles = physObj:GetAngles()
                expect( physAngles.y ).to.aboutEqual( 20, 0.01 )

                local entAngles = state.ent:GetAngles()
                expect( entAngles.y ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Keeps the position",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetPos( Vector( 10, 20, 30 ) )
                physObj:SetAngles( Angle( 10, 20, 30 ) )

                local pos = physObj:GetPos()
                expect( pos.x ).to.aboutEqual( 10, 0.01 )
                expect( pos.y ).to.aboutEqual( 20, 0.01 )
                expect( pos.z ).to.aboutEqual( 30, 0.01 )
            end
        },

        {
            name = "Rotates a frozen object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( false )
                physObj:SetAngles( Angle( 10, 20, 30 ) )

                local angles = physObj:GetAngles()
                expect( angles.y ).to.aboutEqual( 20, 0.01 )
            end
        },

        {
            name = "Doesn't wake a sleeping object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Sleep()
                physObj:SetAngles( Angle( 10, 20, 30 ) )

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beTrue()
            end
        },

        {
            name = "Errors when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetAngles( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetAngles' (Angle expected, got nil)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetAngles()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetAngles' (Angle expected, got no value)" )
            end
        },

        {
            name = "Errors when given a number",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetAngles( 5 )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetAngles' (Angle expected, got number)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:SetAngles( Angle( 1, 2, 3 ) )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
