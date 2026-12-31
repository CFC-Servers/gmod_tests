-- This is inside of the world and away from the spawn points on both gm_glua_tests and gm_construct
local aboveFloor = Vector( 80, 336, 100 )

--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:DropToFloor",

    beforeEach = function( state )
        state.floorHeight = util.TraceLine( {
            start = aboveFloor,
            endpos = aboveFloor - Vector( 0, 0, 1000 ),
            mask = MASK_SOLID_BRUSHONLY
        } ).HitPos.z

        state.addOilDrum = function( heightAboveFloor, angles )
            local oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", {
                origin = tostring( Vector( aboveFloor.x, aboveFloor.y, state.floorHeight + heightAboveFloor ) ),
                angles = angles or "0 0 0"
            } )

            oilDrum:GetPhysicsObject():EnableMotion( false )

            return oilDrum
        end

        state.addTable = function()
            local tablePos = Vector( aboveFloor.x, aboveFloor.y, state.floorHeight + 20 )
            local platform = MakePhysicsBox( tablePos, Vector( 40, 40, 5 ), "metal" )
            table.insert( state.addedEntities, platform )
            platform:GetPhysicsObject():EnableMotion( false )

            return platform
        end
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.DropToFloor ).to.beA( "function" )
            end
        },

        {
            name = "Moves the entity and its physics object to the floor right away, and returns nothing",
            func = function( state )
                local oilDrum = state.addOilDrum( 60 )

                local returnCount = select( "#", oilDrum:DropToFloor() )
                expect( returnCount ).to.equal( 0 )

                expect( oilDrum:GetPos().z - state.floorHeight ).to.aboutEqual( 0, 1 )
                expect( oilDrum:GetPhysicsObject():GetPos().z - state.floorHeight ).to.aboutEqual( 0, 1 )
                expect( oilDrum:GetGroundEntity() ).to.equal( game.GetWorld() )
            end
        },

        {
            name = "Lands on other entities",
            func = function( state )
                local platform = state.addTable()
                local oilDrum = state.addOilDrum( 90 )

                oilDrum:DropToFloor()
                expect( oilDrum:GetPos().z - state.floorHeight ).to.aboutEqual( 25, 1 )
                expect( oilDrum:GetGroundEntity() ).to.equal( platform )
            end
        },

        {
            name = "Falls through the ignored entity",
            func = function( state )
                local platform = state.addTable()
                local oilDrum = state.addOilDrum( 90 )

                oilDrum:DropToFloor( MASK_SOLID, platform )
                expect( oilDrum:GetPos().z - state.floorHeight ).to.aboutEqual( 0, 1 )
            end
        },

        {
            name = "Falls through entities with a mask that only has brushes",
            func = function( state )
                state.addTable()
                local oilDrum = state.addOilDrum( 90 )

                oilDrum:DropToFloor( MASK_SOLID_BRUSHONLY )
                expect( oilDrum:GetPos().z - state.floorHeight ).to.aboutEqual( 0, 1 )
            end
        },

        {
            name = "Does not move the entity at all when the floor is past the maximum distance",
            func = function( state )
                local oilDrum = state.addOilDrum( 60 )

                oilDrum:DropToFloor( MASK_SOLID, nil, 30 )
                expect( oilDrum:GetPos().z - state.floorHeight ).to.aboutEqual( 60, 0.01 )
                expect( oilDrum:GetGroundEntity() ).to.equal( NULL )
            end
        },

        {
            name = "Ignores the angles of the entity, so an upside down prop ends up below the floor",
            func = function( state )
                local oilDrum = state.addOilDrum( 90, "180 0 0" )

                oilDrum:DropToFloor()

                local _, highestPoint = oilDrum:WorldSpaceAABB()
                expect( oilDrum:GetPos().z - state.floorHeight ).to.aboutEqual( 0, 1 )
                expect( highestPoint.z - state.floorHeight ).to.aboutEqual( 0, 2 )
            end
        },

        {
            name = "Sinks a prop on its side halfway into the floor",
            func = function( state )
                local oilDrum = state.addOilDrum( 90, "90 0 0" )

                oilDrum:DropToFloor()

                local lowestPoint = oilDrum:WorldSpaceAABB()
                expect( lowestPoint.z - state.floorHeight ).to.aboutEqual( -14, 1 )
            end
        },

        {
            name = "Does not move an entity that starts inside of another one",
            func = function( state )
                state.addTable()
                local oilDrum = state.addOilDrum( 20 )

                oilDrum:DropToFloor()
                expect( oilDrum:GetPos().z - state.floorHeight ).to.aboutEqual( 20, 0.01 )
                expect( oilDrum:GetGroundEntity() ).to.equal( NULL )
            end
        },

        {
            name = "Looks for the floor up to 256 units below by default",
            when = not TestMap.IsRunningTestMap(), -- The rooms of gm_glua_tests aren't tall enough
            func = function( state )
                local oilDrum = state.addOilDrum( 260 )
                oilDrum:DropToFloor()
                expect( oilDrum:GetPos().z - state.floorHeight ).to.aboutEqual( 260, 0.01 )

                oilDrum:SetPos( oilDrum:GetPos() - Vector( 0, 0, 10 ) )
                oilDrum:DropToFloor()
                expect( oilDrum:GetPos().z - state.floorHeight ).to.aboutEqual( 0, 1 )
            end
        },

        {
            name = "Does nothing for an entity that is outside of the world, even above something that traces can hit",
            func = function( state )
                -- This is above the world on both gm_glua_tests and gm_construct
                local platform = MakePhysicsBox( Vector( 0, 0, 15500 ), Vector( 40, 40, 5 ), "metal" )
                table.insert( state.addedEntities, platform )
                platform:GetPhysicsObject():EnableMotion( false )

                local oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "0 0 15560" } )
                oilDrum:GetPhysicsObject():EnableMotion( false )
                expect( util.IsInWorld( oilDrum:GetPos() ) ).to.beFalse()

                local downwards = util.TraceLine( {
                    start = oilDrum:GetPos(),
                    endpos = oilDrum:GetPos() - Vector( 0, 0, 100 ),
                    filter = oilDrum
                } )

                expect( downwards.Entity ).to.equal( platform )

                oilDrum:DropToFloor()
                expect( oilDrum:GetPos().z ).to.aboutEqual( 15560, 0.01 )
            end
        },

        {
            name = "Errors when the mask isn't a number",
            func = function( state )
                local oilDrum = state.addOilDrum( 60 )

                local subject = function()
                    oilDrum:DropToFloor( "solid" )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'DropToFloor' (number expected, got string)" )
            end
        }
    }
} )
