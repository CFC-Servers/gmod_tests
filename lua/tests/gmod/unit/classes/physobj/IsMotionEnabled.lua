--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:IsMotionEnabled",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.IsMotionEnabled ).to.beA( "function" )
            end
        },

        {
            name = "Returns true for a newly spawned prop",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local motionEnabled = physObj:IsMotionEnabled()
                expect( motionEnabled ).to.beTrue()
            end
        },

        {
            name = "Returns false for a frozen object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( false )

                local motionEnabled = physObj:IsMotionEnabled()
                expect( motionEnabled ).to.beFalse()
            end
        },

        {
            name = "Returns true for the world, even though it can't move",
            func = function()
                local physObj = game.GetWorld():GetPhysicsObject()

                local motionEnabled = physObj:IsMotionEnabled()
                expect( motionEnabled ).to.beTrue()
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:IsMotionEnabled()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
