--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:IsDragEnabled",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.IsDragEnabled ).to.beA( "function" )
            end
        },

        {
            name = "Returns true for a newly spawned prop",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local dragEnabled = physObj:IsDragEnabled()
                expect( dragEnabled ).to.beTrue()
            end
        },

        {
            name = "Returns false once drag is disabled",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableDrag( false )

                local dragEnabled = physObj:IsDragEnabled()
                expect( dragEnabled ).to.beFalse()
            end
        },

        {
            name = "Returns true for a frozen object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( false )

                local dragEnabled = physObj:IsDragEnabled()
                expect( dragEnabled ).to.beTrue()
            end
        },

        {
            name = "Returns false for the world",
            func = function()
                local physObj = game.GetWorld():GetPhysicsObject()

                local dragEnabled = physObj:IsDragEnabled()
                expect( dragEnabled ).to.beFalse()
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:IsDragEnabled()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
