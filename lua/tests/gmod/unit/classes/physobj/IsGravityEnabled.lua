--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:IsGravityEnabled",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.IsGravityEnabled ).to.beA( "function" )
            end
        },

        {
            name = "Returns true for a newly spawned prop",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local gravityEnabled = physObj:IsGravityEnabled()
                expect( gravityEnabled ).to.beTrue()
            end
        },

        {
            name = "Returns false once gravity is disabled",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )

                local gravityEnabled = physObj:IsGravityEnabled()
                expect( gravityEnabled ).to.beFalse()
            end
        },

        {
            name = "Returns true for a frozen object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( false )

                local gravityEnabled = physObj:IsGravityEnabled()
                expect( gravityEnabled ).to.beTrue()
            end
        },

        {
            name = "Returns false for the world",
            func = function()
                local physObj = game.GetWorld():GetPhysicsObject()

                local gravityEnabled = physObj:IsGravityEnabled()
                expect( gravityEnabled ).to.beFalse()
            end
        }
    }
}, { shouldSpawn = true } )
