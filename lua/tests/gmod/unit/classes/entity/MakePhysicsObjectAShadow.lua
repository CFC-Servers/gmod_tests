--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:MakePhysicsObjectAShadow",

    beforeEach = function( state )
        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
        state.physObj = state.oilDrum:GetPhysicsObject()

        state.hitWithCrate = function()
            local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl", { origin = "-80 12 1030" } )
            local cratePhys = crate:GetPhysicsObject()
            cratePhys:SetMass( 5000 )
            cratePhys:EnableGravity( false )
            cratePhys:SetVelocity( Vector( 800, 0, 0 ) )

            state.farthestDistance, state.largestTurn = 0, 0
            hook.Add( "Think", "gmod_tests", function()
                local angles = state.physObj:GetAngles()
                local turn = 1 - math.min( angles:Up().z, angles:Forward().x )

                state.farthestDistance = math.max( state.farthestDistance, state.physObj:GetPos():Distance( Vector( 0, 0, 1000 ) ) )
                state.largestTurn = math.max( state.largestTurn, turn )
            end )
        end
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.MakePhysicsObjectAShadow ).to.beA( "function" )
            end
        },

        {
            name = "Returns nothing",
            func = function( state )
                local returnCount = select( "#", state.oilDrum:MakePhysicsObjectAShadow() )
                expect( returnCount ).to.equal( 0 )
            end
        },

        {
            name = "Keeps the same physics object but replaces its mass and material",
            func = function( state )
                state.physObj:SetMass( 77 )
                state.oilDrum:MakePhysicsObjectAShadow()

                expect( state.physObj ).to.beValid()
                expect( state.oilDrum:GetPhysicsObject() ).to.equal( state.physObj )

                expect( state.physObj:GetMass() ).to.equal( 50000 )
                expect( state.physObj:GetMaterial() ).to.equal( "$MATERIAL_INDEX_SHADOW" )
            end
        },

        {
            name = "Stops the entity from falling",
            async = true,
            coroutine = true,
            func = function( state )
                state.physObj:Wake()
                state.oilDrum:MakePhysicsObjectAShadow()

                WaitForTicks( 20 )
                expect( state.oilDrum:GetPos().z ).to.aboutEqual( 1000, 0.1 )

                done()
            end
        },

        {
            name = "Keeps a custom mass with allowPhysicsMovement",
            func = function( state )
                state.physObj:SetMass( 77 )
                state.oilDrum:MakePhysicsObjectAShadow( true )

                expect( state.physObj:GetMass() ).to.equal( 77 )
                expect( state.physObj:GetMaterial() ).to.equal( "$MATERIAL_INDEX_SHADOW" )
            end
        },

        {
            name = "Keeps the contents, game flags and frozen state",
            func = function( state )
                state.physObj:SetContents( CONTENTS_WATER )
                state.physObj:AddGameFlag( FVPHYSICS_NO_IMPACT_DMG )
                state.physObj:EnableMotion( false )

                state.oilDrum:MakePhysicsObjectAShadow()

                expect( state.physObj:GetContents() ).to.equal( CONTENTS_WATER )
                expect( state.physObj:HasGameFlag( FVPHYSICS_NO_IMPACT_DMG ) ).to.beTrue()
                expect( state.physObj:IsMotionEnabled() ).to.beFalse()
            end
        },

        {
            name = "Ignores the velocity of its physics object, even with both arguments",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:MakePhysicsObjectAShadow( true, true )
                state.physObj:SetVelocity( Vector( 500, 0, 0 ) )

                WaitForTicks( 20 )
                expect( state.physObj:GetPos():Distance( Vector( 0, 0, 1000 ) ) ).to.aboutEqual( 0, 0.1 )

                done()
            end
        },

        {
            name = "Can't be pushed or turned without arguments",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:MakePhysicsObjectAShadow()
                state.hitWithCrate()

                WaitForTicks( 40 )
                expect( state.farthestDistance ).to.beLessThan( 1 )
                expect( state.largestTurn ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Can be pushed but not turned with only allowPhysicsMovement",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:MakePhysicsObjectAShadow( true )
                state.hitWithCrate()

                WaitForTicks( 40 )
                expect( state.farthestDistance ).to.beGreaterThan( 30 )
                expect( state.largestTurn ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Can be pushed and turned with both arguments",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:MakePhysicsObjectAShadow( true, true )
                state.hitWithCrate()

                WaitForTicks( 40 )
                expect( state.farthestDistance ).to.beGreaterThan( 30 )
                expect( state.largestTurn ).to.beGreaterThan( 0.2 )

                done()
            end
        },

        {
            name = "Does nothing without a physics object",
            func = function( state )
                state.oilDrum:PhysicsDestroy()
                state.oilDrum:MakePhysicsObjectAShadow()

                expect( state.oilDrum:GetPhysicsObject() ).to.beInvalid()
            end
        },

        {
            name = "Errors when called on a NULL entity",
            func = function()
                local subject = function()
                    NULL:MakePhysicsObjectAShadow()
                end

                expect( subject ).to.errWith( "Tried to use a NULL entity!" )
            end
        }
    }
} )
