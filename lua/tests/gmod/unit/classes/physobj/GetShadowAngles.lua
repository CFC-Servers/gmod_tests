--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetShadowAngles",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetShadowAngles ).to.beA( "function" )
            end
        },

        {
            name = "Returns the angles of an object that isn't a shadow",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetAngles( Angle( 10, 20, 30 ) )

                local shadowAngles = physObj:GetShadowAngles()
                expect( shadowAngles.p ).to.aboutEqual( 10, 0.01 )
                expect( shadowAngles.y ).to.aboutEqual( 20, 0.01 )
                expect( shadowAngles.r ).to.aboutEqual( 30, 0.01 )
            end
        },

        {
            name = "Returns the current angles and not the target of UpdateShadow",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                state.ent:MakePhysicsObjectAShadow( false, false )

                physObj:UpdateShadow( Vector( 100, 0, 0 ), Angle( 0, 90, 0 ), 0.5 )

                local shadowAngles = physObj:GetShadowAngles()
                expect( shadowAngles.y ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:GetShadowAngles()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
