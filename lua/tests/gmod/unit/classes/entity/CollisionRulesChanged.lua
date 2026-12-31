--- @type GLuaTest_TestGroup
return WithPhysicsPlatform( {
    groupName = "Entity:CollisionRulesChanged",

    beforeEach = function( state )
        state.shouldCollide = true

        hook.Add( "ShouldCollide", "gmod_tests", function()
            return state.shouldCollide
        end )

        state.box:SetCustomCollisionCheck( true )
        state.box:CollisionRulesChanged()
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.CollisionRulesChanged ).to.beA( "function" )
            end
        },

        {
            name = "Returns nothing",
            func = function( state )
                local returnCount = select( "#", state.box:CollisionRulesChanged() )
                expect( returnCount ).to.equal( 0 )
            end
        },

        {
            name = "Applies a new GM:ShouldCollide result to an entity that is already falling towards another",
            async = true,
            coroutine = true,
            func = function( state )
                state.box:GetPhysicsObject():SetPos( Vector( 0, 0, 1030 ) )

                WaitForTicks( 3 )
                state.shouldCollide = false
                state.box:CollisionRulesChanged()

                WaitForTicks( 40 )
                expect( state.box:GetPos().z ).to.beLessThan( 1000 )

                done()
            end
        },

        {
            name = "Also works when it's called on the other entity",
            async = true,
            coroutine = true,
            func = function( state )
                state.box:GetPhysicsObject():SetPos( Vector( 0, 0, 1030 ) )

                WaitForTicks( 3 )
                state.shouldCollide = false
                state.platform:CollisionRulesChanged()

                WaitForTicks( 40 )
                expect( state.box:GetPos().z ).to.beLessThan( 1000 )

                done()
            end
        },

        {
            name = "Does not separate entities that are already touching until they move apart",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                WaitForTicks( 20 )
                state.shouldCollide = false
                state.box:CollisionRulesChanged()
                physObj:Wake()

                WaitForTicks( 30 )
                expect( state.box:GetPos().z ).to.aboutEqual( 1015, 1 )

                physObj:Wake()
                physObj:SetVelocity( Vector( 0, 0, 100 ) )

                WaitForTicks( 50 )
                expect( state.box:GetPos().z ).to.beLessThan( 1000 )

                done()
            end
        },

        {
            name = "Works on an entity without a physics object",
            func = function( state )
                state.box:PhysicsDestroy()

                local subject = function()
                    state.box:CollisionRulesChanged()
                end

                expect( subject ).to.succeed()
            end
        },

        {
            name = "Errors when called on a NULL entity",
            func = function()
                local subject = function()
                    NULL:CollisionRulesChanged()
                end

                expect( subject ).to.errWith( "Tried to use a NULL entity!" )
            end
        }
    }
} )
