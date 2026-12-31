local function makeCube( center )
    return {
        center + Vector( -10, -10, -10 ),
        center + Vector( -10, -10, 10 ),
        center + Vector( -10, 10, -10 ),
        center + Vector( -10, 10, 10 ),
        center + Vector( 10, -10, -10 ),
        center + Vector( 10, -10, 10 ),
        center + Vector( 10, 10, -10 ),
        center + Vector( 10, 10, 10 )
    }
end

local leftCube = makeCube( Vector( 0, 0, 0 ) )
local rightCube = makeCube( Vector( 50, 0, 0 ) )

--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:PhysicsInitMultiConvex",

    beforeAll = function()
        scripted_ents.Register( { Type = "anim", Base = "base_anim" }, "gmod_tests_physics_init_multi_convex" )
    end,

    beforeEach = function( state )
        state.cubes = state.addEntity( "gmod_tests_physics_init_multi_convex", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.PhysicsInitMultiConvex ).to.beA( "function" )
            end
        },

        {
            name = "Makes one physics object out of several shapes and returns true",
            func = function( state )
                local success = state.cubes:PhysicsInitMultiConvex( { leftCube, rightCube }, "metal" )
                expect( success ).to.beTrue()
                expect( state.cubes:GetPhysicsObjectCount() ).to.equal( 1 )

                local physObj = state.cubes:GetPhysicsObject()
                expect( #physObj:GetMeshConvexes() ).to.equal( 2 )
                expect( physObj:GetVolume() ).to.aboutEqual( 16000, 1 )
            end
        },

        {
            name = "Sets the collision bounds around all of the shapes",
            func = function( state )
                state.cubes:PhysicsInitMultiConvex( { leftCube, rightCube } )

                local boundsMin, boundsMax = state.cubes:GetCollisionBounds()
                expect( boundsMin:Distance( Vector( -10, -10, -10 ) ) ).to.aboutEqual( 0, 0.01 )
                expect( boundsMax:Distance( Vector( 60, 10, 10 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Puts the center of mass between the shapes",
            func = function( state )
                state.cubes:PhysicsInitMultiConvex( { leftCube, rightCube } )

                local massCenter = state.cubes:GetPhysicsObject():GetMassCenter()
                expect( massCenter:Distance( Vector( 25, 0, 0 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Moves the center of mass to the given position",
            func = function( state )
                state.cubes:PhysicsInitMultiConvex( { leftCube, rightCube }, "metal", Vector( 1, 2, 3 ) )

                local massCenter = state.cubes:GetPhysicsObject():GetMassCenter()
                expect( massCenter:Distance( Vector( 1, 2, 3 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Uses the default material without one",
            func = function( state )
                state.cubes:PhysicsInitMultiConvex( { leftCube, rightCube } )
                expect( state.cubes:GetPhysicsObject():GetMaterial() ).to.equal( "default" )
            end
        },

        {
            name = "Stops things that land on a shape, but lets them fall through the gap between the shapes",
            async = true,
            coroutine = true,
            func = function( state )
                state.cubes:PhysicsInitMultiConvex( { leftCube, rightCube } )
                state.cubes:SetSolid( SOLID_VPHYSICS )
                state.cubes:GetPhysicsObject():EnableMotion( false )

                local addSmallBox = function( origin )
                    local smallBox = state.addEntity( "gmod_tests_physics_init_multi_convex", nil, { origin = origin } )
                    smallBox:PhysicsInitBox( Vector( -5, -5, -5 ), Vector( 5, 5, 5 ), "metal" )
                    smallBox:GetPhysicsObject():Wake()

                    return smallBox
                end

                local aboveShape = addSmallBox( "0 0 1030" )
                local aboveGap = addSmallBox( "25 0 1030" )

                WaitForTicks( 50 )
                expect( aboveShape:GetPos().z ).to.aboutEqual( 1015, 1 )
                expect( aboveGap:GetPos().z ).to.beLessThan( 980 )

                done()
            end
        },

        {
            name = "Does not make a new entity solid or movable, unlike PhysicsInit",
            func = function( state )
                state.cubes:PhysicsInitMultiConvex( { leftCube, rightCube } )

                expect( state.cubes:GetSolid() ).to.equal( SOLID_NONE )
                expect( state.cubes:GetMoveType() ).to.equal( MOVETYPE_NONE )
            end
        },

        {
            name = "Counts the volume of overlapping shapes twice",
            func = function( state )
                state.cubes:PhysicsInitMultiConvex( { leftCube, leftCube } )
                expect( state.cubes:GetPhysicsObject():GetVolume() ).to.aboutEqual( 16000, 1 )
            end
        },

        {
            name = "Skips shapes that are flat or empty as long as another one is solid",
            func = function( state )
                local flatSquare = { leftCube[1], leftCube[2], leftCube[3], leftCube[4] }

                local success = state.cubes:PhysicsInitMultiConvex( { {}, flatSquare, rightCube } )
                expect( success ).to.beTrue()
                expect( #state.cubes:GetPhysicsObject():GetMeshConvexes() ).to.equal( 1 )
            end
        },

        {
            name = "Prints an error but still ignores every point of a shape after a value that isn't a vector",
            func = function( state )
                local errors = {}
                hook.Add( "OnLuaError", "gmod_tests", function( message )
                    table.insert( errors, message )
                end )

                local brokenCube = table.Copy( leftCube )
                table.insert( brokenCube, 8, "not a vector" )

                local success = state.cubes:PhysicsInitMultiConvex( { brokenCube, rightCube } )
                expect( success ).to.beTrue()
                expect( errors ).to.deepEqual( { "GetTableMember: Invalid type string, expecting vector" } )

                local volumeWithoutLastCorner = 8000 * 5 / 6
                expect( state.cubes:GetPhysicsObject():GetVolume() ).to.aboutEqual( volumeWithoutLastCorner + 8000, 1 )
            end
        },

        {
            name = "Silently ignores every shape after a value that isn't a table",
            func = function( state )
                local errors = {}
                hook.Add( "OnLuaError", "gmod_tests", function( message )
                    table.insert( errors, message )
                end )

                local success = state.cubes:PhysicsInitMultiConvex( { leftCube, "not a shape", rightCube } )
                expect( success ).to.beTrue()
                expect( errors ).to.deepEqual( {} )
                expect( #state.cubes:GetPhysicsObject():GetMeshConvexes() ).to.equal( 1 )

                local _, boundsMax = state.cubes:GetCollisionBounds()
                expect( boundsMax.x ).to.aboutEqual( 10, 0.01 )
            end
        },

        {
            name = "Returns false and keeps the previous physics object without a solid shape",
            func = function( state )
                state.cubes:PhysicsInitMultiConvex( { leftCube, rightCube } )
                local previous = state.cubes:GetPhysicsObject()

                local noShapes = state.cubes:PhysicsInitMultiConvex( {} )
                expect( noShapes ).to.beFalse()

                local emptyShape = state.cubes:PhysicsInitMultiConvex( { {} } )
                expect( emptyShape ).to.beFalse()

                expect( previous ).to.beValid()
                expect( state.cubes:GetPhysicsObject() ).to.equal( previous )
            end
        },

        {
            name = "Returns false for a single list of points that would work with PhysicsInitConvex",
            func = function( state )
                local success = state.cubes:PhysicsInitMultiConvex( leftCube )
                expect( success ).to.beFalse()
                expect( state.cubes:GetPhysicsObject() ).to.beInvalid()
            end
        }
    }
} )
