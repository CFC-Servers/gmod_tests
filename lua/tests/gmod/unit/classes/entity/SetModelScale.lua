--- @type GLuaTest_TestGroup
return WithBotTestTools( WithEntityTools( {
    groupName = "Entity:SetModelScale",

    beforeAll = function()
        scripted_ents.Register( { Type = "anim", Base = "base_anim" }, "gmod_tests_set_model_scale" )
    end,

    beforeEach = function( state )
        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
        state.oilDrum:GetPhysicsObject():EnableMotion( false )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.SetModelScale ).to.beA( "function" )
            end
        },

        {
            name = "Changes the scale and the collision bounds right away, and returns nothing",
            func = function( state )
                local _, boundsBefore = state.oilDrum:GetCollisionBounds()

                local returnCount = select( "#", state.oilDrum:SetModelScale( 2 ) )
                expect( returnCount ).to.equal( 0 )
                expect( state.oilDrum:GetModelScale() ).to.equal( 2 )

                local _, boundsAfter = state.oilDrum:GetCollisionBounds()
                expect( boundsAfter:Distance( boundsBefore * 2 ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Does not change the physics object until Activate makes a new one",
            func = function( state )
                local physObj = state.oilDrum:GetPhysicsObject()
                local volume = physObj:GetVolume()

                state.oilDrum:SetModelScale( 2 )
                expect( physObj:GetVolume() ).to.equal( volume )

                state.oilDrum:Activate()
                expect( physObj ).to.beInvalid()
                expect( state.oilDrum:GetPhysicsObject():GetVolume() ).to.aboutEqual( volume * 8, 10 )
            end
        },

        {
            name = "Does not change what line traces hit until Activate",
            func = function( state )
                local towardsDrum = {
                    start = Vector( -200, 0, 1010 ),
                    endpos = Vector( 200, 0, 1010 )
                }

                state.oilDrum:SetModelScale( 2 )

                local beforeActivate = util.TraceLine( towardsDrum )
                expect( beforeActivate.HitPos.x ).to.aboutEqual( -14, 0.5 )

                state.oilDrum:Activate()

                local afterActivate = util.TraceLine( towardsDrum )
                expect( afterActivate.HitPos.x ).to.aboutEqual( -28, 0.5 )
            end
        },

        {
            name = "Changes what line traces hit right away with SOLID_BBOX",
            func = function( state )
                state.oilDrum:PhysicsInit( SOLID_BBOX )
                state.oilDrum:SetModelScale( 2 )

                local trace = util.TraceLine( {
                    start = Vector( 0, 0, 1200 ),
                    endpos = Vector( 0, 0, 900 )
                } )

                expect( trace.HitPos.z ).to.aboutEqual( 1090, 1 )
            end
        },

        {
            name = "Keeps a prop frozen through Activate, but loses its custom mass",
            func = function( state )
                state.oilDrum:GetPhysicsObject():SetMass( 99 )
                state.oilDrum:SetModelScale( 2 )
                state.oilDrum:Activate()

                local physObj = state.oilDrum:GetPhysicsObject()
                expect( physObj:IsMotionEnabled() ).to.beFalse()
                expect( physObj:GetMass() ).to.equal( 60 )
            end
        },

        {
            name = "Loses its welds on Activate",
            async = true,
            coroutine = true,
            func = function( state )
                local anchor = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "100 0 1000" } )
                anchor:GetPhysicsObject():EnableMotion( false )

                local weld = ents.Create( "phys_constraint" )
                table.insert( state.addedEntities, weld )
                weld:SetPhysConstraintObjects( anchor:GetPhysicsObject(), state.oilDrum:GetPhysicsObject() )
                weld:Spawn()
                weld:Activate()

                WaitForTicks( 5 )
                expect( weld ).to.beValid()

                state.oilDrum:SetModelScale( 1.5 )
                state.oilDrum:Activate()

                WaitForTicks( 5 )
                expect( weld ).to.beInvalid()

                done()
            end
        },

        {
            name = "Keeps the scaled physics object when the scale is set back to 1, until PhysicsInit",
            func = function( state )
                local volume = state.oilDrum:GetPhysicsObject():GetVolume()

                state.oilDrum:SetModelScale( 2 )
                state.oilDrum:Activate()

                state.oilDrum:SetModelScale( 1 )
                state.oilDrum:Activate()
                expect( state.oilDrum:GetPhysicsObject():GetVolume() ).to.aboutEqual( volume * 8, 10 )

                local trace = util.TraceLine( {
                    start = Vector( -200, 0, 1010 ),
                    endpos = Vector( 200, 0, 1010 )
                } )

                expect( trace.HitPos.x ).to.aboutEqual( -28, 0.5 )

                state.oilDrum:PhysicsInit( SOLID_VPHYSICS )
                expect( state.oilDrum:GetPhysicsObject():GetVolume() ).to.aboutEqual( volume, 1 )
            end
        },

        {
            name = "Scales the physics object back down for a scale close to 1",
            func = function( state )
                local volume = state.oilDrum:GetPhysicsObject():GetVolume()

                state.oilDrum:SetModelScale( 2 )
                state.oilDrum:Activate()

                state.oilDrum:SetModelScale( 1.01 )
                state.oilDrum:Activate()
                expect( state.oilDrum:GetPhysicsObject():GetVolume() ).to.aboutEqual( volume * 1.01 ^ 3, 10 )
            end
        },

        {
            name = "Gets a new physics object from every Activate while it's scaled",
            func = function( state )
                state.oilDrum:SetModelScale( 2 )
                state.oilDrum:Activate()
                local physObj = state.oilDrum:GetPhysicsObject()

                state.oilDrum:Activate()
                expect( physObj ).to.beInvalid()
                expect( state.oilDrum:GetPhysicsObject() ).to.beValid()
            end
        },

        {
            name = "Is ignored by a later PhysicsInit",
            func = function( state )
                local scripted = state.addEntity( "gmod_tests_set_model_scale", "models/props_c17/oildrum001.mdl", { origin = "0 200 1000" } )
                scripted:PhysicsInit( SOLID_VPHYSICS )
                local volume = scripted:GetPhysicsObject():GetVolume()

                scripted:SetModelScale( 2 )
                scripted:Activate()
                expect( scripted:GetPhysicsObject():GetVolume() ).to.aboutEqual( volume * 8, 10 )

                scripted:PhysicsInit( SOLID_VPHYSICS )
                expect( scripted:GetPhysicsObject():GetVolume() ).to.equal( volume )
                expect( scripted:GetModelScale() ).to.equal( 2 )
            end
        },

        {
            name = "Changes the scale over time with a transition time",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:SetModelScale( 3, 0.3 )
                expect( state.oilDrum:GetModelScale() ).to.equal( 1 )

                WaitForTicks( 10 )
                expect( state.oilDrum:GetModelScale() ).to.beBetween( 1.1, 2.9 )

                WaitForTicks( 15 )
                expect( state.oilDrum:GetModelScale() ).to.equal( 3 )

                done()
            end
        },

        {
            name = "Does not change the hull or the view height of a player",
            func = function( state )
                state.bot = state.addBot()
                state.bot:Spawn()
                state.bot:SetModelScale( 2 )

                local _, hullMax = state.bot:GetHull()
                expect( state.bot:GetModelScale() ).to.equal( 2 )
                expect( hullMax ).to.equal( Vector( 16, 16, 72 ) )
                expect( state.bot:GetViewOffset() ).to.equal( Vector( 0, 0, 64 ) )
            end,

            cleanup = function( state )
                if IsValid( state.bot ) then state.bot:SetModelScale( 1 ) end
            end
        },

        {
            name = "Scales the hitboxes of a player",
            async = true,
            coroutine = true,
            func = function( state )
                -- Dead bots respawn after 2 seconds, and kill anyone who is on the spawn point
                hook.Add( "PlayerDeathThink", "gmod_tests", function()
                    return false
                end )

                -- Bots from player.CreateNextBot hold IN_DUCK
                hook.Add( "StartCommand", "gmod_tests", function( _, command )
                    command:ClearButtons()
                end )

                state.bot = state.addBot()
                state.bot:Spawn()

                WaitForTicks( 10 )
                local floorPos = state.bot:GetPos()

                local traceAboveHead = function()
                    return util.TraceLine( {
                        start = floorPos + Vector( -100, 0, 100 ),
                        endpos = floorPos + Vector( 100, 0, 100 ),
                        mask = MASK_SHOT
                    } )
                end

                expect( traceAboveHead().Entity == state.bot ).to.beFalse()

                state.bot:SetModelScale( 2 )

                WaitForTicks( 10 )
                expect( traceAboveHead().Entity ).to.equal( state.bot )

                done()
            end,

            cleanup = function( state )
                if not IsValid( state.bot ) then return end

                state.bot:SetModelScale( 1 )
                state.bot:Spawn()
            end
        },

        {
            name = "Only lets traces hit its origin with a scale of 0, but still stops props, even after Activate",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.oilDrum:GetPhysicsObject()

                state.oilDrum:SetModelScale( 0 )
                state.oilDrum:Activate()
                expect( state.oilDrum:GetModelScale() ).to.equal( 0 )
                expect( state.oilDrum:GetPhysicsObject() ).to.equal( physObj )

                local trace = util.TraceLine( {
                    start = Vector( -200, 0, 1010 ),
                    endpos = Vector( 200, 0, 1010 )
                } )

                expect( trace.Hit ).to.beFalse()

                local throughOrigin = util.TraceLine( {
                    start = Vector( 0, 0, 1100 ),
                    endpos = Vector( 0, 0, 900 )
                } )

                expect( throughOrigin.Entity ).to.equal( state.oilDrum )

                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl", { origin = "0 0 1080" } )
                crate:GetPhysicsObject():Wake()

                WaitForTicks( 45 )
                expect( crate:GetPos().z ).to.aboutEqual( 1065, 2 )

                done()
            end
        },

        {
            name = "Keeps the same physics object with a negative scale, even after Activate",
            func = function( state )
                local physObj = state.oilDrum:GetPhysicsObject()

                state.oilDrum:SetModelScale( -1 )
                state.oilDrum:Activate()

                expect( physObj ).to.beValid()
                expect( state.oilDrum:GetPhysicsObject() ).to.equal( physObj )
            end
        },

        {
            name = "Turns the collision bounds inside out with a negative scale",
            func = function( state )
                state.oilDrum:SetModelScale( -1 )
                expect( state.oilDrum:GetModelScale() ).to.equal( -1 )

                local boundsMin, boundsMax = state.oilDrum:GetCollisionBounds()
                expect( boundsMin.x ).to.beGreaterThan( boundsMax.x )
                expect( boundsMin.z ).to.beGreaterThan( boundsMax.z )
            end
        },

        {
            name = "Errors without a scale",
            func = function( state )
                local subject = function()
                    state.oilDrum:SetModelScale()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetModelScale' (number expected, got no value)" )
            end
        }
    }
} ) )
