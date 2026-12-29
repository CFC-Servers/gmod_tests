--- @type GLuaTest_TestGroup
return WithPhysicsPlatform( {
    groupName = "PhysObj:GetStress",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetStress ).to.beA( "function" )
            end
        },

        {
            name = "Returns zeros when nothing is touching the object",
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                local external, internal = physObj:GetStress()
                expect( external ).to.equal( 0 )
                expect( internal ).to.equal( 0 )
            end
        },

        {
            name = "Returns the mass of a resting object as its first value",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                physObj:SetMass( 50 )

                WaitForTicks( 60 )

                local external, internal = physObj:GetStress()
                expect( external ).to.aboutEqual( 50, 2 )
                expect( internal ).to.aboutEqual( 0, 2 )

                done()
            end
        },

        {
            name = "Returns the mass resting on a frozen object as its second value",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                physObj:SetMass( 50 )

                WaitForTicks( 60 )

                local platformPhys = state.platform:GetPhysicsObject()
                local external, internal = platformPhys:GetStress()
                expect( external ).to.aboutEqual( 0, 2 )
                expect( internal ).to.aboutEqual( 50, 2 )

                done()
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.box:GetPhysicsObject()
                state.box:PhysicsDestroy()

                local subject = function()
                    physObj:GetStress()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
} )
