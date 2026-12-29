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
        }
    }
}, { shouldSpawn = true } )
