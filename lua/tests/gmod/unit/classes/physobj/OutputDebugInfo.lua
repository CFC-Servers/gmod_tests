--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:OutputDebugInfo",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.OutputDebugInfo ).to.beA( "function" )
            end
        },

        {
            name = "Prints to the console and returns nothing",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local returnCount = select( "#", physObj:OutputDebugInfo() )
                expect( returnCount ).to.equal( 0 )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:OutputDebugInfo()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
