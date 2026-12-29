--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:SetBuoyancyRatio",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.SetBuoyancyRatio ).to.beA( "function" )
            end
        },

        {
            name = "Doesn't wake a sleeping object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:Sleep()
                physObj:SetBuoyancyRatio( 1 )

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beTrue()
            end
        },

        {
            name = "Keeps the mass",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetMass( 33 )
                physObj:SetBuoyancyRatio( 1 )

                local mass = physObj:GetMass()
                expect( mass ).to.equal( 33 )
            end
        },

        {
            name = "Makes an object float in water",
            skip = true,
            func = function()
            end
        },

        {
            name = "Errors when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetBuoyancyRatio( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetBuoyancyRatio' (number expected, got nil)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetBuoyancyRatio()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetBuoyancyRatio' (number expected, got no value)" )
            end
        },

        {
            name = "Errors when given a non-numeric string",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetBuoyancyRatio( "abc" )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetBuoyancyRatio' (number expected, got string)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:SetBuoyancyRatio( 1 )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
