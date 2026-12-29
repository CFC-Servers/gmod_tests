--- @type GLuaTest_TestGroup
return WithPhysicsPlatform( {
    groupName = "PhysObj:RecheckCollisionFilter",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.RecheckCollisionFilter ).to.beA( "function" )
            end
        },

        {
            name = "Returns nothing",
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                local returnCount = select( "#", physObj:RecheckCollisionFilter() )
                expect( returnCount ).to.equal( 0 )
            end
        },

        {
            name = "Applies new contents to an object that is already falling towards another",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.box:GetPhysicsObject()
                physObj:SetPos( Vector( 0, 0, 1030 ) )

                WaitForTicks( 3 )

                -- Changing the contents this close to another object without a recheck crashes the server
                physObj:SetContents( CONTENTS_EMPTY )
                physObj:RecheckCollisionFilter()

                WaitForTicks( 40 )

                local height = physObj:GetPos().z
                expect( height ).to.beLessThan( 1000 )

                done()
            end
        },

        {
            name = "Keeps objects colliding when nothing changed",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                physObj:SetPos( Vector( 0, 0, 1030 ) )

                WaitForTicks( 3 )

                physObj:RecheckCollisionFilter()

                WaitForTicks( 40 )

                local height = physObj:GetPos().z
                expect( height ).to.aboutEqual( 1015, 2 )

                done()
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.box:GetPhysicsObject()
                state.box:PhysicsDestroy()

                local subject = function()
                    physObj:RecheckCollisionFilter()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
} )
