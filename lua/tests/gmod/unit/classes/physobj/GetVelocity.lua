--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetVelocity",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetVelocity ).to.beA( "function" )
            end
        },

        {
            name = "Returns a zero vector for a newly spawned prop",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local velocity = physObj:GetVelocity()
                expect( velocity ).to.equal( Vector( 0, 0, 0 ) )
            end
        },

        {
            name = "Returns a copy",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetVelocity( Vector( 1, 2, 3 ) )

                local copy = physObj:GetVelocity()
                copy.x = 99

                local velocity = physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( 1, 0.01 )
            end
        },

        {
            name = "Includes speed gained by falling",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableCollisions( false )

                WaitForTicks( 10 )

                local velocity = physObj:GetVelocity()
                expect( velocity.z ).to.beLessThan( -40 )
                expect( velocity.x ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Returns a zero vector for the world",
            func = function()
                local physObj = game.GetWorld():GetPhysicsObject()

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
                    physObj:GetVelocity()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
