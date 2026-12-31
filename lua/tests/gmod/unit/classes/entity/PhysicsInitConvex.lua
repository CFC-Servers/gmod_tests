local cube = {
    Vector( -10, -10, -10 ),
    Vector( -10, -10, 10 ),
    Vector( -10, 10, -10 ),
    Vector( -10, 10, 10 ),
    Vector( 10, -10, -10 ),
    Vector( 10, -10, 10 ),
    Vector( 10, 10, -10 ),
    Vector( 10, 10, 10 )
}

--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:PhysicsInitConvex",

    beforeAll = function()
        scripted_ents.Register( { Type = "anim", Base = "base_anim" }, "gmod_tests_physics_init_convex" )
    end,

    beforeEach = function( state )
        state.cube = state.addEntity( "gmod_tests_physics_init_convex", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.PhysicsInitConvex ).to.beA( "function" )
            end
        },

        {
            name = "Makes a solid shape around the points and returns true",
            func = function( state )
                local success = state.cube:PhysicsInitConvex( cube, "metal" )
                expect( success ).to.beTrue()

                local physObj = state.cube:GetPhysicsObject()
                expect( physObj:GetVolume() ).to.aboutEqual( 20 * 20 * 20, 1 )
                expect( physObj:GetMaterial() ).to.equal( "metal" )
            end
        },

        {
            name = "Sets the collision bounds to the shape",
            func = function( state )
                state.cube:PhysicsInitConvex( cube )

                local boundsMin, boundsMax = state.cube:GetCollisionBounds()
                expect( boundsMin:Distance( Vector( -10, -10, -10 ) ) ).to.aboutEqual( 0, 0.01 )
                expect( boundsMax:Distance( Vector( 10, 10, 10 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Does not make a new entity solid or movable, unlike PhysicsInit",
            func = function( state )
                state.cube:PhysicsInitConvex( cube )

                expect( state.cube:GetSolid() ).to.equal( SOLID_NONE )
                expect( state.cube:GetMoveType() ).to.equal( MOVETYPE_NONE )
            end
        },

        {
            name = "Has a mass of 1 for every size",
            func = function( state )
                state.cube:PhysicsInitConvex( cube, "metal" )
                expect( state.cube:GetPhysicsObject():GetMass() ).to.equal( 1 )

                local largeCube = {}
                for i, point in ipairs( cube ) do
                    largeCube[i] = point * 3
                end

                state.cube:PhysicsInitConvex( largeCube, "metal" )
                expect( state.cube:GetPhysicsObject():GetVolume() ).to.aboutEqual( 8000 * 27, 10 )
                expect( state.cube:GetPhysicsObject():GetMass() ).to.equal( 1 )
            end
        },

        {
            name = "Ignores points inside of the shape",
            func = function( state )
                local points = table.Copy( cube )
                table.insert( points, Vector( 1, 2, 3 ) )

                state.cube:PhysicsInitConvex( cube )
                local cubeVertexCount = #state.cube:GetPhysicsObject():GetMesh()

                state.cube:PhysicsInitConvex( points )
                local physObj = state.cube:GetPhysicsObject()

                expect( physObj:GetVolume() ).to.aboutEqual( 8000, 1 )
                expect( #physObj:GetMesh() ).to.equal( cubeVertexCount )
            end
        },

        {
            name = "Prints an error but still ignores every point after a value that isn't a vector",
            func = function( state )
                local errors = {}
                hook.Add( "OnLuaError", "gmod_tests", function( message )
                    table.insert( errors, message )
                end )

                local points = table.Copy( cube )
                table.insert( points, 8, "not a vector" )

                local success = state.cube:PhysicsInitConvex( points )
                expect( success ).to.beTrue()
                expect( errors ).to.deepEqual( { "GetTableMember: Invalid type string, expecting vector" } )

                local volumeWithoutLastCorner = 8000 * 5 / 6
                expect( state.cube:GetPhysicsObject():GetVolume() ).to.aboutEqual( volumeWithoutLastCorner, 1 )
            end
        },

        {
            name = "Ignores every point after a nil without an error",
            func = function( state )
                local errors = {}
                hook.Add( "OnLuaError", "gmod_tests", function( message )
                    table.insert( errors, message )
                end )

                local points = table.Copy( cube )
                points[7] = nil

                local success = state.cube:PhysicsInitConvex( points )
                expect( success ).to.beTrue()
                expect( errors ).to.deepEqual( {} )
                expect( state.cube:GetPhysicsObject():GetVolume() ).to.aboutEqual( 4000, 1 )
            end
        },

        {
            name = "Returns false for mesh vertices, unlike PhysicsFromMesh",
            func = function( state )
                local vertices = {}
                for i, point in ipairs( cube ) do
                    vertices[i] = { pos = point }
                end

                local success = state.cube:PhysicsInitConvex( vertices )
                expect( success ).to.beFalse()
            end
        },

        {
            name = "Returns false and keeps the previous physics object when the points are too few or flat",
            func = function( state )
                state.cube:PhysicsInitConvex( cube )
                local previous = state.cube:GetPhysicsObject()

                local empty = state.cube:PhysicsInitConvex( {} )
                expect( empty ).to.beFalse()

                local triangle = state.cube:PhysicsInitConvex( { cube[1], cube[2], cube[3] } )
                expect( triangle ).to.beFalse()

                local flatSquare = state.cube:PhysicsInitConvex( { cube[1], cube[2], cube[3], cube[4] } )
                expect( flatSquare ).to.beFalse()

                expect( previous ).to.beValid()
                expect( state.cube:GetPhysicsObject() ).to.equal( previous )
            end
        },

        {
            name = "Returns false instead of throwing an error without a table",
            func = function( state )
                local missing = state.cube:PhysicsInitConvex()
                expect( missing ).to.beFalse()

                local text = state.cube:PhysicsInitConvex( "cube" )
                expect( text ).to.beFalse()
            end
        },

        {
            name = "Moves the center of mass to the given position",
            func = function( state )
                state.cube:PhysicsInitConvex( cube, "metal", Vector( 1, 2, 3 ) )

                local massCenter = state.cube:GetPhysicsObject():GetMassCenter()
                expect( massCenter:Distance( Vector( 1, 2, 3 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Falls without its entity until the entity has MOVETYPE_VPHYSICS",
            async = true,
            coroutine = true,
            func = function( state )
                state.cube:PhysicsInitConvex( cube )

                local physObj = state.cube:GetPhysicsObject()
                physObj:Wake()

                WaitForTicks( 20 )
                expect( physObj:GetPos().z ).to.beLessThan( 990 )
                expect( state.cube:GetPos().z ).to.equal( 1000 )

                state.cube:SetMoveType( MOVETYPE_VPHYSICS )

                WaitForTicks( 5 )
                expect( state.cube:GetPos().z ).to.beLessThan( 990 )

                done()
            end
        }
    }
} )
