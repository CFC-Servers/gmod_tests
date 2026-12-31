--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:RemoveFromMotionController",

    beforeAll = function()
        scripted_ents.Register( {
            Type = "anim",
            Base = "base_anim",

            Initialize = function( self )
                self.simulationCounts = {}
                self:PhysicsInit( SOLID_VPHYSICS )
            end,

            PhysicsSimulate = function( self, physObj )
                local ent = physObj:GetEntity()
                self.simulationCounts[ent] = ( self.simulationCounts[ent] or 0 ) + 1
            end
        }, "gmod_tests_remove_from_motion_controller" )
    end,

    beforeEach = function( state )
        state.magnet = state.addEntity( "gmod_tests_remove_from_motion_controller", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
        state.magnet:GetPhysicsObject():Wake()

        state.crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl", { origin = "0 200 1000" } )
        state.cratePhys = state.crate:GetPhysicsObject()
        state.cratePhys:Wake()

        state.magnet:StartMotionController()
        state.magnet:AddToMotionController( state.cratePhys )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.RemoveFromMotionController ).to.beA( "function" )
            end
        },

        {
            name = "Returns nothing",
            func = function( state )
                local returnCount = select( "#", state.magnet:RemoveFromMotionController( state.cratePhys ) )
                expect( returnCount ).to.equal( 0 )
            end
        },

        {
            name = "Stops PhysicsSimulate for the given physics object but not for the others",
            async = true,
            coroutine = true,
            func = function( state )
                state.magnet:RemoveFromMotionController( state.cratePhys )

                WaitForTicks( 5 )

                expect( state.magnet.simulationCounts[state.crate] ).to.beNil()
                expect( state.magnet.simulationCounts[state.magnet] ).to.beGreaterThan( 0 )

                done()
            end
        },

        {
            name = "Can remove the physics object of the entity itself",
            async = true,
            coroutine = true,
            func = function( state )
                state.magnet:RemoveFromMotionController( state.magnet:GetPhysicsObject() )

                WaitForTicks( 5 )

                expect( state.magnet.simulationCounts[state.magnet] ).to.beNil()
                expect( state.magnet.simulationCounts[state.crate] ).to.beGreaterThan( 0 )

                done()
            end
        },

        {
            name = "Does nothing for a physics object that isn't in the motion controller",
            func = function( state )
                state.magnet:RemoveFromMotionController( state.cratePhys )

                local subject = function()
                    state.magnet:RemoveFromMotionController( state.cratePhys )
                end

                expect( subject ).to.succeed()
            end
        },

        {
            name = "Errors without a physics object",
            func = function( state )
                local subject = function()
                    state.magnet:RemoveFromMotionController()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'RemoveFromMotionController' (PhysObj expected, got no value)" )
            end
        }
    }
} )
