--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:LocalToWorldVector",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.LocalToWorldVector ).to.beA( "function" )
            end
        },

        {
            name = "Rotates a local direction without moving it",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetPos( Vector( 10, 20, 30 ) )
                physObj:SetAngles( Angle( 0, 90, 0 ) )

                local worldDirection = physObj:LocalToWorldVector( Vector( 1, 2, 3 ) )
                expect( worldDirection.x ).to.aboutEqual( -2, 0.01 )
                expect( worldDirection.y ).to.aboutEqual( 1, 0.01 )
                expect( worldDirection.z ).to.aboutEqual( 3, 0.01 )
            end
        },

        {
            name = "Returns a zero vector for a zero vector",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetPos( Vector( 10, 20, 30 ) )
                physObj:SetAngles( Angle( 0, 90, 0 ) )

                local worldDirection = physObj:LocalToWorldVector( Vector( 0, 0, 0 ) )
                expect( worldDirection.x ).to.aboutEqual( 0, 0.01 )
                expect( worldDirection.y ).to.aboutEqual( 0, 0.01 )
                expect( worldDirection.z ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Is undone by WorldToLocalVector",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetPos( Vector( 10, 20, 30 ) )
                physObj:SetAngles( Angle( 15, 25, 35 ) )

                local worldDirection = physObj:LocalToWorldVector( Vector( 1, 2, 3 ) )
                local original = physObj:WorldToLocalVector( worldDirection )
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
                physObj:LocalToWorldVector( input )

                expect( input ).to.equal( Vector( 1, 2, 3 ) )
            end
        },

        {
            name = "Errors when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:LocalToWorldVector( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'LocalToWorldVector' (Vector expected, got nil)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:LocalToWorldVector()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'LocalToWorldVector' (Vector expected, got no value)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:LocalToWorldVector( Vector( 1, 2, 3 ) )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
