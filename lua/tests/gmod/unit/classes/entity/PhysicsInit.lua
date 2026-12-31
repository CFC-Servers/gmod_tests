--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:PhysicsInit",

    beforeAll = function()
        scripted_ents.Register( { Type = "anim", Base = "base_anim" }, "gmod_tests_physics_init" )
    end,

    beforeEach = function( state )
        state.oilDrum = state.addEntity( "gmod_tests_physics_init", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.PhysicsInit ).to.beA( "function" )
            end
        },

        {
            name = "Makes a physics object from the model and returns true",
            func = function( state )
                expect( state.oilDrum:GetPhysicsObject() ).to.beInvalid()

                local success = state.oilDrum:PhysicsInit( SOLID_VPHYSICS )
                expect( success ).to.beTrue()

                local physObj = state.oilDrum:GetPhysicsObject()
                expect( physObj ).to.beValid()
                expect( physObj:GetMass() ).to.equal( 30 )
                expect( physObj:GetMaterial() ).to.equal( "metal_barrel" )
            end
        },

        {
            name = "Sets the solid type and clears the solid flags",
            func = function( state )
                state.oilDrum:SetTrigger( true )
                state.oilDrum:PhysicsInit( SOLID_VPHYSICS )

                expect( state.oilDrum:GetSolid() ).to.equal( SOLID_VPHYSICS )
                expect( state.oilDrum:GetSolidFlags() ).to.equal( 0 )
            end
        },

        {
            name = "Also sets the move type to MOVETYPE_VPHYSICS",
            func = function( state )
                state.oilDrum:SetMoveType( MOVETYPE_FLY )

                state.oilDrum:PhysicsInit( SOLID_VPHYSICS )
                expect( state.oilDrum:GetMoveType() ).to.equal( MOVETYPE_VPHYSICS )
            end
        },

        {
            name = "Keeps the move type for SOLID_NONE",
            func = function( state )
                state.oilDrum:SetMoveType( MOVETYPE_FLY )

                state.oilDrum:PhysicsInit( SOLID_NONE )
                expect( state.oilDrum:GetMoveType() ).to.equal( MOVETYPE_FLY )
            end
        },

        {
            name = "Keeps the move type when it fails",
            func = function( state )
                state.oilDrum:SetModel( "models/editor/playerstart.mdl" )
                state.oilDrum:SetMoveType( MOVETYPE_FLY )

                expect( state.oilDrum:PhysicsInit( SOLID_VPHYSICS ) ).to.beFalse()
                expect( state.oilDrum:GetMoveType() ).to.equal( MOVETYPE_FLY )
            end
        },

        {
            name = "Hangs in the air until the physics object is woken up",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:PhysicsInit( SOLID_VPHYSICS )

                WaitForTicks( 10 )
                expect( state.oilDrum:GetPos().z ).to.equal( 1000 )

                state.oilDrum:GetPhysicsObject():Wake()

                WaitForTicks( 20 )
                expect( state.oilDrum:GetPos().z ).to.beLessThan( 990 )

                done()
            end
        },

        {
            name = "Uses the shape of the model for SOLID_BBOX as well",
            func = function( state )
                state.oilDrum:PhysicsInit( SOLID_VPHYSICS )
                local meshVolume = state.oilDrum:GetPhysicsObject():GetVolume()

                state.oilDrum:PhysicsInit( SOLID_BBOX )
                local boxVolume = state.oilDrum:GetPhysicsObject():GetVolume()

                expect( state.oilDrum:GetSolid() ).to.equal( SOLID_BBOX )
                expect( boxVolume ).to.equal( meshVolume )
            end
        },

        {
            name = "Replaces the previous physics object and loses its settings",
            func = function( state )
                state.oilDrum:PhysicsInit( SOLID_VPHYSICS )
                local previous = state.oilDrum:GetPhysicsObject()
                previous:SetMass( 77 )

                state.oilDrum:PhysicsInit( SOLID_VPHYSICS )

                expect( previous ).to.beInvalid()
                expect( state.oilDrum:GetPhysicsObject():GetMass() ).to.equal( 30 )
            end
        },

        {
            name = "Only deletes the physics object for SOLID_NONE, and still returns true",
            func = function( state )
                state.oilDrum:PhysicsInit( SOLID_VPHYSICS )

                local success = state.oilDrum:PhysicsInit( SOLID_NONE )
                expect( success ).to.beTrue()

                expect( state.oilDrum:GetPhysicsObject() ).to.beInvalid()
                expect( state.oilDrum:GetSolid() ).to.equal( SOLID_NONE )
            end
        },

        {
            name = "Returns false and changes nothing when the model has no physics mesh",
            func = function( state )
                state.oilDrum:PhysicsInit( SOLID_VPHYSICS )
                local previous = state.oilDrum:GetPhysicsObject()

                state.oilDrum:SetModel( "models/editor/playerstart.mdl" )
                local success = state.oilDrum:PhysicsInit( SOLID_BBOX )

                expect( success ).to.beFalse()
                expect( previous ).to.beValid()
                expect( state.oilDrum:GetPhysicsObject() ).to.equal( previous )
                expect( state.oilDrum:GetSolid() ).to.equal( SOLID_VPHYSICS )
            end
        },

        {
            name = "Moves the center of mass to the given position",
            func = function( state )
                state.oilDrum:PhysicsInit( SOLID_VPHYSICS, Vector( 1, 2, 3 ) )

                local massCenter = state.oilDrum:GetPhysicsObject():GetMassCenter()
                expect( massCenter:Distance( Vector( 1, 2, 3 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Only makes one physics object for a ragdoll model",
            func = function( state )
                local kleiner = state.addEntity( "gmod_tests_physics_init", "models/player/kleiner.mdl" )

                local success = kleiner:PhysicsInit( SOLID_VPHYSICS )
                expect( success ).to.beTrue()
                expect( kleiner:GetPhysicsObjectCount() ).to.equal( 1 )
            end
        },

        {
            name = "Errors without a solid type",
            func = function( state )
                local subject = function()
                    state.oilDrum:PhysicsInit()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'PhysicsInit' (number expected, got no value)" )
            end
        }
    }
} )
