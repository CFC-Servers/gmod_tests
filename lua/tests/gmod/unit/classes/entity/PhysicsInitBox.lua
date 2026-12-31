local mins = Vector( -5, -6, -7 )
local maxs = Vector( 5, 6, 7 )

--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:PhysicsInitBox",

    beforeAll = function()
        scripted_ents.Register( { Type = "anim", Base = "base_anim" }, "gmod_tests_physics_init_box" )
    end,

    beforeEach = function( state )
        state.box = state.addEntity( "gmod_tests_physics_init_box", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.PhysicsInitBox ).to.beA( "function" )
            end
        },

        {
            name = "Makes a box of the given size and returns true",
            func = function( state )
                local success = state.box:PhysicsInitBox( mins, maxs, "metal" )
                expect( success ).to.beTrue()

                local physObj = state.box:GetPhysicsObject()
                expect( physObj:GetVolume() ).to.aboutEqual( 10 * 12 * 14, 1 )
                expect( physObj:GetMaterial() ).to.equal( "metal" )
            end
        },

        {
            name = "Destroys the previous physics object",
            func = function( state )
                state.box:PhysicsInitBox( mins, maxs, "metal" )
                local previous = state.box:GetPhysicsObject()

                state.box:PhysicsInitBox( mins, maxs, "metal" )
                expect( previous ).to.beInvalid()
                expect( state.box:GetPhysicsObject() ).to.beValid()
            end
        },

        {
            name = "Sets the solid type, move type and collision bounds",
            func = function( state )
                state.box:PhysicsInitBox( mins, maxs, "metal" )

                expect( state.box:GetSolid() ).to.equal( SOLID_BBOX )
                expect( state.box:GetMoveType() ).to.equal( MOVETYPE_VPHYSICS )

                local boundsMin, boundsMax = state.box:GetCollisionBounds()
                expect( boundsMin ).to.equal( mins )
                expect( boundsMax ).to.equal( maxs )
            end
        },

        {
            name = "Keeps the solid flags, unlike PhysicsInit",
            func = function( state )
                state.box:SetTrigger( true )
                state.box:PhysicsInitBox( mins, maxs, "metal" )

                expect( state.box:GetSolidFlags() ).to.equal( FSOLID_TRIGGER )
            end
        },

        {
            name = "Leaves line traces hitting the model until EnableCustomCollisions is called",
            func = function( state )
                state.box:PhysicsInitBox( Vector( -40, -40, 0 ), Vector( 40, 40, 10 ), "metal" )

                local downwards = {
                    start = Vector( 0, 0, 1100 ),
                    endpos = Vector( 0, 0, 900 )
                }

                local modelTrace = util.TraceLine( downwards )
                expect( modelTrace.Entity ).to.equal( state.box )
                expect( modelTrace.HitPos.z ).to.aboutEqual( 1045, 0.5 )

                state.box:EnableCustomCollisions()

                local boxTrace = util.TraceLine( downwards )
                expect( boxTrace.Entity ).to.equal( state.box )
                expect( boxTrace.HitPos.z ).to.aboutEqual( 1010, 0.5 )
            end
        },

        {
            name = "Ignores the angles of the entity in traces until its solid type is SOLID_VPHYSICS",
            func = function( state )
                state.box:SetAngles( Angle( 0, 90, 0 ) )
                state.box:PhysicsInitBox( Vector( -40, -5, -5 ), Vector( 40, 5, 5 ), "metal" )
                state.box:EnableCustomCollisions()

                local throughUnrotatedBox = {
                    start = Vector( 30, 0, 1100 ),
                    endpos = Vector( 30, 0, 900 )
                }

                local throughRotatedBox = {
                    start = Vector( 0, 30, 1100 ),
                    endpos = Vector( 0, 30, 900 )
                }

                expect( util.TraceLine( throughUnrotatedBox ).Entity ).to.equal( state.box )
                expect( util.TraceLine( throughRotatedBox ).Hit ).to.beFalse()

                state.box:SetSolid( SOLID_VPHYSICS )
                expect( util.TraceLine( throughUnrotatedBox ).Hit ).to.beFalse()
                expect( util.TraceLine( throughRotatedBox ).Entity ).to.equal( state.box )
            end
        },

        {
            name = "Changes what hull traces hit right away",
            func = function( state )
                state.box:PhysicsInitBox( Vector( -40, -40, 0 ), Vector( 40, 40, 10 ), "metal" )

                local trace = util.TraceHull( {
                    start = Vector( 0, 0, 1100 ),
                    endpos = Vector( 0, 0, 900 ),
                    mins = Vector( -1, -1, -1 ),
                    maxs = Vector( 1, 1, 1 )
                } )

                expect( trace.Entity ).to.equal( state.box )
                expect( trace.HitPos.z ).to.aboutEqual( 1011, 0.5 )
            end
        },

        {
            name = "Gets heavier with size",
            func = function( state )
                state.box:PhysicsInitBox( mins, maxs, "metal" )
                local smallMass = state.box:GetPhysicsObject():GetMass()

                state.box:PhysicsInitBox( mins * 2, maxs * 2, "metal" )
                local largeMass = state.box:GetPhysicsObject():GetMass()

                expect( largeMass ).to.aboutEqual( smallMass * 8, 0.1 )
            end
        },

        {
            name = "Sorts mixed up corners without changing the given vectors",
            func = function( state )
                local firstCorner = Vector( 5, -6, 7 )
                local secondCorner = Vector( -5, 6, -7 )

                state.box:PhysicsInitBox( firstCorner, secondCorner, "metal" )

                local boundsMin, boundsMax = state.box:GetCollisionBounds()
                expect( boundsMin ).to.equal( mins )
                expect( boundsMax ).to.equal( maxs )

                expect( firstCorner ).to.equal( Vector( 5, -6, 7 ) )
                expect( secondCorner ).to.equal( Vector( -5, 6, -7 ) )
            end
        },

        {
            name = "Makes a 2 unit wide box around the origin when both corners are the same",
            func = function( state )
                local success = state.box:PhysicsInitBox( Vector( 5, 5, 5 ), Vector( 5, 5, 5 ), "metal" )
                expect( success ).to.beTrue()

                local boundsMin, boundsMax = state.box:GetCollisionBounds()
                expect( boundsMin ).to.equal( Vector( -1, -1, -1 ) )
                expect( boundsMax ).to.equal( Vector( 1, 1, 1 ) )
            end
        },

        {
            name = "Makes a flat box with a mass of 0",
            func = function( state )
                local success = state.box:PhysicsInitBox( Vector( -10, -10, 0 ), Vector( 10, 10, 0 ), "metal" )
                expect( success ).to.beTrue()

                local physObj = state.box:GetPhysicsObject()
                expect( physObj:GetVolume() ).to.equal( 0 )
                expect( physObj:GetMass() ).to.equal( 0 )
            end
        },

        {
            name = "Uses the default material without a material, or with one that doesn't exist",
            func = function( state )
                state.box:PhysicsInitBox( mins, maxs )
                expect( state.box:GetPhysicsObject():GetMaterial() ).to.equal( "default" )

                state.box:PhysicsInitBox( mins, maxs, "not_a_material" )
                expect( state.box:GetPhysicsObject():GetMaterial() ).to.equal( "default" )
            end
        },

        {
            name = "Moves the center of mass to the given position",
            func = function( state )
                state.box:PhysicsInitBox( mins, maxs, "metal", Vector( 1, 2, 3 ) )

                local massCenter = state.box:GetPhysicsObject():GetMassCenter()
                expect( massCenter:Distance( Vector( 1, 2, 3 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Works on an entity without a model",
            func = function( state )
                local modelless = state.addEntity( "gmod_tests_physics_init_box" )

                local success = modelless:PhysicsInitBox( mins, maxs, "metal" )
                expect( success ).to.beTrue()
                expect( modelless:GetPhysicsObject() ).to.beValid()
            end
        },

        {
            name = "Errors without a second corner",
            func = function( state )
                local subject = function()
                    state.box:PhysicsInitBox( mins )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'PhysicsInitBox' (Vector expected, got no value)" )
            end
        }
    }
} )
