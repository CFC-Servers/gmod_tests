--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:IsMoveable",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.IsMoveable ).to.beA( "function" )
            end
        },

        {
            name = "Returns true for a newly spawned prop",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local moveable = physObj:IsMoveable()
                expect( moveable ).to.beTrue()
            end
        },

        {
            name = "Returns false for a frozen object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( false )

                local moveable = physObj:IsMoveable()
                expect( moveable ).to.beFalse()
            end
        },

        {
            name = "Returns false for the world",
            func = function()
                local physObj = game.GetWorld():GetPhysicsObject()

                local moveable = physObj:IsMoveable()
                expect( moveable ).to.beFalse()
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:IsMoveable()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
