--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:SetInertia",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.SetInertia ).to.beA( "function" )
            end
        },

        {
            name = "Sets the inertia",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetInertia( Vector( 1, 2, 4 ) )

                local inertia = physObj:GetInertia()
                expect( inertia.x ).to.aboutEqual( 1, 0.001 )
                expect( inertia.y ).to.aboutEqual( 2, 0.001 )
                expect( inertia.z ).to.aboutEqual( 4, 0.001 )
            end
        },

        {
            name = "Drops the sign of negative components",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetInertia( Vector( -1, -2, -4 ) )

                local inertia = physObj:GetInertia()
                expect( inertia.x ).to.aboutEqual( 1, 0.001 )
                expect( inertia.y ).to.aboutEqual( 2, 0.001 )
                expect( inertia.z ).to.aboutEqual( 4, 0.001 )
            end
        },

        {
            name = "Replaces components of zero with 1",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetInertia( Vector( 0, 2, 4 ) )

                local inertia = physObj:GetInertia()
                expect( inertia.x ).to.aboutEqual( 1, 0.001 )
                expect( inertia.y ).to.aboutEqual( 2, 0.001 )
                expect( inertia.z ).to.aboutEqual( 4, 0.001 )
            end
        },

        {
            name = "Does not change the mass",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetMass( 10 )
                physObj:SetInertia( Vector( 1, 2, 4 ) )

                local mass = physObj:GetMass()
                expect( mass ).to.equal( 10 )
            end
        },

        {
            name = "Applies to a frozen object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( false )
                physObj:SetInertia( Vector( 1, 2, 4 ) )

                local inertia = physObj:GetInertia()
                expect( inertia.x ).to.aboutEqual( 1, 0.001 )
                expect( inertia.y ).to.aboutEqual( 2, 0.001 )
                expect( inertia.z ).to.aboutEqual( 4, 0.001 )
            end
        },

        {
            name = "Errors when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetInertia( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetInertia' (Vector expected, got nil)" )
            end
        },

        {
            name = "Errors when given a number",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:SetInertia( 5 )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetInertia' (Vector expected, got number)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:SetInertia( Vector( 1, 1, 1 ) )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
