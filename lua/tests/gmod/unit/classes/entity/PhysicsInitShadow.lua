--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:PhysicsInitShadow",

    beforeAll = function()
        scripted_ents.Register( { Type = "anim", Base = "base_anim" }, "gmod_tests_physics_init_shadow" )
    end,

    beforeEach = function( state )
        state.oilDrum = state.addEntity( "gmod_tests_physics_init_shadow", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
        state.oilDrum:SetSolid( SOLID_VPHYSICS )

        state.hitWithCrate = function()
            local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl", { origin = "-80 12 1030" } )
            local cratePhys = crate:GetPhysicsObject()
            cratePhys:SetMass( 5000 )
            cratePhys:EnableGravity( false )
            cratePhys:SetVelocity( Vector( 800, 0, 0 ) )

            state.farthestDistance, state.largestTurn = 0, 0
            hook.Add( "Think", "gmod_tests", function()
                local physObj = state.oilDrum:GetPhysicsObject()
                local angles = physObj:GetAngles()
                local turn = 1 - math.min( angles:Up().z, angles:Forward().x )

                state.farthestDistance = math.max( state.farthestDistance, physObj:GetPos():Distance( Vector( 0, 0, 1000 ) ) )
                state.largestTurn = math.max( state.largestTurn, turn )
            end )
        end
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.PhysicsInitShadow ).to.beA( "function" )
            end
        },

        {
            name = "Makes a very heavy physics object that starts awake and returns true",
            func = function( state )
                local success = state.oilDrum:PhysicsInitShadow()
                expect( success ).to.beTrue()

                local physObj = state.oilDrum:GetPhysicsObject()
                expect( physObj:GetMass() ).to.equal( 50000 )
                expect( physObj:IsAsleep() ).to.beFalse()
            end
        },

        {
            name = "Ignores gravity and velocity",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:PhysicsInitShadow()
                state.oilDrum:GetPhysicsObject():SetVelocity( Vector( 500, 0, 0 ) )

                WaitForTicks( 20 )

                local physPos = state.oilDrum:GetPhysicsObject():GetPos()
                expect( physPos:Distance( Vector( 0, 0, 1000 ) ) ).to.aboutEqual( 0, 0.1 )

                done()
            end
        },

        {
            name = "Makes a shape that depends on the solid type",
            func = function( state )
                state.oilDrum:PhysicsInitShadow()
                local meshVolume = state.oilDrum:GetPhysicsObject():GetVolume()

                state.oilDrum:SetSolid( SOLID_BBOX )
                state.oilDrum:PhysicsInitShadow()
                local boxVolume = state.oilDrum:GetPhysicsObject():GetVolume()

                expect( boxVolume ).to.beGreaterThan( meshVolume * 1.2 )
            end
        },

        {
            name = "Returns false for SOLID_NONE, and still destroys the previous physics object",
            func = function( state )
                state.oilDrum:PhysicsInitShadow()
                local previous = state.oilDrum:GetPhysicsObject()

                state.oilDrum:SetSolid( SOLID_NONE )
                local success = state.oilDrum:PhysicsInitShadow()

                expect( success ).to.beFalse()
                expect( previous ).to.beInvalid()
                expect( state.oilDrum:GetPhysicsObject() ).to.beInvalid()
            end
        },

        {
            name = "Does not keep the mass or material of the previous physics object",
            func = function( state )
                state.oilDrum:PhysicsInit( SOLID_VPHYSICS )
                local previous = state.oilDrum:GetPhysicsObject()
                previous:SetMass( 77 )
                previous:SetMaterial( "wood" )

                state.oilDrum:PhysicsInitShadow()

                local physObj = state.oilDrum:GetPhysicsObject()
                expect( previous ).to.beInvalid()
                expect( physObj:GetMass() ).to.equal( 50000 )
                expect( physObj:GetMaterial() ).to.equal( "$MATERIAL_INDEX_SHADOW" )
            end
        },

        {
            name = "Does not keep the contents, game flags or frozen state of the previous physics object",
            func = function( state )
                state.oilDrum:PhysicsInit( SOLID_VPHYSICS )
                local previous = state.oilDrum:GetPhysicsObject()
                previous:SetContents( CONTENTS_WATER )
                previous:AddGameFlag( FVPHYSICS_NO_IMPACT_DMG )
                previous:EnableMotion( false )

                state.oilDrum:PhysicsInitShadow()

                local physObj = state.oilDrum:GetPhysicsObject()
                expect( physObj:GetContents() ).to.equal( CONTENTS_SOLID )
                expect( physObj:HasGameFlag( FVPHYSICS_NO_IMPACT_DMG ) ).to.beFalse()
                expect( physObj:IsMotionEnabled() ).to.beTrue()
            end
        },

        {
            name = "Has the mass of the model with allowPhysicsMovement, but not a custom mass",
            func = function( state )
                state.oilDrum:PhysicsInit( SOLID_VPHYSICS )
                local previous = state.oilDrum:GetPhysicsObject()
                local modelMass = previous:GetMass()
                previous:SetMass( 77 )

                state.oilDrum:PhysicsInitShadow( true )
                expect( state.oilDrum:GetPhysicsObject():GetMass() ).to.equal( modelMass )
            end
        },

        {
            name = "Can't be pushed or turned without arguments",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:PhysicsInitShadow()
                state.hitWithCrate()

                WaitForTicks( 40 )
                expect( state.farthestDistance ).to.beLessThan( 1 )
                expect( state.largestTurn ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Can be pushed but not turned with only allowPhysicsMovement",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:PhysicsInitShadow( true )
                state.hitWithCrate()

                WaitForTicks( 40 )
                expect( state.farthestDistance ).to.beGreaterThan( 30 )
                expect( state.largestTurn ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Can be pushed and turned with both arguments, and returns to the entity",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:PhysicsInitShadow( true, true )
                state.hitWithCrate()

                WaitForTicks( 40 )
                expect( state.farthestDistance ).to.beGreaterThan( 30 )
                expect( state.largestTurn ).to.beGreaterThan( 0.2 )

                WaitForTicks( 40 )
                local physPos = state.oilDrum:GetPhysicsObject():GetPos()
                expect( physPos:Distance( state.oilDrum:GetPos() ) ).to.aboutEqual( 0, 1 )

                done()
            end
        },

        {
            name = "Follows the entity when it has MOVETYPE_VPHYSICS or MOVETYPE_FLY",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:SetMoveType( MOVETYPE_VPHYSICS )
                state.oilDrum:PhysicsInitShadow()
                state.oilDrum:SetPos( Vector( 0, 0, 1200 ) )

                WaitForTicks( 5 )
                expect( state.oilDrum:GetPhysicsObject():GetPos().z ).to.aboutEqual( 1200, 0.1 )

                state.oilDrum:SetMoveType( MOVETYPE_FLY )
                state.oilDrum:SetPos( Vector( 0, 0, 1400 ) )

                WaitForTicks( 5 )
                expect( state.oilDrum:GetPhysicsObject():GetPos().z ).to.aboutEqual( 1400, 0.1 )

                done()
            end
        },

        {
            name = "Follows an entity with MOVETYPE_FLY that flies by itself",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:PhysicsInitShadow()
                state.oilDrum:SetMoveType( MOVETYPE_FLY )
                state.oilDrum:SetVelocity( Vector( 0, 0, 100 ) )

                WaitForTicks( 40 )
                local height = state.oilDrum:GetPos().z
                expect( height ).to.beGreaterThan( 1030 )
                expect( state.oilDrum:GetPhysicsObject():GetPos().z ).to.aboutEqual( height, 3 )

                done()
            end
        },

        {
            name = "Stays behind when an entity with MOVETYPE_NONE moves",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:PhysicsInitShadow()
                state.oilDrum:SetPos( Vector( 0, 0, 1200 ) )

                WaitForTicks( 5 )

                local physHeight = state.oilDrum:GetPhysicsObject():GetPos().z
                expect( state.oilDrum:GetPos().z ).to.equal( 1200 )
                expect( physHeight ).to.aboutEqual( 1000, 0.1 )

                done()
            end
        }
    }
} )
