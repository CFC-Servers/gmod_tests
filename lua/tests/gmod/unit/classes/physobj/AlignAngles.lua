--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:AlignAngles",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.AlignAngles ).to.beA( "function" )
            end
        },

        {
            name = "Returns the object's angles turned by the difference between the given angles",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetAngles( Angle( 0, 30, 0 ) )

                local aligned = physObj:AlignAngles( Angle( 0, 10, 0 ), Angle( 0, 50, 0 ) )
                expect( aligned.p ).to.aboutEqual( 0, 0.01 )
                expect( aligned.y ).to.aboutEqual( 70, 0.01 )
            end
        },

        {
            name = "Returns the second angle when the first one is the object's own angle",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetAngles( Angle( 0, 30, 0 ) )

                local aligned = physObj:AlignAngles( physObj:GetAngles(), Angle( 15, 25, 35 ) )
                expect( aligned.p ).to.aboutEqual( 15, 0.01 )
                expect( aligned.y ).to.aboutEqual( 25, 0.01 )
                expect( aligned.r ).to.aboutEqual( 35, 0.01 )
            end
        },

        {
            name = "Doesn't rotate the object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetAngles( Angle( 0, 30, 0 ) )
                physObj:AlignAngles( Angle( 0, 10, 0 ), Angle( 0, 50, 0 ) )

                local angles = physObj:GetAngles()
                expect( angles.y ).to.aboutEqual( 30, 0.01 )
            end
        },

        {
            name = "Doesn't change the given angles",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local from = Angle( 0, 10, 0 )
                local to = Angle( 0, 50, 0 )
                physObj:AlignAngles( from, to )

                expect( from ).to.equal( Angle( 0, 10, 0 ) )
                expect( to ).to.equal( Angle( 0, 50, 0 ) )
            end
        },

        {
            name = "Errors when the first angle is nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:AlignAngles( nil, Angle( 0, 0, 0 ) )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'AlignAngles' (Angle expected, got nil)" )
            end
        },

        {
            name = "Errors when the second angle is nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:AlignAngles( Angle( 0, 0, 0 ), nil )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'AlignAngles' (Angle expected, got nil)" )
            end
        },

        {
            name = "Errors when the second angle is missing",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:AlignAngles( Angle( 0, 0, 0 ) )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'AlignAngles' (Angle expected, got no value)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:AlignAngles( Angle( 0, 0, 0 ), Angle( 0, 0, 0 ) )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
