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
        }
    }
}, { shouldSpawn = true } )
