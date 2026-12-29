--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetInvMass",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetInvMass ).to.beA( "function" )
            end
        },

        {
            name = "Returns 1 divided by the mass",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetMass( 20 )

                local invMass = physObj:GetInvMass()
                expect( invMass ).to.aboutEqual( 0.05 )
            end
        },

        {
            name = "Returns 0 while the object is frozen",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( false )

                local invMass = physObj:GetInvMass()
                expect( invMass ).to.equal( 0 )
            end
        },

        {
            name = "Uses a mass that was set while frozen once unfrozen",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:EnableMotion( false )
                physObj:SetMass( 40 )
                physObj:EnableMotion( true )

                local invMass = physObj:GetInvMass()
                expect( invMass ).to.aboutEqual( 0.025 )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:GetInvMass()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
