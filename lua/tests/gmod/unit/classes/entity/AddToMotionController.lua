--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:AddToMotionController",

    beforeAll = function()
        scripted_ents.Register( {
            Type = "anim",
            Base = "base_anim",

            Initialize = function( self )
                self.simulatedObjects = {}
                self:PhysicsInit( SOLID_VPHYSICS )
            end,

            PhysicsSimulate = function( self, physObj )
                table.insert( self.simulatedObjects, physObj )
                return Vector(), Vector( 1000, 0, 0 ), SIM_GLOBAL_ACCELERATION
            end
        }, "gmod_tests_add_to_motion_controller" )
    end,

    beforeEach = function( state )
        state.magnet = state.addEntity( "gmod_tests_add_to_motion_controller", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )

        state.crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl", { origin = "0 200 1000" } )
        state.cratePhys = state.crate:GetPhysicsObject()
        state.cratePhys:Wake()
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.AddToMotionController ).to.beA( "function" )
            end
        },

        {
            name = "Returns nothing",
            func = function( state )
                state.magnet:StartMotionController()

                local returnCount = select( "#", state.magnet:AddToMotionController( state.cratePhys ) )
                expect( returnCount ).to.equal( 0 )
            end
        },

        {
            name = "Runs PhysicsSimulate for a physics object from another entity, and moves it",
            async = true,
            coroutine = true,
            func = function( state )
                state.magnet:StartMotionController()
                state.magnet:AddToMotionController( state.cratePhys )

                WaitForTicks( 5 )

                expect( state.magnet.simulatedObjects[1] ).to.equal( state.cratePhys )
                expect( state.cratePhys:GetVelocity().x ).to.beGreaterThan( 40 )

                done()
            end
        },

        {
            name = "Does nothing before StartMotionController",
            async = true,
            coroutine = true,
            func = function( state )
                state.magnet:AddToMotionController( state.cratePhys )

                WaitForTicks( 5 )
                expect( #state.magnet.simulatedObjects ).to.equal( 0 )

                done()
            end
        },

        {
            name = "Does not push twice as hard when the same object is added twice",
            async = true,
            coroutine = true,
            func = function( state )
                state.magnet:StartMotionController()
                state.magnet:AddToMotionController( state.cratePhys )
                state.magnet:AddToMotionController( state.cratePhys )

                WaitForTicks( 5 )

                local fullSpeed = 1000 * engine.TickInterval() * 5
                expect( state.cratePhys:GetVelocity().x ).to.beBetween( fullSpeed * 0.5, fullSpeed * 1.3 )

                done()
            end
        },

        {
            name = "Takes over a new physics object after PhysicsInit",
            async = true,
            coroutine = true,
            func = function( state )
                state.magnet:StartMotionController()
                state.magnet:PhysicsInit( SOLID_VPHYSICS )

                local newPhysObj = state.magnet:GetPhysicsObject()
                newPhysObj:Wake()
                state.magnet:AddToMotionController( newPhysObj )

                WaitForTicks( 5 )
                expect( state.magnet.simulatedObjects[1] ).to.equal( newPhysObj )

                done()
            end
        },

        {
            name = "Stops running PhysicsSimulate once the other entity is removed",
            async = true,
            coroutine = true,
            func = function( state )
                state.magnet:StartMotionController()
                state.magnet:AddToMotionController( state.cratePhys )

                WaitForTicks( 5 )
                expect( #state.magnet.simulatedObjects ).to.beGreaterThan( 0 )
                state.crate:Remove()

                WaitForTicks( 2 )
                local countAfterRemoval = #state.magnet.simulatedObjects

                WaitForTicks( 5 )
                expect( #state.magnet.simulatedObjects ).to.equal( countAfterRemoval )

                done()
            end
        },

        {
            name = "Errors when given an entity instead of its physics object",
            func = function( state )
                local subject = function()
                    state.magnet:AddToMotionController( state.crate )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'AddToMotionController' (PhysObj expected, got userdata)" )
            end
        }
    }
} )
