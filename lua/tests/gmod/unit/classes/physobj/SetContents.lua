--- @type GLuaTest_TestGroup
return WithPhysicsPlatform( {
    groupName = "PhysObj:SetContents",

    cases = {
        {
            name = "Exists on the PhysObj metatable",
            func = function()
                local meta = FindMetaTable( "PhysObj" )
                expect( meta.SetContents ).to.beA( "function" )
            end
        },

        {
            name = "Sets the contents",
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                physObj:SetContents( CONTENTS_WATER )

                local contents = physObj:GetContents()
                expect( contents ).to.equal( CONTENTS_WATER )
            end
        },

        {
            name = "Accepts 0",
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                physObj:SetContents( 0 )

                local contents = physObj:GetContents()
                expect( contents ).to.equal( 0 )
            end
        },

        {
            name = "Rounds fractions down",
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                physObj:SetContents( 1.9 )

                local contents = physObj:GetContents()
                expect( contents ).to.equal( 1 )
            end
        },

        {
            name = "Rests on other objects with solid contents",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                physObj:SetContents( CONTENTS_SOLID )

                WaitForTicks( 40 )

                local height = physObj:GetPos().z
                expect( height ).to.aboutEqual( 1015, 2 )

                done()
            end
        },

        {
            name = "Falls through other objects with empty contents",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                physObj:SetContents( CONTENTS_EMPTY )

                WaitForTicks( 40 )

                local height = physObj:GetPos().z
                expect( height ).to.beLessThan( 1000 )

                done()
            end
        },

        {
            name = "Falls through other objects with water contents",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                physObj:SetContents( CONTENTS_WATER )

                WaitForTicks( 40 )

                local height = physObj:GetPos().z
                expect( height ).to.beLessThan( 1000 )

                done()
            end
        },

        {
            name = "Lets other objects fall through when set on the object below",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                local platformPhys = state.platform:GetPhysicsObject()
                platformPhys:SetContents( CONTENTS_EMPTY )

                WaitForTicks( 40 )

                local height = physObj:GetPos().z
                expect( height ).to.beLessThan( 1000 )

                done()
            end
        },

        {
            name = "Errors when given nil",
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                local subject = function()
                    physObj:SetContents( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetContents' (number expected, got nil)" )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                local subject = function()
                    physObj:SetContents()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetContents' (number expected, got no value)" )
            end
        },

        {
            name = "Errors when given a non-numeric string",
            func = function( state )
                local physObj = state.box:GetPhysicsObject()

                local subject = function()
                    physObj:SetContents( "abc" )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetContents' (number expected, got string)" )
            end
        },

        {
            name = "Errors after the physics object is destroyed",
            func = function( state )
                local physObj = state.box:GetPhysicsObject()
                state.box:PhysicsDestroy()

                local subject = function()
                    physObj:SetContents( CONTENTS_SOLID )
                end

                expect( subject ).to.errWith( "Tried to use a NULL physics object!" )
            end
        }
    }
} )
