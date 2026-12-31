--- @type GLuaTest_TestGroup
return WithBotTestTools( WithEntityTools( {
    groupName = "Entity:Dissolve",

    beforeEach = function( state )
        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.Dissolve ).to.beA( "function" )
            end
        },

        {
            name = "Starts right away and returns nothing",
            func = function( state )
                local returnCount = select( "#", state.oilDrum:Dissolve() )
                expect( returnCount ).to.equal( 0 )

                expect( state.oilDrum:IsFlagSet( FL_DISSOLVING ) ).to.beTrue()
                expect( state.oilDrum:GetPhysicsObject():IsGravityEnabled() ).to.beFalse()

                local dissolver = state.oilDrum:GetChildren()[1]
                expect( dissolver:GetClass() ).to.equal( "env_entity_dissolver" )
            end
        },

        {
            name = "Does not add a second dissolver when the entity is already dissolving",
            func = function( state )
                state.oilDrum:Dissolve()
                state.oilDrum:Dissolve()

                expect( #state.oilDrum:GetChildren() ).to.equal( 1 )
            end
        },

        {
            name = "Passes the type, magnitude and origin to the dissolver",
            func = function( state )
                state.oilDrum:Dissolve( 2, 77, Vector( 1, 2, 3 ) )

                local dissolver = state.oilDrum:GetChildren()[1]
                expect( dissolver:GetInternalVariable( "dissolvetype" ) ).to.equal( 2 )
                expect( dissolver:GetInternalVariable( "magnitude" ) ).to.equal( 77 )
                expect( dissolver:GetInternalVariable( "m_vDissolverOrigin" ) ).to.equal( Vector( 1, 2, 3 ) )
            end
        },

        {
            name = "Removes the entity after two seconds",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:Dissolve()

                WaitForTicks( 120 )
                expect( state.oilDrum ).to.beValid()

                WaitForTicks( 25 )
                expect( state.oilDrum ).to.beInvalid()

                done()
            end
        },

        {
            name = "Removes the entity later with a delay, but starts dissolving right away",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:Dissolve( 0, 0, nil, 1 )
                expect( state.oilDrum:IsFlagSet( FL_DISSOLVING ) ).to.beTrue()

                WaitForTicks( 150 )
                expect( state.oilDrum ).to.beValid()

                WaitForTicks( 65 )
                expect( state.oilDrum ).to.beInvalid()

                done()
            end
        },

        {
            name = "Dissolves an entity with EFL_NO_DISSOLVE anyway",
            func = function( state )
                state.oilDrum:AddEFlags( EFL_NO_DISSOLVE )
                state.oilDrum:Dissolve()

                expect( state.oilDrum:IsFlagSet( FL_DISSOLVING ) ).to.beTrue()
                expect( #state.oilDrum:GetChildren() ).to.equal( 1 )
            end
        },

        {
            name = "Kills a player without removing them",
            async = true,
            coroutine = true,
            func = function( state )
                state.bot = state.addBot()
                state.bot:Spawn()
                state.bot:Dissolve()

                WaitForTicks( 5 )
                expect( state.bot:Alive() ).to.beFalse()

                WaitForTicks( 150 )
                expect( state.bot ).to.beValid()
                expect( state.bot:IsFlagSet( FL_DISSOLVING ) ).to.beFalse()

                done()
            end,

            cleanup = function( state )
                if IsValid( state.bot ) then state.bot:Spawn() end
            end
        },

        {
            name = "Does nothing to the world",
            func = function()
                local world = game.GetWorld()
                world:Dissolve()

                expect( world:IsFlagSet( FL_DISSOLVING ) ).to.beFalse()
            end
        },

        {
            name = "Errors when the type isn't a number",
            func = function( state )
                local subject = function()
                    state.oilDrum:Dissolve( "electrical" )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'Dissolve' (number expected, got string)" )
            end
        }
    }
} ) )
