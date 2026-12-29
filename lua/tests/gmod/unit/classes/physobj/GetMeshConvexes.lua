--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetMeshConvexes",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetMeshConvexes ).to.beA( "function" )
            end
        },

        {
            name = "Returns a single convex for a box",
            func = function( state )
                state.ent:PhysicsInitBox( Vector( -1, -2, -3 ), Vector( 4, 5, 6 ), "wood" )

                local physObj = state.ent:GetPhysicsObject()
                local convexes = physObj:GetMeshConvexes()
                expect( #convexes ).to.equal( 1 )
                expect( #convexes[1] ).to.equal( 36 )
            end
        },

        {
            name = "Returns each convex separately",
            func = function( state )
                state.ent:PhysicsInitMultiConvex( {
                    { Vector( 0, 0, 0 ), Vector( 10, 0, 0 ), Vector( 0, 10, 0 ), Vector( 0, 0, 10 ) },
                    { Vector( 20, 0, 0 ), Vector( 30, 0, 0 ), Vector( 20, 10, 0 ), Vector( 20, 0, 10 ) }
                } )

                local physObj = state.ent:GetPhysicsObject()
                local convexes = physObj:GetMeshConvexes()
                expect( #convexes ).to.equal( 2 )
                expect( #convexes[1] ).to.equal( 12 )
                expect( #convexes[2] ).to.equal( 12 )
            end
        },

        {
            name = "Returns a table with a position for each vertex",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local convexes = physObj:GetMeshConvexes()
                local vertex = convexes[1][1]
                expect( vertex ).to.beA( "table" )
                expect( vertex.pos ).to.beA( "Vector" )
            end
        },

        {
            name = "Returns nil for a sphere",
            func = function( state )
                state.ent:PhysicsInitSphere( 10, "metal" )

                local physObj = state.ent:GetPhysicsObject()
                local convexes = physObj:GetMeshConvexes()
                expect( convexes ).to.beNil()
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:GetMeshConvexes()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
