--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:UpdateShadow",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.UpdateShadow ).to.beA( "function" )
            end
        },

        {
            name = "Moves a physics shadow to the target over the given time",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                state.ent:MakePhysicsObjectAShadow( false, false )

                physObj:UpdateShadow( Vector( 100, 0, 0 ), Angle( 0, 90, 0 ), 0.5 )

                WaitForTicks( 10 )

                local halfway = physObj:GetPos().x
                expect( halfway ).to.beBetween( 5, 95 )

                WaitForTicks( 40 )

                local pos = physObj:GetPos()
                expect( pos.x ).to.aboutEqual( 100, 1 )
                expect( pos.y ).to.aboutEqual( 0, 1 )
                expect( pos.z ).to.aboutEqual( 0, 1 )

                local angles = physObj:GetAngles()
                expect( angles.y ).to.aboutEqual( 90, 1 )

                done()
            end
        },

        {
            name = "Moves a physics shadow right away when the time is 0",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                state.ent:MakePhysicsObjectAShadow( false, false )

                physObj:UpdateShadow( Vector( 100, 0, 0 ), Angle( 0, 90, 0 ), 0 )

                WaitForTicks( 4 )

                local pos = physObj:GetPos()
                expect( pos.x ).to.aboutEqual( 100, 1 )
                expect( pos.y ).to.aboutEqual( 0, 1 )
                expect( pos.z ).to.aboutEqual( 0, 1 )

                done()
            end
        },

        {
            name = "Doesn't move a physics shadow until the next tick",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                state.ent:MakePhysicsObjectAShadow( false, false )

                physObj:UpdateShadow( Vector( 100, 0, 0 ), Angle( 0, 90, 0 ), 0 )

                local pos = physObj:GetPos()
                expect( pos.x ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Does nothing to an object that isn't a shadow",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableCollisions( false )
                physObj:UpdateShadow( Vector( 100, 0, 0 ), Angle( 0, 90, 0 ), 0 )

                WaitForTicks( 10 )

                local pos = physObj:GetPos()
                expect( pos.x ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Errors when the position is nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:UpdateShadow( nil, Angle( 0, 0, 0 ), 0 )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'UpdateShadow' (Vector expected, got nil)" )
            end
        },

        {
            name = "Errors when the angles are nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:UpdateShadow( Vector( 0, 0, 0 ), nil, 0 )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'UpdateShadow' (Angle expected, got nil)" )
            end
        },

        {
            name = "Errors when the time is missing",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:UpdateShadow( Vector( 0, 0, 0 ), Angle( 0, 0, 0 ) )
                end

                expect( subject ).to.errWith( "bad argument #3 to 'UpdateShadow' (number expected, got no value)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:UpdateShadow( Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), 0 )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
