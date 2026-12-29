--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetAngles",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetAngles ).to.beA( "function" )
            end
        },

        {
            name = "Returns an Angle",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local angles = physObj:GetAngles()
                expect( angles ).to.beA( "Angle" )
            end
        },

        {
            name = "Returns a yaw above 180 as a negative yaw",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetAngles( Angle( 0, 270, 0 ) )

                local angles = physObj:GetAngles()
                expect( angles.y ).to.aboutEqual( -90, 0.01 )
            end
        },

        {
            name = "Returns a pitch above 90 as an equivalent rotation with a lower pitch",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetAngles( Angle( 100, 0, 0 ) )

                local angles = physObj:GetAngles()
                expect( angles.p ).to.aboutEqual( 80, 0.01 )

                local expectedForward = Angle( 100, 0, 0 ):Forward()
                local forward = angles:Forward()
                expect( forward.x ).to.aboutEqual( expectedForward.x, 0.01 )
                expect( forward.y ).to.aboutEqual( expectedForward.y, 0.01 )
                expect( forward.z ).to.aboutEqual( expectedForward.z, 0.01 )
            end
        },

        {
            name = "Returns a copy",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetAngles( Angle( 10, 20, 30 ) )

                local copy = physObj:GetAngles()
                copy.y = 99

                local angles = physObj:GetAngles()
                expect( angles.y ).to.aboutEqual( 20, 0.01 )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:GetAngles()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
