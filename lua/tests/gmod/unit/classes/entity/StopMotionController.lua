--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:StopMotionController",

    beforeAll = function()
        scripted_ents.Register( {
            Type = "anim",
            Base = "base_anim",

            Initialize = function( self )
                self.simulatedObjects = {}
                self:PhysicsInit( SOLID_VPHYSICS )
                self:GetPhysicsObject():Wake()
            end,

            PhysicsSimulate = function( self, physObj )
                table.insert( self.simulatedObjects, physObj )
            end
        }, "gmod_tests_stop_motion_controller" )
    end,

    beforeEach = function( state )
        state.thruster = state.addEntity( "gmod_tests_stop_motion_controller", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
        state.thruster:StartMotionController()
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.StopMotionController ).to.beA( "function" )
            end
        },

        {
            name = "Returns nothing",
            func = function( state )
                local returnCount = select( "#", state.thruster:StopMotionController() )
                expect( returnCount ).to.equal( 0 )
            end
        },

        {
            name = "Stops PhysicsSimulate from running",
            async = true,
            coroutine = true,
            func = function( state )
                WaitForTicks( 5 )

                local countBeforeStop = #state.thruster.simulatedObjects
                expect( countBeforeStop ).to.beGreaterThan( 0 )

                state.thruster:StopMotionController()

                WaitForTicks( 5 )
                expect( #state.thruster.simulatedObjects ).to.equal( countBeforeStop )

                done()
            end
        },

        {
            name = "Also stops it for physics objects from other entities",
            async = true,
            coroutine = true,
            func = function( state )
                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl", { origin = "200 0 1000" } )
                local cratePhys = crate:GetPhysicsObject()
                cratePhys:Wake()

                state.thruster:AddToMotionController( cratePhys )
                state.thruster:StopMotionController()

                WaitForTicks( 5 )
                expect( #state.thruster.simulatedObjects ).to.equal( 0 )

                done()
            end
        },

        {
            name = "Lets the motion controller be started again",
            async = true,
            coroutine = true,
            func = function( state )
                state.thruster:StopMotionController()
                state.thruster:StartMotionController()

                WaitForTicks( 5 )
                expect( #state.thruster.simulatedObjects ).to.beGreaterThan( 0 )

                done()
            end
        },

        {
            name = "Does nothing when the motion controller was already stopped",
            func = function( state )
                local subject = function()
                    state.thruster:StopMotionController()
                    state.thruster:StopMotionController()
                end

                expect( subject ).to.succeed()
            end
        }
    }
} )
