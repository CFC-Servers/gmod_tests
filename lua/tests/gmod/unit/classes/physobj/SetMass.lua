--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:SetMass",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.SetMass ).to.beA( "function" )
            end
        },

        {
            name = "Sets the mass",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetMass( 10 )

                local mass = physObj:GetMass()
                expect( mass ).to.equal( 10 )
            end
        },

        {
            name = "Accepts the documented minimum of 0.1",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetMass( 0.1 )

                local mass = physObj:GetMass()
                expect( mass ).to.aboutEqual( 0.1 )
            end
        },

        {
            name = "Sets a mass of 1 when given a positive mass below 0.1",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetMass( 0.05 )

                local mass = physObj:GetMass()
                expect( mass ).to.equal( 1 )
            end
        },

        {
            name = "Sets a mass of 1 when given zero",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetMass( 0 )

                local mass = physObj:GetMass()
                expect( mass ).to.equal( 1 )
            end
        },

        {
            name = "Sets a mass of 1 when given a negative mass",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetMass( -5 )

                local mass = physObj:GetMass()
                expect( mass ).to.equal( 1 )
            end
        },

        {
            name = "Accepts the documented maximum of 50000",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetMass( 50000 )

                local mass = physObj:GetMass()
                expect( mass ).to.equal( 50000 )
            end
        },

        {
            name = "Clamps masses above 50000",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetMass( 50001 )

                local mass = physObj:GetMass()
                expect( mass ).to.equal( 50000 )
            end
        },

        {
            name = "Converts numeric strings to numbers",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetMass( "12" )

                local mass = physObj:GetMass()
                expect( mass ).to.equal( 12 )
            end
        },

        {
            name = "Scales the inertia by the same factor as the mass",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetMass( 10 )
                physObj:SetInertia( Vector( 1, 2, 4 ) )
                physObj:SetMass( 20 )

                local inertia = physObj:GetInertia()
                expect( inertia.x ).to.aboutEqual( 2, 0.001 )
                expect( inertia.y ).to.aboutEqual( 4, 0.001 )
                expect( inertia.z ).to.aboutEqual( 8, 0.001 )
            end
        },

        {
            name = "Changes the mass of a frozen object without unfreezing it",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( false )
                physObj:SetMass( 40 )

                local mass = physObj:GetMass()
                expect( mass ).to.equal( 40 )

                local motionEnabled = physObj:IsMotionEnabled()
                expect( motionEnabled ).to.beFalse()
            end
        },

        {
            name = "Does not wake a sleeping object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Sleep()
                physObj:SetMass( 40 )

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beTrue()
            end
        },

        {
            name = "Errors when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetMass( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetMass' (number expected, got nil)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetMass()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetMass' (number expected, got no value)" )
            end
        },

        {
            name = "Errors when given a non-numeric string",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetMass( "abc" )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetMass' (number expected, got string)" )
            end
        },

        {
            name = "Doesn't change how fast the object falls without drag",
            async = true,
            coroutine = true,
            func = function( state )
                state.heavy = MakeTestEntity( nil, nil, true )

                local light = state.ent:GetPhysicsObject()
                light:EnableCollisions( false )
                light:EnableDrag( false )
                light:SetMass( 1 )

                local heavy = state.heavy:GetPhysicsObject()
                heavy:EnableCollisions( false )
                heavy:EnableDrag( false )
                heavy:SetMass( 5000 )

                WaitForTicks( 20 )

                local lightHeight = light:GetPos().z
                local heavyHeight = heavy:GetPos().z
                expect( lightHeight ).to.beLessThan( -10 )
                expect( heavyHeight ).to.aboutEqual( lightHeight, 0.1 )

                done()
            end,
            cleanup = function( state )
                SafeRemoveEntity( state.heavy )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:SetMass( 10 )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
