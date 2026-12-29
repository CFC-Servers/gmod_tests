--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetMesh",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetMesh ).to.beA( "function" )
            end
        },

        {
            name = "Returns 3 vertices for each of a box's 12 triangles",
            func = function( state )
                state.ent:PhysicsInitBox( Vector( -1, -2, -3 ), Vector( 4, 5, 6 ), "wood" )

                local physObj = state.ent:GetPhysicsObject()
                local mesh = physObj:GetMesh()
                expect( #mesh ).to.equal( 36 )
            end
        },

        {
            name = "Returns a table with a position for each vertex",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local mesh = physObj:GetMesh()
                local vertex = mesh[1]
                expect( vertex ).to.beA( "table" )
                expect( vertex.pos ).to.beA( "Vector" )
            end
        },

        {
            name = "Returns local positions",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local before = physObj:GetMesh()[1].pos

                physObj:SetPos( Vector( 100, 200, 300 ) )

                local after = physObj:GetMesh()[1].pos
                expect( after.x ).to.aboutEqual( before.x, 0.01 )
                expect( after.y ).to.aboutEqual( before.y, 0.01 )
                expect( after.z ).to.aboutEqual( before.z, 0.01 )
            end
        },

        {
            name = "Includes the triangles of every convex",
            func = function( state )
                state.ent:PhysicsInitMultiConvex( {
                    { Vector( 0, 0, 0 ), Vector( 10, 0, 0 ), Vector( 0, 10, 0 ), Vector( 0, 0, 10 ) },
                    { Vector( 20, 0, 0 ), Vector( 30, 0, 0 ), Vector( 20, 10, 0 ), Vector( 20, 0, 10 ) }
                } )

                local physObj = state.ent:GetPhysicsObject()
                local mesh = physObj:GetMesh()
                expect( #mesh ).to.equal( 24 )
            end
        },

        {
            name = "Returns nil for a sphere",
            func = function( state )
                state.ent:PhysicsInitSphere( 10, "metal" )

                local physObj = state.ent:GetPhysicsObject()
                local mesh = physObj:GetMesh()
                expect( mesh ).to.beNil()
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:GetMesh()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
