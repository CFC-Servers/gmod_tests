--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:UseTriggerBounds",

    beforeAll = function()
        scripted_ents.Register( {
            Type = "anim",
            Base = "base_anim",

            Initialize = function( self )
                self.touched = {}

                self:SetSolid( SOLID_BBOX )
                self:SetCollisionBounds( Vector( -10, -10, -10 ), Vector( 10, 10, 10 ) )
                self:SetTrigger( true )
            end,

            StartTouch = function( self, ent )
                self.touched[ent] = true
            end
        }, "gmod_tests_use_trigger_bounds" )
    end,

    beforeEach = function( state )
        state.pickup = state.addEntity( "gmod_tests_use_trigger_bounds", nil, { origin = "0 0 1000" } )

        -- An oil drum is 45 units tall, has a radius of 14.5, and its origin is at the bottom
        state.addOilDrum = function()
            local oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "500 0 1000" } )
            oilDrum:GetPhysicsObject():EnableMotion( false )

            return oilDrum
        end
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.UseTriggerBounds ).to.beA( "function" )
            end
        },

        {
            name = "Toggles FSOLID_USE_TRIGGER_BOUNDS and returns nothing",
            func = function( state )
                local returnCount = select( "#", state.pickup:UseTriggerBounds( true, 24 ) )
                expect( returnCount ).to.equal( 0 )
                expect( state.pickup:GetSolidFlags() ).to.equal( bit.bor( FSOLID_TRIGGER, FSOLID_USE_TRIGGER_BOUNDS ) )

                state.pickup:UseTriggerBounds( false )
                expect( state.pickup:GetSolidFlags() ).to.equal( FSOLID_TRIGGER )
            end
        },

        {
            name = "Does not change the collision bounds",
            func = function( state )
                state.pickup:UseTriggerBounds( true, 24 )

                local boundsMin, boundsMax = state.pickup:GetCollisionBounds()
                expect( boundsMin ).to.equal( Vector( -10, -10, -10 ) )
                expect( boundsMax ).to.equal( Vector( 10, 10, 10 ) )
            end
        },

        {
            name = "Reaches sideways by the given size",
            async = true,
            coroutine = true,
            func = function( state )
                state.pickup:UseTriggerBounds( true, 24 )

                local near = state.addOilDrum()
                local far = state.addOilDrum()

                WaitForTicks( 2 )
                near:SetPos( Vector( 45, 0, 980 ) )
                far:SetPos( Vector( -52, 0, 980 ) )

                WaitForTicks( 5 )
                expect( state.pickup.touched[near] ).to.beTrue()
                expect( state.pickup.touched[far] ).to.beNil()

                done()
            end
        },

        {
            name = "Stays aligned with the world when the entity is rotated",
            async = true,
            coroutine = true,
            func = function( state )
                state.pickup:SetAngles( Angle( 0, 45, 0 ) )
                state.pickup:UseTriggerBounds( true, 24 )

                local besideCorner = state.addOilDrum()

                WaitForTicks( 2 )
                besideCorner:SetPos( Vector( 45, 45, 980 ) )

                WaitForTicks( 5 )
                expect( state.pickup.touched[besideCorner] ).to.beTrue()

                done()
            end
        },

        {
            name = "Reaches upwards by half of the size, and doesn't reach downwards",
            async = true,
            coroutine = true,
            func = function( state )
                state.pickup:UseTriggerBounds( true, 24 )

                local justAbove = state.addOilDrum()
                local farAbove = state.addOilDrum()
                local justBelow = state.addOilDrum()

                WaitForTicks( 2 )
                justAbove:SetPos( Vector( 20, 20, 1018 ) )
                farAbove:SetPos( Vector( -20, -20, 1026 ) )
                justBelow:SetPos( Vector( 0, 0, 940 ) )

                WaitForTicks( 5 )
                expect( state.pickup.touched[justAbove] ).to.beTrue()
                expect( state.pickup.touched[farAbove] ).to.beNil()
                expect( state.pickup.touched[justBelow] ).to.beNil()

                done()
            end
        },

        {
            name = "Does not reach any further without a size, or after it's turned off",
            async = true,
            coroutine = true,
            func = function( state )
                local near = state.addOilDrum()

                WaitForTicks( 2 )
                state.pickup:UseTriggerBounds( true )
                near:SetPos( Vector( 45, 0, 980 ) )

                WaitForTicks( 5 )
                expect( state.pickup.touched[near] ).to.beNil()

                state.pickup:UseTriggerBounds( true, 24 )
                state.pickup:UseTriggerBounds( false )
                near:SetPos( Vector( 44, 0, 980 ) )

                WaitForTicks( 5 )
                expect( state.pickup.touched[near] ).to.beNil()

                done()
            end
        },

        {
            name = "Works on an entity that isn't solid and only collides with the world",
            async = true,
            coroutine = true,
            func = function( state )
                state.pickup:SetNotSolid( true )
                state.pickup:SetCollisionGroup( COLLISION_GROUP_WORLD )
                state.pickup:UseTriggerBounds( true, 24 )

                local near = state.addOilDrum()

                WaitForTicks( 2 )
                near:SetPos( Vector( 45, 0, 980 ) )

                WaitForTicks( 5 )
                expect( state.pickup.touched[near] ).to.beTrue()

                done()
            end
        },

        {
            name = "Does nothing for an entity that isn't a trigger",
            async = true,
            coroutine = true,
            func = function( state )
                state.pickup:SetTrigger( false )
                state.pickup:UseTriggerBounds( true, 24 )

                local near = state.addOilDrum()

                WaitForTicks( 2 )
                near:SetPos( Vector( 45, 0, 980 ) )

                WaitForTicks( 5 )
                expect( state.pickup.touched[near] ).to.beNil()

                done()
            end
        }
    }
} )
