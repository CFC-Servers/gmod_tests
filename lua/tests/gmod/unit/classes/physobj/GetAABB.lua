--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetAABB",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetAABB ).to.beA( "function" )
            end
        },

        {
            name = "Returns the corners of a box",
            func = function( state )
                state.ent:PhysicsInitBox( Vector( -1, -2, -3 ), Vector( 4, 5, 6 ), "wood" )

                local physObj = state.ent:GetPhysicsObject()
                local mins, maxs = physObj:GetAABB()
                expect( mins.x ).to.aboutEqual( -1, 0.01 )
                expect( mins.y ).to.aboutEqual( -2, 0.01 )
                expect( mins.z ).to.aboutEqual( -3, 0.01 )

                expect( maxs.x ).to.aboutEqual( 4, 0.01 )
                expect( maxs.y ).to.aboutEqual( 5, 0.01 )
                expect( maxs.z ).to.aboutEqual( 6, 0.01 )
            end
        },

        {
            name = "Returns the bounds in local space",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetPos( Vector( 100, 200, 300 ) )
                physObj:SetAngles( Angle( 0, 0, 90 ) )

                local mins, maxs = physObj:GetAABB()
                expect( mins.z ).to.aboutEqual( 0, 0.1 )
                expect( maxs.z ).to.aboutEqual( 45, 0.1 )
            end
        },

        {
            name = "Covers every part of an object with multiple convexes",
            func = function( state )
                state.ent:PhysicsInitMultiConvex( {
                    { Vector( 0, 0, 0 ), Vector( 10, 0, 0 ), Vector( 0, 10, 0 ), Vector( 0, 0, 10 ) },
                    { Vector( 20, 0, 0 ), Vector( 30, 0, 0 ), Vector( 20, 10, 0 ), Vector( 20, 0, 10 ) }
                } )

                local physObj = state.ent:GetPhysicsObject()
                local mins, maxs = physObj:GetAABB()
                expect( mins.x ).to.aboutEqual( 0, 0.01 )
                expect( mins.y ).to.aboutEqual( 0, 0.01 )
                expect( mins.z ).to.aboutEqual( 0, 0.01 )

                expect( maxs.x ).to.aboutEqual( 30, 0.01 )
                expect( maxs.y ).to.aboutEqual( 10, 0.01 )
                expect( maxs.z ).to.aboutEqual( 10, 0.01 )
            end
        },

        {
            name = "Returns nil for a sphere",
            func = function( state )
                state.ent:PhysicsInitSphere( 10, "metal" )

                local physObj = state.ent:GetPhysicsObject()
                local mins, maxs = physObj:GetAABB()
                expect( mins ).to.beNil()
                expect( maxs ).to.beNil()
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:GetAABB()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
