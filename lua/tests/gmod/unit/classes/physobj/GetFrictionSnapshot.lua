--- @type GLuaTest_TestGroup
return WithPhysicsPlatform( {
    groupName = "PhysObj:GetFrictionSnapshot",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetFrictionSnapshot ).to.beA( "function" )
            end
        },

        {
            name = "Returns an empty table when nothing is touching the object",
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                local snapshot = physObj:GetFrictionSnapshot()
                expect( snapshot ).to.deepEqual( {} )
            end
        },

        {
            name = "Describes the contacts with the object below",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                local platformPhys = state.platform:GetPhysicsObject()

                WaitForTicks( 40 )

                local snapshot = physObj:GetFrictionSnapshot()
                expect( #snapshot ).to.beGreaterThan( 0 )

                local contact = snapshot[1]
                expect( contact.Other ).to.equal( platformPhys )
                expect( contact.Normal.z ).to.aboutEqual( -1, 0.01 )
                expect( contact.ContactPoint.z ).to.aboutEqual( 1005, 1 )
                expect( contact.FrictionCoefficient ).to.beGreaterThan( 0 )
                expect( contact.EnergyAbsorbed ).to.beA( "number" )
                expect( contact.NormalForce ).to.beA( "number" )

                done()
            end
        },

        {
            name = "Returns the surface property index of both objects",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                WaitForTicks( 40 )

                local contact = physObj:GetFrictionSnapshot()[1]
                expect( contact.Material ).to.equal( util.GetSurfaceIndex( "wood" ) )
                expect( contact.MaterialOther ).to.equal( util.GetSurfaceIndex( "metal" ) )

                done()
            end
        },

        {
            name = "Has a normal that points the other way for the object below",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                local platformPhys = state.platform:GetPhysicsObject()

                WaitForTicks( 40 )

                local contact = platformPhys:GetFrictionSnapshot()[1]
                expect( contact.Other ).to.equal( physObj )
                expect( contact.Normal.z ).to.aboutEqual( 1, 0.01 )

                done()
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.box:GetPhysicsObject()
                state.box:PhysicsDestroy()

                local subject = function()
                    physObj:GetFrictionSnapshot()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
} )
