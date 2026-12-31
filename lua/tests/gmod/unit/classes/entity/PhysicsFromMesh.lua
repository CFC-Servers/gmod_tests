local triangle = {
    Vector( 0, 0, 0 ),
    Vector( 100, 0, 0 ),
    Vector( 0, 100, 0 )
}

local floor = {
    Vector( -50, -50, 0 ),
    Vector( -50, 50, 0 ),
    Vector( 50, 50, 0 ),

    Vector( -50, -50, 0 ),
    Vector( 50, 50, 0 ),
    Vector( 50, -50, 0 )
}

--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:PhysicsFromMesh",

    beforeAll = function()
        scripted_ents.Register( { Type = "anim", Base = "base_anim" }, "gmod_tests_physics_from_mesh" )
    end,

    beforeEach = function( state )
        state.sheet = state.addEntity( "gmod_tests_physics_from_mesh", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.PhysicsFromMesh ).to.beA( "function" )
            end
        },

        {
            name = "Makes a physics object without volume and returns true",
            func = function( state )
                local success = state.sheet:PhysicsFromMesh( triangle, "metal" )
                expect( success ).to.beTrue()

                local physObj = state.sheet:GetPhysicsObject()
                expect( physObj:GetVolume() ).to.equal( 0 )
                expect( physObj:GetMass() ).to.equal( 1 )
                expect( physObj:GetMaterial() ).to.equal( "metal" )
            end
        },

        {
            name = "Uses the position of mesh vertices",
            func = function( state )
                local success = state.sheet:PhysicsFromMesh( {
                    { pos = triangle[1] },
                    { pos = triangle[2] },
                    { pos = triangle[3] }
                } )

                expect( success ).to.beTrue()

                local _, boundsMax = state.sheet:GetCollisionBounds()
                expect( boundsMax.x ).to.aboutEqual( 100, 0.5 )
                expect( boundsMax.y ).to.aboutEqual( 100, 0.5 )
            end
        },

        {
            name = "Does not make a new entity solid or movable, unlike PhysicsInit",
            func = function( state )
                state.sheet:PhysicsFromMesh( triangle )

                expect( state.sheet:GetSolid() ).to.equal( SOLID_NONE )
                expect( state.sheet:GetMoveType() ).to.equal( MOVETYPE_NONE )
            end
        },

        {
            name = "Stops things from falling through",
            async = true,
            coroutine = true,
            func = function( state )
                state.sheet:PhysicsFromMesh( floor )
                state.sheet:SetSolid( SOLID_VPHYSICS )
                state.sheet:GetPhysicsObject():EnableMotion( false )

                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl", { origin = "0 0 1030" } )
                crate:GetPhysicsObject():Wake()

                WaitForTicks( 60 )
                expect( crate:GetPos().z ).to.beGreaterThan( 1010 )

                done()
            end
        },

        {
            name = "Ignores leftover vertices that don't make a whole triangle",
            func = function( state )
                local vertices = { triangle[1], triangle[2], triangle[3], Vector( 0, 0, 500 ) }

                local success = state.sheet:PhysicsFromMesh( vertices )
                expect( success ).to.beTrue()

                local _, boundsMax = state.sheet:GetCollisionBounds()
                expect( boundsMax.z ).to.beLessThan( 10 )
            end
        },

        {
            name = "Returns false and keeps the previous physics object without a whole triangle",
            func = function( state )
                state.sheet:PhysicsFromMesh( triangle )
                local previous = state.sheet:GetPhysicsObject()

                local empty = state.sheet:PhysicsFromMesh( {} )
                expect( empty ).to.beFalse()

                local line = state.sheet:PhysicsFromMesh( { triangle[1], triangle[2] } )
                expect( line ).to.beFalse()

                expect( previous ).to.beValid()
                expect( state.sheet:GetPhysicsObject() ).to.equal( previous )
            end
        },

        {
            name = "Returns false instead of throwing an error without a table",
            func = function( state )
                local missing = state.sheet:PhysicsFromMesh()
                expect( missing ).to.beFalse()
            end
        },

        {
            name = "Silently ignores every triangle after a value that isn't a vector",
            func = function( state )
                local errors = {}
                hook.Add( "OnLuaError", "gmod_tests", function( message )
                    table.insert( errors, message )
                end )

                state.sheet:PhysicsFromMesh( floor )
                local floorVertexCount = #state.sheet:GetPhysicsObject():GetMesh()

                local vertices = table.Copy( floor )
                vertices[5] = "not a vector"

                local success = state.sheet:PhysicsFromMesh( vertices )
                expect( success ).to.beTrue()
                expect( errors ).to.deepEqual( {} )
                expect( #state.sheet:GetPhysicsObject():GetMesh() ).to.equal( floorVertexCount / 2 )
            end
        },

        {
            name = "Uses the default material without one",
            func = function( state )
                state.sheet:PhysicsFromMesh( triangle )
                expect( state.sheet:GetPhysicsObject():GetMaterial() ).to.equal( "default" )
            end
        },

        {
            name = "Moves the center of mass to the given position",
            func = function( state )
                state.sheet:PhysicsFromMesh( triangle, "metal", Vector( 1, 2, 3 ) )

                local massCenter = state.sheet:GetPhysicsObject():GetMassCenter()
                expect( massCenter:Distance( Vector( 1, 2, 3 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        }
    }
} )
