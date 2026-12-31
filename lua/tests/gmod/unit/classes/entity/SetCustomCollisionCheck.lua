--- @type GLuaTest_TestGroup
return WithPhysicsPlatform( {
    groupName = "Entity:SetCustomCollisionCheck",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.SetCustomCollisionCheck ).to.beA( "function" )
            end
        },

        {
            name = "Is disabled by default and can be turned on and off",
            func = function( state )
                expect( state.box:GetCustomCollisionCheck() ).to.beFalse()

                state.box:SetCustomCollisionCheck( true )
                expect( state.box:GetCustomCollisionCheck() ).to.beTrue()

                state.box:SetCustomCollisionCheck( false )
                expect( state.box:GetCustomCollisionCheck() ).to.beFalse()
            end
        },

        {
            name = "Turns off without an argument",
            func = function( state )
                state.box:SetCustomCollisionCheck( true )
                state.box:SetCustomCollisionCheck()

                expect( state.box:GetCustomCollisionCheck() ).to.beFalse()
            end
        },

        {
            name = "Is needed for GM:ShouldCollide to run",
            async = true,
            coroutine = true,
            func = function( state )
                local callCount = 0

                hook.Add( "ShouldCollide", "gmod_tests", function()
                    callCount = callCount + 1
                    return false
                end )

                WaitForTicks( 40 )

                expect( callCount ).to.equal( 0 )
                expect( state.box:GetPos().z ).to.aboutEqual( 1015, 1 )

                done()
            end
        },

        {
            name = "Lets GM:ShouldCollide make an entity fall through another",
            async = true,
            coroutine = true,
            func = function( state )
                hook.Add( "ShouldCollide", "gmod_tests", function()
                    return false
                end )

                state.box:SetCustomCollisionCheck( true )
                state.box:CollisionRulesChanged()

                WaitForTicks( 40 )
                expect( state.box:GetPos().z ).to.beLessThan( 1000 )

                done()
            end
        },

        {
            name = "Works when only the other entity has it",
            async = true,
            coroutine = true,
            func = function( state )
                hook.Add( "ShouldCollide", "gmod_tests", function()
                    return false
                end )

                state.platform:SetCustomCollisionCheck( true )
                state.platform:CollisionRulesChanged()

                WaitForTicks( 40 )
                expect( state.box:GetPos().z ).to.beLessThan( 1000 )

                done()
            end
        },

        {
            name = "Keeps entities colliding when GM:ShouldCollide returns nothing",
            async = true,
            coroutine = true,
            func = function( state )
                local callCount = 0

                hook.Add( "ShouldCollide", "gmod_tests", function()
                    callCount = callCount + 1
                end )

                state.box:SetCustomCollisionCheck( true )
                state.box:CollisionRulesChanged()

                WaitForTicks( 40 )

                expect( callCount ).to.beGreaterThan( 0 )
                expect( state.box:GetPos().z ).to.aboutEqual( 1015, 1 )

                done()
            end
        },

        {
            name = "Can't make entities collide when their collision groups don't",
            async = true,
            coroutine = true,
            func = function( state )
                hook.Add( "ShouldCollide", "gmod_tests", function()
                    return true
                end )

                state.box:SetCollisionGroup( COLLISION_GROUP_WORLD )
                state.box:SetCustomCollisionCheck( true )
                state.box:CollisionRulesChanged()

                WaitForTicks( 40 )
                expect( state.box:GetPos().z ).to.beLessThan( 1000 )

                done()
            end
        },

        {
            name = "Does not run GM:ShouldCollide for line traces",
            func = function( state )
                local callCount = 0

                hook.Add( "ShouldCollide", "gmod_tests", function()
                    callCount = callCount + 1
                    return false
                end )

                state.platform:SetCustomCollisionCheck( true )

                local trace = util.TraceLine( {
                    start = Vector( 0, 0, 1100 ),
                    endpos = Vector( 0, 0, 900 ),
                    filter = state.box
                } )

                expect( trace.Entity ).to.equal( state.platform )
                expect( callCount ).to.equal( 0 )
            end
        }
    }
} )
