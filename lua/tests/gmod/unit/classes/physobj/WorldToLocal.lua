--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:WorldToLocal",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.WorldToLocal ).to.beA( "function" )
            end
        },

        {
            name = "Turns a world position into a local position",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetPos( Vector( 10, 20, 30 ) )
                physObj:SetAngles( Angle( 0, 90, 0 ) )

                local localPos = physObj:WorldToLocal( Vector( 1, 2, 3 ) )
                expect( localPos.x ).to.aboutEqual( -18, 0.01 )
                expect( localPos.y ).to.aboutEqual( 9, 0.01 )
                expect( localPos.z ).to.aboutEqual( -27, 0.01 )
            end
        },

        {
            name = "Returns a zero vector for the object's position",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetPos( Vector( 10, 20, 30 ) )
                physObj:SetAngles( Angle( 0, 90, 0 ) )

                local localPos = physObj:WorldToLocal( Vector( 10, 20, 30 ) )
                expect( localPos.x ).to.aboutEqual( 0, 0.01 )
                expect( localPos.y ).to.aboutEqual( 0, 0.01 )
                expect( localPos.z ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Is undone by LocalToWorld",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetPos( Vector( 10, 20, 30 ) )
                physObj:SetAngles( Angle( 15, 25, 35 ) )

                local localPos = physObj:WorldToLocal( Vector( 1, 2, 3 ) )
                local original = physObj:LocalToWorld( localPos )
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
                physObj:WorldToLocal( input )

                expect( input ).to.equal( Vector( 1, 2, 3 ) )
            end
        },

        {
            name = "Errors when given nil",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:WorldToLocal( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'WorldToLocal' (Vector expected, got nil)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local subject = function()
                    physObj:WorldToLocal()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'WorldToLocal' (Vector expected, got no value)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:WorldToLocal( Vector( 1, 2, 3 ) )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
