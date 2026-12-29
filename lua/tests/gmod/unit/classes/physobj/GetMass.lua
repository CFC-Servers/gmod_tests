--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetMass",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetMass ).to.beA( "function" )
            end
        },

        {
            name = "Returns the model's default mass for a newly spawned prop",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local mass = physObj:GetMass()
                expect( mass ).to.equal( 30 )
            end
        },

        {
            name = "Returns the mass that was set",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetMass( 10 )

                local mass = physObj:GetMass()
                expect( mass ).to.equal( 10 )
            end
        },

        {
            name = "Returns the real mass of a frozen object",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetMass( 20 )
                physObj:EnableMotion( false )

                local mass = physObj:GetMass()
                expect( mass ).to.equal( 20 )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:GetMass()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
