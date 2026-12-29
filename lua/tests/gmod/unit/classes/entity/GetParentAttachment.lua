--- @type GLuaTest_TestGroup
return WithParentTools( {
    groupName = "Entity:GetParentAttachment",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetParentAttachment ).to.beA( "function" )
            end
        },

        {
            name = "Returns 0 for an entity that was never parented",
            func = function( state )
                expect( state.child:GetParentAttachment() ).to.equal( 0 )
            end
        },

        {
            name = "Returns the attachment given to SetParent",
            func = function( state )
                state.child:SetParent( state.parent, 3 )
                expect( state.child:GetParentAttachment() ).to.equal( 3 )
            end
        },

        {
            name = "Returns the bone given to FollowBone",
            func = function( state )
                state.child:FollowBone( state.parent, state.headBone )
                expect( state.child:GetParentAttachment() ).to.equal( state.headBone )
            end
        },

        {
            name = "Keeps returning the old attachment after the parent is cleared",
            func = function( state )
                state.child:SetParent( state.parent, 3 )
                state.child:SetParent( nil )

                expect( state.child:GetParent() ).to.equal( NULL )
                expect( state.child:GetParentAttachment() ).to.equal( 3 )
            end
        },

        {
            name = "Uses the old attachment again when SetParent isn't given one",
            func = function( state )
                state.child:SetParent( state.parent, 3 )
                state.child:SetParent( nil )
                state.child:SetParent( state.parent )

                expect( state.child:GetParentAttachment() ).to.equal( 3 )
            end
        }
    }
} )
