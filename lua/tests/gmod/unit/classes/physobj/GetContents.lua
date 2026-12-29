--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetContents",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetContents ).to.beA( "function" )
            end
        },

        {
            name = "Returns CONTENTS_SOLID for a prop",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local contents = physObj:GetContents()
                expect( contents ).to.equal( CONTENTS_SOLID )
            end
        },

        {
            name = "Returns every flag that was set",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                local combined = bit.bor( CONTENTS_SOLID, CONTENTS_WATER, CONTENTS_HITBOX )
                physObj:SetContents( combined )

                local contents = physObj:GetContents()
                expect( contents ).to.equal( combined )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()
                state.ent:PhysicsDestroy()

                local subject = function()
                    physObj:GetContents()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
}, { shouldSpawn = true } )
