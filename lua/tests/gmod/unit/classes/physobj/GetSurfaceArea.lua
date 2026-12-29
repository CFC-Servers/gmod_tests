--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetSurfaceArea",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetSurfaceArea ).to.beA( "function" )
            end
        },

        {
            name = "Returns the surface area of a box",
            func = function( state )
                state.ent:PhysicsInitBox( Vector( -1, -2, -3 ), Vector( 4, 5, 6 ), "wood" )

                local physObj = state.ent:GetPhysicsObject()
                local area = physObj:GetSurfaceArea()
                expect( area ).to.aboutEqual( 2 * ( 5 * 7 + 7 * 9 + 9 * 5 ), 0.1 )
            end
        },

        {
            name = "Adds up the surface area of every convex",
            func = function( state )
                state.ent:PhysicsInitMultiConvex( {
                    { Vector( 0, 0, 0 ), Vector( 10, 0, 0 ), Vector( 0, 10, 0 ), Vector( 0, 0, 10 ) },
                    { Vector( 20, 0, 0 ), Vector( 30, 0, 0 ), Vector( 20, 10, 0 ), Vector( 20, 0, 10 ) }
                } )

                local physObj = state.ent:GetPhysicsObject()
                local rightTriangles = 3 * 10 * 10 / 2
                local slantedTriangle = math.sqrt( 3 ) / 4 * 200
                local area = physObj:GetSurfaceArea()
                expect( area ).to.aboutEqual( ( rightTriangles + slantedTriangle ) * 2, 0.1 )
            end
        },

        {
            name = "Returns nil for a sphere",
            func = function( state )
                state.ent:PhysicsInitSphere( 10, "metal" )

                local physObj = state.ent:GetPhysicsObject()
                local area = physObj:GetSurfaceArea()
                expect( area ).to.beNil()
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:GetSurfaceArea()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
