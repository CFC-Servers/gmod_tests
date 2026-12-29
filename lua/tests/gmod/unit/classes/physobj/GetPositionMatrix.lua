--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetPositionMatrix",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetPositionMatrix ).to.beA( "function" )
            end
        },

        {
            name = "Returns a VMatrix",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local matrix = physObj:GetPositionMatrix()
                expect( matrix ).to.beA( "VMatrix" )
            end
        },

        {
            name = "Contains the position and angles of the object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetPos( Vector( 10, 20, 30 ) )
                physObj:SetAngles( Angle( 0, 90, 0 ) )

                local matrix = physObj:GetPositionMatrix()

                local pos = matrix:GetTranslation()
                expect( pos.x ).to.aboutEqual( 10, 0.01 )
                expect( pos.y ).to.aboutEqual( 20, 0.01 )
                expect( pos.z ).to.aboutEqual( 30, 0.01 )

                local angles = matrix:GetAngles()
                expect( angles.p ).to.aboutEqual( 0, 0.01 )
                expect( angles.y ).to.aboutEqual( 90, 0.01 )
                expect( angles.r ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Has the bottom row of an identity matrix",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetPos( Vector( 10, 20, 30 ) )
                physObj:SetAngles( Angle( 0, 90, 0 ) )

                local matrix = physObj:GetPositionMatrix()

                local bottomRow = matrix:ToTable()[4]
                expect( bottomRow ).to.deepEqual( { 0, 0, 0, 1 } )
            end
        },

        {
            name = "Returns a copy",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetPos( Vector( 10, 20, 30 ) )
                physObj:SetAngles( Angle( 0, 90, 0 ) )

                local copy = physObj:GetPositionMatrix()
                copy:SetTranslation( Vector( 99, 99, 99 ) )

                local pos = physObj:GetPos()
                expect( pos.x ).to.aboutEqual( 10, 0.01 )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:GetPositionMatrix()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
