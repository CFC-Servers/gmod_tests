--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:ComputeShadowControl",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.ComputeShadowControl ).to.beA( "function" )
            end
        },

        {
            name = "Sets the velocity needed to arrive in the given time",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:ComputeShadowControl( {
                    secondstoarrive = 1,
                    pos = Vector( 100, 0, 0 ),
                    angle = Angle( 0, 90, 0 ),
                    maxangular = 5000,
                    maxangulardamp = 10000,
                    maxspeed = 1000000,
                    maxspeeddamp = 10000,
                    dampfactor = 0.8,
                    teleportdistance = 0,
                    delta = engine.TickInterval()
                } )

                local velocity = physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( 100, 0.1 )
                expect( velocity.y ).to.aboutEqual( 0, 0.1 )
                expect( velocity.z ).to.aboutEqual( 0, 0.1 )

                local spin = physObj:GetAngleVelocity()
                expect( spin.x ).to.aboutEqual( 0, 0.1 )
                expect( spin.y ).to.aboutEqual( 0, 0.1 )
                expect( spin.z ).to.aboutEqual( 90, 0.1 )
            end
        },

        {
            name = "Doubles the velocity when there is half as much time",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:ComputeShadowControl( {
                    secondstoarrive = 0.5,
                    pos = Vector( 100, 0, 0 ),
                    angle = Angle( 0, 90, 0 ),
                    maxangular = 5000,
                    maxangulardamp = 10000,
                    maxspeed = 1000000,
                    maxspeeddamp = 10000,
                    dampfactor = 0.8,
                    teleportdistance = 0,
                    delta = engine.TickInterval()
                } )

                local velocity = physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( 200, 0.1 )
            end
        },

        {
            name = "Limits the change in speed to maxspeed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:ComputeShadowControl( {
                    secondstoarrive = 1,
                    pos = Vector( 100, 0, 0 ),
                    angle = Angle( 0, 90, 0 ),
                    maxangular = 5000,
                    maxangulardamp = 10000,
                    maxspeed = 10,
                    maxspeeddamp = 10000,
                    dampfactor = 0.8,
                    teleportdistance = 0,
                    delta = engine.TickInterval()
                } )

                local velocity = physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( 10, 0.1 )
            end
        },

        {
            name = "Limits the change in spin to maxangular",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:ComputeShadowControl( {
                    secondstoarrive = 1,
                    pos = Vector( 100, 0, 0 ),
                    angle = Angle( 0, 90, 0 ),
                    maxangular = 10,
                    maxangulardamp = 10000,
                    maxspeed = 1000000,
                    maxspeeddamp = 10000,
                    dampfactor = 0.8,
                    teleportdistance = 0,
                    delta = engine.TickInterval()
                } )

                local spin = physObj:GetAngleVelocity()
                expect( spin.z ).to.aboutEqual( 10, 0.1 )
            end
        },

        {
            name = "Removes some of the current velocity based on dampfactor",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetVelocityInstantaneous( Vector( 0, 100, 0 ) )
                physObj:ComputeShadowControl( {
                    secondstoarrive = 1,
                    pos = Vector( 0, 0, 0 ),
                    angle = Angle( 0, 0, 0 ),
                    maxangular = 5000,
                    maxangulardamp = 10000,
                    maxspeed = 1000000,
                    maxspeeddamp = 10000,
                    dampfactor = 0.8,
                    teleportdistance = 0,
                    delta = engine.TickInterval()
                } )

                local velocity = physObj:GetVelocity()
                expect( velocity.y ).to.aboutEqual( 20, 0.1 )
            end
        },

        {
            name = "Teleports when the target is further away than teleportdistance",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:ComputeShadowControl( {
                    secondstoarrive = 1,
                    pos = Vector( 100, 0, 0 ),
                    angle = Angle( 0, 90, 0 ),
                    maxangular = 5000,
                    maxangulardamp = 10000,
                    maxspeed = 1000000,
                    maxspeeddamp = 10000,
                    dampfactor = 0.8,
                    teleportdistance = 50,
                    delta = engine.TickInterval()
                } )

                local pos = physObj:GetPos()
                expect( pos.x ).to.aboutEqual( 100, 0.01 )
                expect( pos.y ).to.aboutEqual( 0, 0.01 )
                expect( pos.z ).to.aboutEqual( 0, 0.01 )

                local velocity = physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( 0, 0.1 )
            end
        },

        {
            name = "Doesn't teleport when the target is closer than teleportdistance",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:ComputeShadowControl( {
                    secondstoarrive = 1,
                    pos = Vector( 100, 0, 0 ),
                    angle = Angle( 0, 90, 0 ),
                    maxangular = 5000,
                    maxangulardamp = 10000,
                    maxspeed = 1000000,
                    maxspeeddamp = 10000,
                    dampfactor = 0.8,
                    teleportdistance = 200,
                    delta = engine.TickInterval()
                } )

                local pos = physObj:GetPos()
                expect( pos.x ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Moves towards the world origin when pos is missing",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetPos( Vector( 50, 0, 0 ) )
                physObj:ComputeShadowControl( {
                    secondstoarrive = 1,
                    angle = Angle( 0, 90, 0 ),
                    maxangular = 5000,
                    maxangulardamp = 10000,
                    maxspeed = 1000000,
                    maxspeeddamp = 10000,
                    dampfactor = 0.8,
                    teleportdistance = 0,
                    delta = engine.TickInterval()
                } )

                local velocity = physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( -50, 0.1 )
            end
        },

        {
            name = "Turns towards a zero angle when angle is missing",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetAngles( Angle( 0, 45, 0 ) )
                physObj:ComputeShadowControl( {
                    secondstoarrive = 1,
                    pos = Vector( 100, 0, 0 ),
                    maxangular = 5000,
                    maxangulardamp = 10000,
                    maxspeed = 1000000,
                    maxspeeddamp = 10000,
                    dampfactor = 0.8,
                    teleportdistance = 0,
                    delta = engine.TickInterval()
                } )

                local spin = physObj:GetAngleVelocity()
                expect( spin.z ).to.aboutEqual( -45, 0.1 )
            end
        },

        {
            name = "Doesn't wake a sleeping object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Sleep()
                physObj:ComputeShadowControl( {
                    secondstoarrive = 1,
                    pos = Vector( 100, 0, 0 ),
                    angle = Angle( 0, 90, 0 ),
                    maxangular = 5000,
                    maxangulardamp = 10000,
                    maxspeed = 1000000,
                    maxspeeddamp = 10000,
                    dampfactor = 0.8,
                    teleportdistance = 0,
                    delta = engine.TickInterval()
                } )

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beTrue()
            end
        },

        {
            name = "Moves the object to the target when called every tick",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableCollisions( false )

                hook.Add( "Tick", "gmod_tests_shadowcontrol", function()
                    physObj:Wake()
                    physObj:ComputeShadowControl( {
                        secondstoarrive = 0.1,
                        pos = Vector( 100, 0, 0 ),
                        angle = Angle( 0, 90, 0 ),
                        maxangular = 5000,
                        maxangulardamp = 10000,
                        maxspeed = 1000000,
                        maxspeeddamp = 10000,
                        dampfactor = 0.8,
                        teleportdistance = 0,
                        delta = engine.TickInterval()
                    } )
                end )

                WaitForTicks( 60 )

                local pos = physObj:GetPos()
                expect( pos.x ).to.aboutEqual( 100, 2 )
                expect( pos.y ).to.aboutEqual( 0, 2 )
                expect( pos.z ).to.aboutEqual( 0, 2 )

                local angles = physObj:GetAngles()
                expect( angles.y ).to.aboutEqual( 90, 2 )

                done()
            end,
            cleanup = function()
                hook.Remove( "Tick", "gmod_tests_shadowcontrol" )
            end
        },

        {
            name = "Errors when secondstoarrive is 0",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:ComputeShadowControl( { secondstoarrive = 0 } )
                end

                expect( subject ).to.err()
            end
        },

        {
            name = "Errors when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:ComputeShadowControl( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'ComputeShadowControl' (table expected, got nil)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:ComputeShadowControl()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'ComputeShadowControl' (table expected, got no value)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:ComputeShadowControl( {} )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
