--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:PhysicsInitStatic",

    beforeAll = function()
        scripted_ents.Register( { Type = "anim", Base = "base_anim" }, "gmod_tests_physics_init_static" )
    end,

    beforeEach = function( state )
        state.oilDrum = state.addEntity( "gmod_tests_physics_init_static", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.PhysicsInitStatic ).to.beA( "function" )
            end
        },

        {
            name = "Makes a physics object that can't move, even though IsMotionEnabled returns true",
            func = function( state )
                local success = state.oilDrum:PhysicsInitStatic( SOLID_VPHYSICS )
                expect( success ).to.beTrue()

                local physObj = state.oilDrum:GetPhysicsObject()
                expect( physObj:IsMoveable() ).to.beFalse()
                expect( physObj:IsMotionEnabled() ).to.beTrue()
            end
        },

        {
            name = "Stays in place when it's woken up and pushed",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:PhysicsInitStatic( SOLID_VPHYSICS )

                local physObj = state.oilDrum:GetPhysicsObject()
                physObj:Wake()
                physObj:SetVelocity( Vector( 500, 0, 0 ) )

                WaitForTicks( 10 )

                expect( physObj:IsAsleep() ).to.beTrue()
                expect( physObj:GetPos() ).to.equal( Vector( 0, 0, 1000 ) )

                done()
            end
        },

        {
            name = "Sets the solid type but keeps the move type and the solid flags",
            func = function( state )
                state.oilDrum:SetTrigger( true )
                state.oilDrum:PhysicsInitStatic( SOLID_VPHYSICS )

                expect( state.oilDrum:GetSolid() ).to.equal( SOLID_VPHYSICS )
                expect( state.oilDrum:GetMoveType() ).to.equal( MOVETYPE_NONE )
                expect( state.oilDrum:GetSolidFlags() ).to.equal( FSOLID_TRIGGER )
            end
        },

        {
            name = "Makes a box around the model for SOLID_BBOX",
            func = function( state )
                state.oilDrum:PhysicsInitStatic( SOLID_VPHYSICS )
                local meshVolume = state.oilDrum:GetPhysicsObject():GetVolume()

                state.oilDrum:PhysicsInitStatic( SOLID_BBOX )
                local boxVolume = state.oilDrum:GetPhysicsObject():GetVolume()

                expect( boxVolume ).to.beGreaterThan( meshVolume * 1.2 )
            end
        },

        {
            name = "Stops things from falling through",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:PhysicsInitStatic( SOLID_VPHYSICS )

                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl", { origin = "0 0 1070" } )
                crate:GetPhysicsObject():Wake()

                WaitForTicks( 60 )
                expect( crate:GetPos().z ).to.beGreaterThan( 1040 )

                done()
            end
        },

        {
            name = "Follows the entity when it has MOVETYPE_VPHYSICS",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:PhysicsInitStatic( SOLID_VPHYSICS )
                state.oilDrum:SetMoveType( MOVETYPE_VPHYSICS )
                state.oilDrum:SetPos( Vector( 0, 0, 1200 ) )

                WaitForTicks( 5 )
                expect( state.oilDrum:GetPos().z ).to.equal( 1200 )
                expect( state.oilDrum:GetPhysicsObject():GetPos().z ).to.aboutEqual( 1200, 0.1 )

                done()
            end
        },

        {
            name = "Follows SetPos with MOVETYPE_FLY, but stays behind when the entity flies by itself",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:PhysicsInitStatic( SOLID_VPHYSICS )
                state.oilDrum:SetMoveType( MOVETYPE_FLY )
                state.oilDrum:SetPos( Vector( 0, 0, 1200 ) )

                WaitForTicks( 5 )
                expect( state.oilDrum:GetPhysicsObject():GetPos().z ).to.aboutEqual( 1200, 0.1 )

                state.oilDrum:SetVelocity( Vector( 0, 0, 100 ) )

                WaitForTicks( 40 )
                expect( state.oilDrum:GetPos().z ).to.beGreaterThan( 1230 )
                expect( state.oilDrum:GetPhysicsObject():GetPos().z ).to.aboutEqual( 1200, 0.1 )

                done()
            end
        },

        {
            name = "Still stops things at its old position after an entity with MOVETYPE_NONE moves",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:PhysicsInitStatic( SOLID_VPHYSICS )
                state.oilDrum:SetPos( Vector( 0, 0, 1200 ) )

                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl", { origin = "0 0 1070" } )
                crate:GetPhysicsObject():Wake()

                WaitForTicks( 60 )
                expect( crate:GetPos().z ).to.beBetween( 1040, 1069 )

                done()
            end
        },

        {
            name = "Leaves the physics object behind when an entity with MOVETYPE_NONE moves",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:PhysicsInitStatic( SOLID_VPHYSICS )
                state.oilDrum:SetPos( Vector( 0, 0, 1200 ) )

                WaitForTicks( 5 )

                local physObj = state.oilDrum:GetPhysicsObject()
                expect( state.oilDrum:GetPos().z ).to.equal( 1200 )
                expect( physObj:GetPos().z ).to.equal( 1000 )

                physObj:SetPos( state.oilDrum:GetPos() )
                expect( physObj:GetPos().z ).to.equal( 1200 )

                done()
            end
        },

        {
            name = "Destroys the previous physics object even when it fails",
            func = function( state )
                state.oilDrum:PhysicsInitStatic( SOLID_VPHYSICS )
                local previous = state.oilDrum:GetPhysicsObject()

                state.oilDrum:SetModel( "models/editor/playerstart.mdl" )
                local success = state.oilDrum:PhysicsInitStatic( SOLID_VPHYSICS )

                expect( success ).to.beFalse()
                expect( previous ).to.beInvalid()
                expect( state.oilDrum:GetPhysicsObject() ).to.beInvalid()
            end
        },

        {
            name = "Doesn't need a physics mesh for SOLID_BBOX",
            func = function( state )
                state.oilDrum:SetModel( "models/editor/playerstart.mdl" )
                local success = state.oilDrum:PhysicsInitStatic( SOLID_BBOX )

                expect( success ).to.beTrue()
                expect( state.oilDrum:GetPhysicsObject() ).to.beValid()
            end
        },

        {
            name = "Errors without a solid type",
            func = function( state )
                local subject = function()
                    state.oilDrum:PhysicsInitStatic()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'PhysicsInitStatic' (number expected, got no value)" )
            end
        }
    }
} )
