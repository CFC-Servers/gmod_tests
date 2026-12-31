--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetEnergy",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetEnergy ).to.beA( "function" )
            end
        },

        {
            name = "Returns 0 for an object that isn't moving",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local energy = physObj:GetEnergy()
                expect( energy ).to.equal( 0 )
            end
        },

        {
            name = "Returns half of the mass times the speed squared",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetMass( 10 )
                physObj:SetVelocityInstantaneous( Vector( 0, 100, 0 ) )

                local energy = physObj:GetEnergy()
                expect( energy ).to.aboutEqual( 0.5 * 10 * 100 ^ 2, 10 )
            end
        },

        {
            name = "Includes the rotational energy",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                -- Inertia uses meters, energy uses source units
                local unitsPerMeter = 1 / 0.0254

                physObj:SetInertia( Vector( 1, 2, 4 ) )
                physObj:SetAngleVelocityInstantaneous( Vector( 0, 0, 90 ) )

                local expectedEnergy = 0.5 * 4 * math.rad( 90 ) ^ 2 * unitsPerMeter ^ 2
                local energy = physObj:GetEnergy()
                expect( energy ).to.aboutEqual( expectedEnergy, 10 )
            end
        },

        {
            name = "Ignores a velocity from SetVelocity until the next tick",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableDrag( false )
                physObj:SetMass( 10 )
                physObj:SetVelocity( Vector( 100, 0, 0 ) )

                local energyBefore = physObj:GetEnergy()
                expect( energyBefore ).to.equal( 0 )

                WaitForTicks( 3 )

                local energyAfter = physObj:GetEnergy()
                expect( energyAfter ).to.aboutEqual( 50000, 10 )

                done()
            end
        },

        {
            name = "Ignores other velocity changes until the next tick",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableGravity( false )
                physObj:EnableCollisions( false )

                for _, name in ipairs( { "AddVelocity", "ApplyForceCenter", "SetAngleVelocity" } ) do
                    physObj:SetVelocityInstantaneous( Vector( 0, 0, 0 ) )
                    physObj:SetAngleVelocityInstantaneous( Vector( 0, 0, 0 ) )

                    physObj[name]( physObj, Vector( 5000, 0, 0 ) )

                    local energyBefore = physObj:GetEnergy()
                    expect( energyBefore ).to.equal( 0 )

                    WaitForTicks( 3 )

                    local energyAfter = physObj:GetEnergy()
                    expect( energyAfter ).to.beGreaterThan( 0 )
                end

                done()
            end
        },

        {
            name = "Drops to 0 right after SetVelocity replaces an instantaneous velocity",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetVelocityInstantaneous( Vector( 100, 0, 0 ) )
                physObj:SetVelocity( Vector( 100, 0, 0 ) )

                local energy = physObj:GetEnergy()
                expect( energy ).to.equal( 0 )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:GetEnergy()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
