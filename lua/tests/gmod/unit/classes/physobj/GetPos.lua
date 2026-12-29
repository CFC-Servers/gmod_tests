--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetPos",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetPos ).to.beA( "function" )
            end
        },

        {
            name = "Returns the entity's position for a newly spawned prop",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local pos = physObj:GetPos()
                local entPos = state.ent:GetPos()
                expect( pos.x ).to.aboutEqual( entPos.x, 0.01 )
                expect( pos.y ).to.aboutEqual( entPos.y, 0.01 )
                expect( pos.z ).to.aboutEqual( entPos.z, 0.01 )
            end
        },

        {
            name = "Returns the origin of the object and not its center of mass",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetPos( Vector( 10, 20, 30 ) )

                local pos = physObj:GetPos()
                expect( pos.z ).to.aboutEqual( 30, 0.01 )

                local center = physObj:LocalToWorld( physObj:GetMassCenter() )
                expect( center.z ).to.beGreaterThan( 40 )
            end
        },

        {
            name = "Returns a copy",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetPos( Vector( 10, 20, 30 ) )

                local copy = physObj:GetPos()
                copy.x = 99

                local pos = physObj:GetPos()
                expect( pos.x ).to.aboutEqual( 10, 0.01 )
            end
        },

        {
            name = "Returns a zero vector for the world",
            func = function()
                local physObj = game.GetWorld():GetPhysicsObject()

                local pos = physObj:GetPos()
                expect( pos ).to.equal( Vector( 0, 0, 0 ) )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:GetPos()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
