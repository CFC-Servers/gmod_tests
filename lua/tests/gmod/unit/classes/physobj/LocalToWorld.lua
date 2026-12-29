--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:LocalToWorld",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.LocalToWorld ).to.beA( "function" )
            end
        },

        {
            name = "Rotates and moves a local position into the world",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetPos( Vector( 10, 20, 30 ) )
                physObj:SetAngles( Angle( 0, 90, 0 ) )

                local worldPos = physObj:LocalToWorld( Vector( 1, 2, 3 ) )
                expect( worldPos.x ).to.aboutEqual( 8, 0.01 )
                expect( worldPos.y ).to.aboutEqual( 21, 0.01 )
                expect( worldPos.z ).to.aboutEqual( 33, 0.01 )
            end
        },

        {
            name = "Returns the object's position for a zero vector",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetPos( Vector( 10, 20, 30 ) )
                physObj:SetAngles( Angle( 0, 90, 0 ) )

                local worldPos = physObj:LocalToWorld( Vector( 0, 0, 0 ) )
                expect( worldPos.x ).to.aboutEqual( 10, 0.01 )
                expect( worldPos.y ).to.aboutEqual( 20, 0.01 )
                expect( worldPos.z ).to.aboutEqual( 30, 0.01 )
            end
        },

        {
            name = "Is undone by WorldToLocal",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetPos( Vector( 10, 20, 30 ) )
                physObj:SetAngles( Angle( 15, 25, 35 ) )

                local worldPos = physObj:LocalToWorld( Vector( 1, 2, 3 ) )
                local original = physObj:WorldToLocal( worldPos )
                expect( original.x ).to.aboutEqual( 1, 0.01 )
                expect( original.y ).to.aboutEqual( 2, 0.01 )
                expect( original.z ).to.aboutEqual( 3, 0.01 )
            end
        },

        {
            name = "Doesn't change the given vector",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetPos( Vector( 10, 20, 30 ) )
                physObj:SetAngles( Angle( 0, 90, 0 ) )

                local input = Vector( 1, 2, 3 )
                physObj:LocalToWorld( input )

                expect( input ).to.equal( Vector( 1, 2, 3 ) )
            end
        },

        {
            name = "Errors when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:LocalToWorld( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'LocalToWorld' (Vector expected, got nil)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:LocalToWorld()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'LocalToWorld' (Vector expected, got no value)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:LocalToWorld( Vector( 1, 2, 3 ) )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
