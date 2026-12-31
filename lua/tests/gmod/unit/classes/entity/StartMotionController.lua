--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:StartMotionController",

    beforeAll = function()
        scripted_ents.Register( {
            Type = "anim",
            Base = "base_anim",

            Initialize = function( self )
                self.simulations = {}
                self:PhysicsInit( SOLID_VPHYSICS )
                self:GetPhysicsObject():Wake()
            end,

            PhysicsSimulate = function( self, physObj, deltaTime )
                table.insert( self.simulations, {
                    physObj = physObj,
                    deltaTime = deltaTime,
                    tick = engine.TickCount()
                } )

                return Vector(), self.force or Vector(), self.simulationType
            end
        }, "gmod_tests_start_motion_controller" )
    end,

    beforeEach = function( state )
        state.thruster = state.addEntity( "gmod_tests_start_motion_controller", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
        state.physObj = state.thruster:GetPhysicsObject()
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.StartMotionController ).to.beA( "function" )
            end
        },

        {
            name = "Returns nothing",
            func = function( state )
                local returnCount = select( "#", state.thruster:StartMotionController() )
                expect( returnCount ).to.equal( 0 )
            end
        },

        {
            name = "Runs PhysicsSimulate every tick with the physics object and the length of a tick",
            async = true,
            coroutine = true,
            func = function( state )
                state.thruster:StartMotionController()

                WaitForTicks( 5 )

                local first, second = state.thruster.simulations[1], state.thruster.simulations[2]
                expect( first.physObj ).to.equal( state.physObj )
                expect( first.deltaTime ).to.aboutEqual( engine.TickInterval(), 0.0001 )
                expect( second.tick ).to.equal( first.tick + 1 )

                done()
            end
        },

        {
            name = "Is needed for PhysicsSimulate to run",
            async = true,
            coroutine = true,
            func = function( state )
                WaitForTicks( 5 )
                expect( #state.thruster.simulations ).to.equal( 0 )

                done()
            end
        },

        {
            name = "Still runs PhysicsSimulate once per tick when it's called twice",
            async = true,
            coroutine = true,
            func = function( state )
                state.thruster:StartMotionController()
                state.thruster:StartMotionController()

                WaitForTicks( 5 )

                local first, second = state.thruster.simulations[1], state.thruster.simulations[2]
                expect( second.tick ).to.equal( first.tick + 1 )

                done()
            end
        },

        {
            name = "Does not run PhysicsSimulate while the physics object is asleep or frozen",
            async = true,
            coroutine = true,
            func = function( state )
                state.thruster:StartMotionController()
                state.physObj:Sleep()

                WaitForTicks( 5 )
                expect( #state.thruster.simulations ).to.equal( 0 )

                state.physObj:Wake()
                state.physObj:EnableMotion( false )

                WaitForTicks( 5 )
                expect( #state.thruster.simulations ).to.equal( 0 )

                done()
            end
        },

        {
            name = "Pushes along the axes of the world with SIM_GLOBAL_ACCELERATION",
            async = true,
            coroutine = true,
            func = function( state )
                state.thruster:SetAngles( Angle( 0, 90, 0 ) )
                state.thruster.force = Vector( 1000, 0, 0 )
                state.thruster.simulationType = SIM_GLOBAL_ACCELERATION
                state.thruster:StartMotionController()

                WaitForTicks( 5 )

                local velocity = state.physObj:GetVelocity()
                expect( velocity.x ).to.beGreaterThan( 40 )
                expect( velocity.y ).to.aboutEqual( 0, 1 )

                done()
            end
        },

        {
            name = "Pushes along the axes of the entity with SIM_LOCAL_ACCELERATION",
            async = true,
            coroutine = true,
            func = function( state )
                state.thruster:SetAngles( Angle( 0, 90, 0 ) )
                state.thruster.force = Vector( 1000, 0, 0 )
                state.thruster.simulationType = SIM_LOCAL_ACCELERATION
                state.thruster:StartMotionController()

                WaitForTicks( 5 )

                local velocity = state.physObj:GetVelocity()
                expect( velocity.x ).to.aboutEqual( 0, 1 )
                expect( velocity.y ).to.beGreaterThan( 40 )

                done()
            end
        },

        {
            name = "Divides the push by the mass with SIM_GLOBAL_FORCE",
            async = true,
            coroutine = true,
            func = function( state )
                state.physObj:SetMass( 100 )
                state.thruster.force = Vector( 100000, 0, 0 )
                state.thruster.simulationType = SIM_GLOBAL_FORCE
                state.thruster:StartMotionController()

                WaitForTicks( 5 )

                local simulationCount = #state.thruster.simulations
                local expectedSpeed = 1000 * engine.TickInterval() * simulationCount
                expect( state.physObj:GetVelocity().x ).to.aboutEqual( expectedSpeed, expectedSpeed * 0.3 )

                done()
            end
        },

        {
            name = "Ignores the forces when PhysicsSimulate doesn't return a SIM type",
            async = true,
            coroutine = true,
            func = function( state )
                state.thruster.force = Vector( 1000, 0, 0 )
                state.thruster:StartMotionController()

                WaitForTicks( 5 )

                expect( #state.thruster.simulations ).to.beGreaterThan( 0 )
                expect( state.physObj:GetVelocity().x ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Stops running PhysicsSimulate once PhysicsInit makes a new physics object",
            async = true,
            coroutine = true,
            func = function( state )
                state.thruster:StartMotionController()
                state.thruster:PhysicsInit( SOLID_VPHYSICS )
                state.thruster:GetPhysicsObject():Wake()

                WaitForTicks( 5 )
                expect( #state.thruster.simulations ).to.equal( 0 )

                state.thruster:StartMotionController()

                WaitForTicks( 5 )
                expect( #state.thruster.simulations ).to.beGreaterThan( 0 )

                done()
            end
        },

        {
            name = "Never runs PhysicsSimulate for a prop, and doesn't error",
            async = true,
            coroutine = true,
            func = function( state )
                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl", { origin = "0 200 1000" } )

                local simulationCount = 0
                crate.PhysicsSimulate = function()
                    simulationCount = simulationCount + 1
                end

                crate:StartMotionController()
                crate:GetPhysicsObject():Wake()

                WaitForTicks( 5 )
                expect( simulationCount ).to.equal( 0 )

                done()
            end
        }
    }
} )
