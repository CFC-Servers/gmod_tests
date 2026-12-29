--- @type GLuaTest_TestGroup
return WithPhysicsPlatform( {
    groupName = "PhysObj:SetMaterial",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.SetMaterial ).to.beA( "function" )
            end
        },

        {
            name = "Sets the material",
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                physObj:SetMaterial( "metal" )

                local material = physObj:GetMaterial()
                expect( material ).to.equal( "metal" )
            end
        },

        {
            name = "Ignores the case of the name",
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                physObj:SetMaterial( "METAL" )

                local material = physObj:GetMaterial()
                expect( material ).to.equal( "metal" )
            end
        },

        {
            name = "Keeps the current material when the name doesn't exist",
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                physObj:SetMaterial( "metal" )
                physObj:SetMaterial( "gmod_tests_not_a_material" )

                local material = physObj:GetMaterial()
                expect( material ).to.equal( "metal" )
            end
        },

        {
            name = "Keeps the current material when given an empty string",
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                physObj:SetMaterial( "metal" )
                physObj:SetMaterial( "" )

                local material = physObj:GetMaterial()
                expect( material ).to.equal( "metal" )
            end
        },

        {
            name = "Keeps the mass",
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                physObj:SetMass( 33 )
                physObj:SetMaterial( "metal" )

                local mass = physObj:GetMass()
                expect( mass ).to.equal( 33 )
            end
        },

        {
            name = "Wakes a sleeping object",
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                physObj:Sleep()
                physObj:SetMaterial( "metal" )

                local asleep = physObj:IsAsleep()
                expect( asleep ).to.beFalse()
            end
        },

        {
            name = "Changes the friction with other objects",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                physObj:SetMaterial( "gmod_ice" )

                WaitForTicks( 40 )

                local contact = physObj:GetFrictionSnapshot()[1]
                expect( contact.FrictionCoefficient ).to.beLessThan( 0.1 )

                done()
            end
        },

        {
            name = "Errors when given nil",
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                local subject = function()
                    physObj:SetMaterial( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetMaterial' (string expected, got nil)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                local subject = function()
                    physObj:SetMaterial()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetMaterial' (string expected, got no value)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.box:GetPhysicsObject()
                state.box:PhysicsDestroy()

                local subject = function()
                    physObj:SetMaterial( "metal" )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
} )
