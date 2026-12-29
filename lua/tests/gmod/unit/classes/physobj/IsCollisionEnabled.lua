--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:IsCollisionEnabled",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.IsCollisionEnabled ).to.beA( "function" )
            end
        },

        {
            name = "Returns true for a newly spawned prop",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local collisionEnabled = physObj:IsCollisionEnabled()
                expect( collisionEnabled ).to.beTrue()
            end
        },

        {
            name = "Returns false once collisions are disabled",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableCollisions( false )

                local collisionEnabled = physObj:IsCollisionEnabled()
                expect( collisionEnabled ).to.beFalse()
            end
        },

        {
            name = "Returns true for the world",
            func = function()
                local physObj = game.GetWorld():GetPhysicsObject()

                local collisionEnabled = physObj:IsCollisionEnabled()
                expect( collisionEnabled ).to.beTrue()
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:IsCollisionEnabled()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
