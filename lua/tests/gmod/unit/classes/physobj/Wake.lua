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
        }
    }
}, { shouldSpawn = true } )
