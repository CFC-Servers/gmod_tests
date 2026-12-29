--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetVelocityAtPoint",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetVelocityAtPoint ).to.beA( "function" )
            end
        },

        {
            name = "Returns the object's velocity at its center of mass",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetVelocity( Vector( 5, 0, 0 ) )
                physObj:SetAngleVelocity( Vector( 0, 0, 90 ) )

                local center = physObj:LocalToWorld( physObj:GetMassCenter() )
                local velocity = physObj:GetVelocityAtPoint( center )
                    expect( velocity.x ).to.aboutEqual( 5, 0.01 )
                expect( velocity.y ).to.aboutEqual( 0, 0.01 )
                expect( velocity.z ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Includes the spin for a point away from the center of mass",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetVelocity( Vector( 5, 0, 0 ) )
                physObj:SetAngleVelocity( Vector( 0, 0, 90 ) )

                local center = physObj:LocalToWorld( physObj:GetMassCenter() )
                local velocity = physObj:GetVelocityAtPoint( center + Vector( 10, 0, 0 ) )
                    expect( velocity.x ).to.aboutEqual( 5, 0.01 )
                expect( velocity.y ).to.aboutEqual( 10 * math.rad( 90 ), 0.01 )
                expect( velocity.z ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Works for points outside of the object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetAngleVelocity( Vector( 0, 0, 90 ) )

                local center = physObj:LocalToWorld( physObj:GetMassCenter() )
                local velocity = physObj:GetVelocityAtPoint( center + Vector( 1000, 0, 0 ) )
                    expect( velocity.y ).to.aboutEqual( 1000 * math.rad( 90 ), 0.1 )
            end
        },

        {
            name = "Errors when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:GetVelocityAtPoint( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GetVelocityAtPoint' (Vector expected, got nil)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:GetVelocityAtPoint()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GetVelocityAtPoint' (Vector expected, got no value)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:GetVelocityAtPoint( Vector( 0, 0, 0 ) )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
