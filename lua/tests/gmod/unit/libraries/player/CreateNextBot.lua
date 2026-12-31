--- @type GLuaTest_TestGroup
return {
    groupName = "player.CreateNextBot",

    beforeEach = function( state )
        -- Dead bots respawn after 2 seconds, and kill anyone who is on the spawn point
        hook.Add( "PlayerDeathThink", "gmod_tests", function()
            return false
        end )

        state.bot = player.CreateNextBot( "CreateNextBot test" )
    end,

    afterEach = function( state )
        if IsValid( state.bot ) then state.bot:Kick() end
    end,

    cases = {
        {
            name = "Exists on the player table",
            func = function()
                expect( player.CreateNextBot ).to.beA( "function" )
            end
        },

        {
            name = "Returns a living bot",
            func = function( state )
                expect( state.bot ).to.beValid()
                expect( state.bot:IsPlayer() ).to.beTrue()
                expect( state.bot:IsBot() ).to.beTrue()
                expect( state.bot:Alive() ).to.beTrue()
            end
        },

        {
            name = "Errors when the name is missing or isn't a string",
            func = function()
                local missingName = function()
                    player.CreateNextBot()
                end

                local tableName = function()
                    player.CreateNextBot( {} )
                end

                expect( missingName ).to.errWith( "bad argument #1 to 'CreateNextBot' (string expected, got no value)" )
                expect( tableName ).to.errWith( "bad argument #1 to 'CreateNextBot' (string expected, got table)" )
            end
        },

        {
            name = "Shortens the name to 127 characters",
            func = function( state )
                state.otherBot = player.CreateNextBot( string.rep( "x", 200 ) )
                expect( state.otherBot:Nick() ).to.equal( string.rep( "x", 127 ) )
            end,

            cleanup = function( state )
                if IsValid( state.otherBot ) then state.otherBot:Kick() end
            end
        },

        {
            name = "Puts a number in front of a name that's already used, but not right away",
            async = true,
            coroutine = true,
            func = function( state )
                state.firstBot = player.CreateNextBot( "Same name" )
                state.secondBot = player.CreateNextBot( "Same name" )
                expect( state.secondBot:Nick() ).to.equal( "Same name" )

                WaitForTicks( 10 )
                expect( state.firstBot:Nick() ).to.equal( "Same name" )
                expect( state.secondBot:Nick() ).to.equal( "(1)Same name" )

                done()
            end,

            cleanup = function( state )
                if IsValid( state.firstBot ) then state.firstBot:Kick() end
                if IsValid( state.secondBot ) then state.secondBot:Kick() end
            end
        },

        {
            name = "Makes a bot that holds IN_DUCK in every command and crouches",
            async = true,
            coroutine = true,
            func = function( state )
                local commandCount = 0
                local duckCount = 0

                hook.Add( "StartCommand", "gmod_tests", function( ply, command )
                    if ply ~= state.bot then return end

                    commandCount = commandCount + 1
                    if command:GetButtons() == IN_DUCK then duckCount = duckCount + 1 end
                end )

                WaitForTicks( 30 )
                expect( commandCount ).to.beGreaterThan( 20 )
                expect( duckCount ).to.equal( commandCount )
                expect( state.bot:Crouching() ).to.beTrue()
                expect( state.bot:OBBMaxs().z ).to.equal( 36 )

                done()
            end
        },

        {
            name = "Makes a bot that only stands while GM:StartCommand clears its buttons",
            async = true,
            coroutine = true,
            func = function( state )
                hook.Add( "StartCommand", "gmod_tests", function( _, command )
                    command:ClearButtons()
                end )

                WaitForTicks( 30 )
                expect( state.bot:Crouching() ).to.beFalse()
                expect( state.bot:OBBMaxs().z ).to.equal( 72 )

                hook.Remove( "StartCommand", "gmod_tests" )

                WaitForTicks( 30 )
                expect( state.bot:Crouching() ).to.beTrue()
                expect( state.bot:OBBMaxs().z ).to.equal( 36 )

                done()
            end
        },

        {
            name = "Makes a bot that stands after Spawn, although it still holds IN_DUCK",
            async = true,
            coroutine = true,
            func = function( state )
                WaitForTicks( 30 )
                expect( state.bot:Crouching() ).to.beTrue()

                state.bot:Spawn()

                WaitForTicks( 30 )
                expect( state.bot:KeyDown( IN_DUCK ) ).to.beTrue()
                expect( state.bot:Crouching() ).to.beFalse()
                expect( state.bot:OBBMaxs().z ).to.equal( 72 )

                done()
            end
        },

        {
            name = "Differs from the bot command, whose bots hold no keys and stand",
            async = true,
            coroutine = true,
            func = function( state )
                hook.Add( "PlayerInitialSpawn", "gmod_tests", function( ply )
                    state.commandBot = ply
                end )

                game.ConsoleCommand( "bot\n" )

                WaitForTicks( 30 )
                expect( state.commandBot ).to.beValid()
                expect( state.commandBot:KeyDown( IN_DUCK ) ).to.beFalse()
                expect( state.commandBot:Crouching() ).to.beFalse()
                expect( state.commandBot:OBBMaxs().z ).to.equal( 72 )

                done()
            end,

            cleanup = function( state )
                if IsValid( state.commandBot ) then state.commandBot:Kick() end
            end
        }
    }
}
