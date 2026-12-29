--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetName",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetName ).to.beA( "function" )
            end
        },

        {
            name = "Returns the model path for a prop",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local name = physObj:GetName()
                expect( name ).to.equal( "models/props_c17/oildrum001.mdl" )
            end
        },

        {
            name = "Returns the name of the function that made a sphere",
            func = function( state )
                state.ent:PhysicsInitSphere( 10, "metal" )

                local physObj = state.ent:GetPhysicsObject()
                local name = physObj:GetName()
                expect( name ).to.equal( "PhysicsInitSphere" )
            end
        },

        {
            name = "Returns the name of the function that made a box",
            func = function( state )
                state.ent:PhysicsInitBox( Vector( -1, -2, -3 ), Vector( 4, 5, 6 ), "wood" )

                local physObj = state.ent:GetPhysicsObject()
                local name = physObj:GetName()
                expect( name ).to.equal( "PhysicsInitBox" )
            end
        },

        {
            name = "Returns \"world\" for the world",
            func = function()
                local physObj = game.GetWorld():GetPhysicsObject()

                local name = physObj:GetName()
                expect( name ).to.equal( "world" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:GetName()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
