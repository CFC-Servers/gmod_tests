--- @type GLuaTest_TestGroup
return WithPhysicsPlatform( {
    groupName = "PhysObj:IsPenetrating",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.IsPenetrating ).to.beA( "function" )
            end
        },

        {
            name = "Returns false when the object isn't inside anything",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                WaitForTicks( 3 )

                local penetrating = physObj:IsPenetrating()
                expect( penetrating ).to.beFalse()

                done()
            end
        },

        {
            name = "Returns true for both objects on the tick after they overlap",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                local platformPhys = state.platform:GetPhysicsObject()
                physObj:SetPos( Vector( 0, 0, 1005 ) )

                local penetratingBefore = physObj:IsPenetrating()
                expect( penetratingBefore ).to.beFalse()

                WaitForTicks( 3 )

                local boxPenetrating = physObj:IsPenetrating()
                expect( boxPenetrating ).to.beTrue()

                local platformPenetrating = platformPhys:IsPenetrating()
                expect( platformPenetrating ).to.beTrue()

                done()
            end
        },

        {
            name = "Stays false when both overlapping objects are frozen",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                physObj:EnableMotion( false )
                physObj:SetPos( Vector( 0, 0, 1005 ) )

                WaitForTicks( 10 )

                local penetrating = physObj:IsPenetrating()
                expect( penetrating ).to.beFalse()

                done()
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.box:GetPhysicsObject()
                state.box:PhysicsDestroy()

                local subject = function()
                    physObj:IsPenetrating()
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
} )
