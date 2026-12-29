--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:IsAsleep",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.IsAsleep ).to.beA( "function" )
            end
        },

        {
            name = "Returns false for an awake object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Wake()

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beFalse()
            end
        },

        {
            name = "Returns true for a sleeping object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Sleep()

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beTrue()
            end
        },

        {
            name = "Returns false once a sleeping object is given a velocity",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Sleep()
                physObj:SetVelocity( Vector( 0, 0, 10 ) )

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beFalse()
            end
        },

        {
            name = "Returns true for the world",
            func = function()
                local physObj = game.GetWorld():GetPhysicsObject()

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beTrue()
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:IsAsleep()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
