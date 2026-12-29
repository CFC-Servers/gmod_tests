--- @type GLuaTest_TestGroup
return WithTestEntity( {
    groupName = "PhysObj:GetBuoyancyRatio",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.GetBuoyancyRatio ).to.beA( "function" )
            end
        },

        {
            name = "Always returns 0 (x86-64)",
            when = IS_X86_64_BRANCH,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetBuoyancyRatio( 0.5 )

                local buoyancy = physObj:GetBuoyancyRatio()
                expect( buoyancy ).to.equal( 0 )
            end
        },

        {
            name = "Returns the ratio that was set (base)",
            when = not IS_X86_64_BRANCH,
            func = function( state )
                local physObj = state.ent:GetPhysicsObject()

                physObj:SetBuoyancyRatio( 0.5 )

                local buoyancy = physObj:GetBuoyancyRatio()
                expect( buoyancy ).to.aboutEqual( 0.5 )
            end
        }
    }
}, { shouldSpawn = true } )
