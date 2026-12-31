--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:PhysicsInitSphere",

    beforeAll = function()
        scripted_ents.Register( { Type = "anim", Base = "base_anim" }, "gmod_tests_physics_init_sphere" )
    end,

    beforeEach = function( state )
        state.ball = state.addEntity( "gmod_tests_physics_init_sphere", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.PhysicsInitSphere ).to.beA( "function" )
            end
        },

        {
            name = "Makes a physics object with the given material and returns true",
            func = function( state )
                local success = state.ball:PhysicsInitSphere( 10, "metal" )
                expect( success ).to.beTrue()

                local physObj = state.ball:GetPhysicsObject()
                expect( physObj ).to.beValid()
                expect( physObj:GetMaterial() ).to.equal( "metal" )
            end
        },

        {
            name = "Sets the solid type to SOLID_VPHYSICS",
            func = function( state )
                state.ball:PhysicsInitSphere( 10 )

                expect( state.ball:GetSolid() ).to.equal( SOLID_VPHYSICS )
                expect( state.ball:GetMoveType() ).to.equal( MOVETYPE_VPHYSICS )
            end
        },

        {
            name = "Keeps the collision bounds of the model",
            func = function( state )
                local modelMins, modelMaxs = state.ball:GetCollisionBounds()
                state.ball:PhysicsInitSphere( 100 )

                local boundsMin, boundsMax = state.ball:GetCollisionBounds()
                expect( boundsMin ).to.equal( modelMins )
                expect( boundsMax ).to.equal( modelMaxs )
            end
        },

        {
            name = "Has a mass of 1 for every size",
            func = function( state )
                state.ball:PhysicsInitSphere( 1 )
                expect( state.ball:GetPhysicsObject():GetMass() ).to.equal( 1 )

                state.ball:PhysicsInitSphere( 100 )
                expect( state.ball:GetPhysicsObject():GetMass() ).to.equal( 1 )
            end
        },

        {
            name = "Makes a physics object without a volume, AABB or mesh",
            func = function( state )
                state.ball:PhysicsInitSphere( 10 )
                local physObj = state.ball:GetPhysicsObject()

                expect( physObj:GetVolume() ).to.beNil()
                expect( physObj:GetAABB() ).to.beNil()
                expect( physObj:GetMesh() ).to.beNil()
                expect( physObj:GetMeshConvexes() ).to.beNil()
            end
        },

        {
            name = "Lands on its radius",
            async = true,
            coroutine = true,
            func = function( state )
                local platform = state.addEntity( "gmod_tests_physics_init_sphere", nil, { origin = "0 0 950" } )
                platform:PhysicsInitBox( Vector( -100, -100, -10 ), Vector( 100, 100, 0 ), "metal" )
                platform:GetPhysicsObject():EnableMotion( false )

                state.ball:PhysicsInitSphere( 30, "metal" )
                state.ball:GetPhysicsObject():Wake()

                WaitForTicks( 60 )
                expect( state.ball:GetPos().z ).to.aboutEqual( 980, 2 )

                done()
            end
        },

        {
            name = "Leaves traces hitting the model, or nothing after EnableCustomCollisions",
            func = function( state )
                state.ball:PhysicsInitSphere( 30 )

                local downwards = {
                    start = Vector( 0, 0, 1100 ),
                    endpos = Vector( 0, 0, 900 )
                }

                local downwardsHull = {
                    start = Vector( 0, 0, 1100 ),
                    endpos = Vector( 0, 0, 900 ),
                    mins = Vector( -1, -1, -1 ),
                    maxs = Vector( 1, 1, 1 )
                }

                local lineTrace = util.TraceLine( downwards )
                expect( lineTrace.Entity ).to.equal( state.ball )
                expect( lineTrace.HitPos.z ).to.aboutEqual( 1045, 0.5 )

                local hullTrace = util.TraceHull( downwardsHull )
                expect( hullTrace.Entity ).to.equal( state.ball )
                expect( hullTrace.HitPos.z ).to.aboutEqual( 1046, 0.5 )

                state.ball:EnableCustomCollisions()
                expect( util.TraceLine( downwards ).Hit ).to.beFalse()
                expect( util.TraceHull( downwardsHull ).Hit ).to.beFalse()
            end
        },

        {
            name = "Uses the default material without a material",
            func = function( state )
                state.ball:PhysicsInitSphere( 10 )
                expect( state.ball:GetPhysicsObject():GetMaterial() ).to.equal( "default" )
            end
        },

        {
            name = "Returns false and keeps the previous physics object for a radius of 0 or less",
            func = function( state )
                state.ball:PhysicsInitSphere( 10 )
                local previous = state.ball:GetPhysicsObject()

                local zero = state.ball:PhysicsInitSphere( 0 )
                expect( zero ).to.beFalse()

                local negative = state.ball:PhysicsInitSphere( -10 )
                expect( negative ).to.beFalse()

                expect( previous ).to.beValid()
                expect( state.ball:GetPhysicsObject() ).to.equal( previous )
            end
        },

        {
            name = "Errors without a radius",
            func = function( state )
                local subject = function()
                    state.ball:PhysicsInitSphere()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'PhysicsInitSphere' (number expected, got no value)" )
            end
        }
    }
} )
