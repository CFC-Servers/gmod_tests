--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetMassCenter",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetMassCenter ).to.beA( "function" )
            end
        },

        {
            name = "Returns the middle of a box",
            func = function( state )
                state.ent:PhysicsInitBox( Vector( -1, -2, -3 ), Vector( 4, 5, 6 ), "wood" )

                local physObj = state.ent:GetPhysicsObject()
                local massCenter = physObj:GetMassCenter()
                expect( massCenter.x ).to.aboutEqual( 1.5, 0.01 )
                expect( massCenter.y ).to.aboutEqual( 1.5, 0.01 )
                expect( massCenter.z ).to.aboutEqual( 1.5, 0.01 )
            end
        },

        {
            name = "Returns the mass center given to PhysicsInitBox",
            func = function( state )
                state.ent:PhysicsInitBox( Vector( -5, -5, -5 ), Vector( 5, 5, 5 ), "wood", Vector( 1, 2, 3 ) )

                local physObj = state.ent:GetPhysicsObject()
                local massCenter = physObj:GetMassCenter()
                expect( massCenter.x ).to.aboutEqual( 1, 0.01 )
                expect( massCenter.y ).to.aboutEqual( 2, 0.01 )
                expect( massCenter.z ).to.aboutEqual( 3, 0.01 )
            end
        },

        {
            name = "Returns a local position",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local before = physObj:GetMassCenter()

                physObj:SetPos( Vector( 100, 200, 300 ) )
                physObj:SetAngles( Angle( 0, 0, 90 ) )

                local after = physObj:GetMassCenter()
                expect( after.x ).to.aboutEqual( before.x, 0.01 )
                expect( after.y ).to.aboutEqual( before.y, 0.01 )
                expect( after.z ).to.aboutEqual( before.z, 0.01 )
            end
        },

        {
            name = "Returns a zero vector for a sphere",
            func = function( state )
                state.ent:PhysicsInitSphere( 10, "metal" )

                local physObj = state.ent:GetPhysicsObject()
                local massCenter = physObj:GetMassCenter()
                expect( massCenter ).to.equal( Vector( 0, 0, 0 ) )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:GetMassCenter()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
