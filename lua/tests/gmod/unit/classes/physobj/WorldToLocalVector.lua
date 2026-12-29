--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:WorldToLocalVector",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.WorldToLocalVector ).to.beA( "function" )
            end
        },

        {
            name = "Rotates a world direction without moving it",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetPos( Vector( 10, 20, 30 ) )
                physObj:SetAngles( Angle( 0, 90, 0 ) )

                local localDirection = physObj:WorldToLocalVector( Vector( 1, 2, 3 ) )
                expect( localDirection.x ).to.aboutEqual( 2, 0.01 )
                expect( localDirection.y ).to.aboutEqual( -1, 0.01 )
                expect( localDirection.z ).to.aboutEqual( 3, 0.01 )
            end
        },

        {
            name = "Returns a zero vector for a zero vector",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetPos( Vector( 10, 20, 30 ) )
                physObj:SetAngles( Angle( 0, 90, 0 ) )

                local localDirection = physObj:WorldToLocalVector( Vector( 0, 0, 0 ) )
                expect( localDirection.x ).to.aboutEqual( 0, 0.01 )
                expect( localDirection.y ).to.aboutEqual( 0, 0.01 )
                expect( localDirection.z ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Is undone by LocalToWorldVector",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetPos( Vector( 10, 20, 30 ) )
                physObj:SetAngles( Angle( 15, 25, 35 ) )

                local localDirection = physObj:WorldToLocalVector( Vector( 1, 2, 3 ) )
                local original = physObj:LocalToWorldVector( localDirection )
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
                physObj:WorldToLocalVector( input )

                expect( input ).to.equal( Vector( 1, 2, 3 ) )
            end
        },

        {
            name = "Errors when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:WorldToLocalVector( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'WorldToLocalVector' (Vector expected, got nil)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:WorldToLocalVector()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'WorldToLocalVector' (Vector expected, got no value)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:WorldToLocalVector( Vector( 1, 2, 3 ) )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
