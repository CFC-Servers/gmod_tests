--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:Wake",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.Wake ).to.beA( "function" )
            end
        },

        {
            name = "Wakes a sleeping object immediately",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Sleep()
                physObj:Wake()

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beFalse()
            end
        },

        {
            name = "Does not unfreeze a frozen object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( false )
                physObj:Wake()

                local motionEnabled = physObj:IsMotionEnabled()
                expect( motionEnabled ).to.beFalse()
            end
        },

        {
            name = "Makes a sleeping object fall again",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableCollisions( false )
                physObj:Sleep()

                WaitForTicks( 5 )

                physObj:Wake()

                WaitForTicks( 20 )

                local height = physObj:GetPos().z
                expect( height ).to.beLessThan( -10 )

                done()
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:Wake()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
