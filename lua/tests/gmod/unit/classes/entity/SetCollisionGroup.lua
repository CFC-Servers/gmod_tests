--- @type GLuaTest_TestGroup
return WithBotTestTools( WithEntityTools( WithPhysicsPlatform( {
    groupName = "Entity:SetCollisionGroup",

    beforeEach = function( state )
        -- Dead bots respawn after 2 seconds, and kill anyone who is on the spawn point
        hook.Add( "PlayerDeathThink", "gmod_tests", function()
            return false
        end )

        -- Bots from player.CreateNextBot hold IN_DUCK
        hook.Add( "StartCommand", "gmod_tests", function( _, command )
            command:ClearButtons()
        end )

        state.addPlayers = function()
            state.standing = state.addBot()
            state.standing:Spawn()

            WaitForTicks( 5 )
            state.floorPos = state.standing:GetPos()
            state.standing:SetPos( state.floorPos + Vector( 80, 0, 0 ) )

            state.falling = state.addBot()
            state.falling:Spawn()

            WaitForTicks( 5 )
            state.standing:SetPos( state.floorPos )
        end

        state.getLandingHeight = function()
            state.falling:SetPos( state.floorPos + Vector( 0, 0, 90 ) )
            WaitForTicks( 50 )

            return state.falling:GetPos().z - state.floorPos.z
        end
    end,

    afterEach = function( state )
        if IsValid( state.standing ) then state.standing:Spawn() end
        if IsValid( state.falling ) then state.falling:Spawn() end
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.SetCollisionGroup ).to.beA( "function" )
            end
        },

        {
            name = "Changes the collision group and returns nothing",
            func = function( state )
                expect( state.box:GetCollisionGroup() ).to.equal( COLLISION_GROUP_NONE )

                local returnCount = select( "#", state.box:SetCollisionGroup( COLLISION_GROUP_WEAPON ) )
                expect( returnCount ).to.equal( 0 )
                expect( state.box:GetCollisionGroup() ).to.equal( COLLISION_GROUP_WEAPON )
            end
        },

        {
            name = "Makes an entity with COLLISION_GROUP_WORLD fall through other entities",
            async = true,
            coroutine = true,
            func = function( state )
                state.box:SetCollisionGroup( COLLISION_GROUP_WORLD )

                WaitForTicks( 40 )
                expect( state.box:GetPos().z ).to.beLessThan( 1000 )

                done()
            end
        },

        {
            name = "Lets an entity with COLLISION_GROUP_DEBRIS land on a normal entity",
            async = true,
            coroutine = true,
            func = function( state )
                state.box:SetCollisionGroup( COLLISION_GROUP_DEBRIS )

                WaitForTicks( 40 )
                expect( state.box:GetPos().z ).to.aboutEqual( 1015, 1 )

                done()
            end
        },

        {
            name = "Makes entities that both have COLLISION_GROUP_DEBRIS fall through each other",
            async = true,
            coroutine = true,
            func = function( state )
                state.box:SetCollisionGroup( COLLISION_GROUP_DEBRIS )
                state.platform:SetCollisionGroup( COLLISION_GROUP_DEBRIS )

                WaitForTicks( 40 )
                expect( state.box:GetPos().z ).to.beLessThan( 1000 )

                done()
            end
        },

        {
            name = "Applies to an entity that is already falling, without CollisionRulesChanged",
            async = true,
            coroutine = true,
            func = function( state )
                state.box:GetPhysicsObject():SetPos( Vector( 0, 0, 1030 ) )

                WaitForTicks( 3 )
                state.box:SetCollisionGroup( COLLISION_GROUP_WORLD )

                WaitForTicks( 40 )
                expect( state.box:GetPos().z ).to.beLessThan( 1000 )

                done()
            end
        },

        {
            name = "Does not separate entities that are already touching",
            async = true,
            coroutine = true,
            func = function( state )
                WaitForTicks( 20 )
                state.box:SetCollisionGroup( COLLISION_GROUP_WORLD )
                state.box:GetPhysicsObject():Wake()

                WaitForTicks( 30 )
                expect( state.box:GetPos().z ).to.aboutEqual( 1015, 1 )

                done()
            end
        },

        {
            name = "Separates touching entities once their collisions are turned off and on again",
            async = true,
            coroutine = true,
            func = function( state )
                WaitForTicks( 20 )
                state.box:SetCollisionGroup( COLLISION_GROUP_WORLD )

                local physObj = state.box:GetPhysicsObject()
                physObj:EnableCollisions( false )
                physObj:EnableCollisions( true )
                physObj:Wake()

                WaitForTicks( 40 )
                expect( state.box:GetPos().z ).to.beLessThan( 1000 )

                done()
            end
        },

        {
            name = "Does not hide an entity with COLLISION_GROUP_WORLD from line traces",
            func = function( state )
                state.platform:SetCollisionGroup( COLLISION_GROUP_WORLD )

                local trace = util.TraceLine( {
                    start = Vector( 0, 0, 1100 ),
                    endpos = Vector( 0, 0, 900 ),
                    filter = state.box
                } )

                expect( trace.Entity ).to.equal( state.platform )
            end
        },

        {
            name = "Lets other players fall through a player with COLLISION_GROUP_PASSABLE_DOOR",
            async = true,
            coroutine = true,
            func = function( state )
                state.addPlayers()
                expect( state.getLandingHeight() ).to.aboutEqual( 72, 2 )

                state.standing:SetCollisionGroup( COLLISION_GROUP_PASSABLE_DOOR )
                expect( state.getLandingHeight() ).to.aboutEqual( 0, 2 )

                done()
            end
        },

        {
            name = "Does not let a player with COLLISION_GROUP_PASSABLE_DOOR fall through other players",
            async = true,
            coroutine = true,
            func = function( state )
                state.addPlayers()
                state.falling:SetCollisionGroup( COLLISION_GROUP_PASSABLE_DOOR )
                expect( state.getLandingHeight() ).to.aboutEqual( 72, 2 )

                done()
            end
        },

        {
            name = "Lets players fall through a prop with COLLISION_GROUP_WEAPON",
            async = true,
            coroutine = true,
            func = function( state )
                state.addPlayers()
                state.standing:SetPos( state.floorPos + Vector( 80, 0, 0 ) )

                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl" )
                crate:SetPos( state.floorPos + Vector( 0, 0, 21 ) )
                crate:GetPhysicsObject():EnableMotion( false )
                expect( state.getLandingHeight() ).to.aboutEqual( 41, 2 )

                crate:SetCollisionGroup( COLLISION_GROUP_WEAPON )
                expect( state.getLandingHeight() ).to.aboutEqual( 0, 2 )

                done()
            end
        },

        {
            name = "Is reset when a player respawns",
            func = function( state )
                state.standing = state.addBot()
                state.standing:Spawn()
                state.standing:SetCollisionGroup( COLLISION_GROUP_WEAPON )
                expect( state.standing:GetCollisionGroup() ).to.equal( COLLISION_GROUP_WEAPON )

                state.standing:Spawn()
                expect( state.standing:GetCollisionGroup() ).to.equal( COLLISION_GROUP_PLAYER )
            end
        },

        {
            name = "Errors without a collision group",
            func = function( state )
                local subject = function()
                    state.box:SetCollisionGroup()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetCollisionGroup' (number expected, got no value)" )
            end
        }
    }
} ) ) )
