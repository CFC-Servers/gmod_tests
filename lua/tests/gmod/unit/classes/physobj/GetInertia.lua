--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetInertia",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetInertia ).to.beA( "function" )
            end
        },

        {
            name = "Returns the model's default inertia for a newly spawned prop",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local inertia = physObj:GetInertia()
                expect( inertia.x ).to.aboutEqual( 3.4098, 0.001 )
                expect( inertia.y ).to.aboutEqual( 3.4098, 0.001 )
                expect( inertia.z ).to.aboutEqual( 1.3072, 0.001 )
            end
        },

        {
            name = "Returns a Vector",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local inertia = physObj:GetInertia()
                expect( inertia ).to.beA( "Vector" )
            end
        },

        {
            name = "Returns the real inertia of a frozen object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetInertia( Vector( 1, 2, 4 ) )
                physObj:EnableMotion( false )

                local inertia = physObj:GetInertia()
                expect( inertia.x ).to.aboutEqual( 1, 0.001 )
                expect( inertia.y ).to.aboutEqual( 2, 0.001 )
                expect( inertia.z ).to.aboutEqual( 4, 0.001 )
            end
        },

        {
            name = "Returns a copy that does not affect the object when modified",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetInertia( Vector( 1, 2, 4 ) )

                local modified = physObj:GetInertia()
                modified.x = 99

                local inertia = physObj:GetInertia()
                expect( inertia.x ).to.aboutEqual( 1, 0.001 )
                expect( inertia.y ).to.aboutEqual( 2, 0.001 )
                expect( inertia.z ).to.aboutEqual( 4, 0.001 )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:GetInertia()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
