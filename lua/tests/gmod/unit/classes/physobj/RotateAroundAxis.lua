--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:RotateAroundAxis",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.RotateAroundAxis ).to.beA( "function" )
            end
        },

        {
            name = "Returns the same angle as Angle:RotateAroundAxis",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetAngles( Angle( 0, 90, 0 ) )

                local expected = Angle( 0, 90, 0 )
                expected:RotateAroundAxis( Vector( 1, 0, 0 ), 20 )

                local rotated = physObj:RotateAroundAxis( Vector( 1, 0, 0 ), 20 )
                expect( rotated.p ).to.aboutEqual( expected.p, 0.01 )
                expect( rotated.y ).to.aboutEqual( expected.y, 0.01 )
                expect( rotated.r ).to.aboutEqual( expected.r, 0.01 )
            end
        },

        {
            name = "Doesn't rotate the object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetAngles( Angle( 0, 30, 0 ) )
                physObj:RotateAroundAxis( Vector( 0, 0, 1 ), 90 )

                local angles = physObj:GetAngles()
                expect( angles.y ).to.aboutEqual( 30, 0.01 )
            end
        },

        {
            name = "Rotates the other way for a negative amount",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local rotated = physObj:RotateAroundAxis( Vector( 0, 0, 1 ), -90 )
                expect( rotated.y ).to.aboutEqual( -90, 0.01 )
            end
        },

        {
            name = "Ignores the length of the axis",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local rotated = physObj:RotateAroundAxis( Vector( 0, 0, 5 ), 90 )
                expect( rotated.y ).to.aboutEqual( 90, 0.01 )
            end
        },

        {
            name = "Errors when the axis is nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:RotateAroundAxis( nil, 90 )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'RotateAroundAxis' (Vector expected, got nil)" )
            end
        },

        {
            name = "Errors when the amount is nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:RotateAroundAxis( Vector( 0, 0, 1 ), nil )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'RotateAroundAxis' (number expected, got nil)" )
            end
        },

        {
            name = "Errors when the amount is missing",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:RotateAroundAxis( Vector( 0, 0, 1 ) )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'RotateAroundAxis' (number expected, got no value)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:RotateAroundAxis( Vector( 0, 0, 1 ), 90 )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
