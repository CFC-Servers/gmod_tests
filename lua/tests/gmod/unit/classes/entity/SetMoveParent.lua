--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:SetMoveParent",

    beforeEach = function( state )
        state.parent = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl", { origin = "100 0 1000" } )

        state.child = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "150 0 1000" } )
        state.child:GetPhysicsObject():EnableMotion( false )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.SetMoveParent ).to.beA( "function" )
            end
        },

        {
            name = "Sets the move parent without setting the parent",
            func = function( state )
                state.child:SetMoveParent( state.parent )

                expect( state.child:GetMoveParent() ).to.equal( state.parent )
                expect( state.child:GetParent() ).to.equal( NULL )
            end
        },

        {
            name = "Treats the current position as relative to the parent",
            func = function( state )
                state.child:SetMoveParent( state.parent )
                expect( state.child:GetLocalPos() ).to.equal( Vector( 150, 0, 1000 ) )

                state.parent:SetPos( Vector( 200, 0, 1000 ) )
                local pos = state.child:GetPos()
                expect( pos:Distance( Vector( 350, 0, 2000 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Does not update GetPos right away",
            async = true,
            coroutine = true,
            func = function( state )
                state.child:SetMoveParent( state.parent )
                expect( state.child:GetPos() ).to.equal( Vector( 150, 0, 1000 ) )

                WaitForTicks( 5 )
                expect( state.child:GetPos() ).to.equal( Vector( 150, 0, 1000 ) )

                done()
            end
        },

        {
            name = "Updates GetPos when the child's local position changes",
            func = function( state )
                state.child:SetMoveParent( state.parent )
                state.child:SetLocalPos( Vector( 151, 0, 1000 ) )

                local pos = state.child:GetPos()
                expect( pos:Distance( Vector( 251, 0, 2000 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Does not update GetPos when the same local position is set again",
            func = function( state )
                state.child:SetMoveParent( state.parent )
                state.child:SetLocalPos( state.child:GetLocalPos() )

                expect( state.child:GetPos() ).to.equal( Vector( 150, 0, 1000 ) )
            end
        },

        {
            name = "Is cleared by SetParent( nil )",
            func = function( state )
                state.child:SetMoveParent( state.parent )
                state.child:SetParent( nil )
                expect( state.child:GetMoveParent() ).to.equal( NULL )
            end
        },

        {
            name = "Errors when given nil",
            func = function( state )
                local subject = function()
                    state.child:SetMoveParent( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetMoveParent' (Entity expected, got nil)" )
            end
        },

        {
            name = "Errors when given NULL",
            func = function( state )
                local subject = function()
                    state.child:SetMoveParent( NULL )
                end

                expect( subject ).to.errWith( "Tried to use a NULL entity!" )
            end
        }
    }
} )
