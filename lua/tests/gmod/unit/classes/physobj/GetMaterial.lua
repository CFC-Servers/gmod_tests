--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetMaterial",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetMaterial ).to.beA( "function" )
            end
        },

        {
            name = "Returns the surface property of the model",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local material = physObj:GetMaterial()
                expect( material ).to.equal( "metal_barrel" )
            end
        },

        {
            name = "Returns the material given to PhysicsInitSphere",
            func = function( state )
                state.ent:PhysicsInitSphere( 10, "metal" )

                local physObj = state.ent:GetPhysicsObject()
                local material = physObj:GetMaterial()
                expect( material ).to.equal( "metal" )
            end
        },

        {
            name = "Returns \"default\" when no material was given",
            func = function( state )
                state.ent:PhysicsInitSphere( 10 )

                local physObj = state.ent:GetPhysicsObject()
                local material = physObj:GetMaterial()
                expect( material ).to.equal( "default" )
            end
        },

        {
            name = "Returns an internal name for a physics shadow",
            func = function( state )
                state.ent:PhysicsInitShadow( false, false )

                local physObj = state.ent:GetPhysicsObject()
                local material = physObj:GetMaterial()
                expect( material ).to.equal( "$MATERIAL_INDEX_SHADOW" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:GetMaterial()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
