--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:Sleep",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.Sleep ).to.beA( "function" )
            end
        },

        {
            name = "Puts the object to sleep immediately",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Wake()
                physObj:Sleep()

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beTrue()
            end
        },

        {
            name = "Keeps a sleeping object asleep",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Sleep()
                physObj:Sleep()

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beTrue()
            end
        },

        {
            name = "Works on a frozen object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Wake()
                physObj:EnableMotion( false )
                physObj:Sleep()

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beTrue()
            end
        },

        {
            name = "Keeps the object in the air",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableCollisions( false )
                physObj:Sleep()

                WaitForTicks( 20 )

                local height = physObj:GetPos().z
                expect( height ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Discards the velocity on the next tick",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetVelocity( Vector( 100, 0, 0 ) )
                physObj:EnableGravity( false )

                WaitForTicks( 5 )

                physObj:Sleep()

                WaitForTicks( 5 )

                local velocity = physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( 0, 0.01 )
                expect( velocity.y ).to.aboutEqual( 0, 0.01 )
                expect( velocity.z ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:Sleep()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
