--- @type GLuaTest_TestGroup
return WithParentTools( {
    groupName = "Entity:SetAttachment",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.SetAttachment ).to.beA( "function" )
            end
        },

        {
            name = "Parents a sprite, but doesn't set its parent attachment",
            func = function( state )
                state.sprite = ents.Create( "env_sprite" )
                state.sprite:SetPos( Vector( 5, 5, 1000 ) )
                state.sprite:Spawn()
                state.sprite:SetAttachment( state.parent, state.eyes )

                expect( state.sprite:GetParent() ).to.equal( state.parent )
                expect( state.sprite:GetParentAttachment() ).to.equal( 0 )
                expect( state.sprite:GetInternalVariable( "m_nAttachment" ) ).to.equal( state.eyes )
            end,

            cleanup = function( state )
                SafeRemoveEntity( state.sprite )
            end
        },

        {
            name = "Moves the sprite to the origin of the entity, not to the attachment",
            func = function( state )
                state.sprite = ents.Create( "env_sprite" )
                state.sprite:SetPos( Vector( 5, 5, 1000 ) )
                state.sprite:Spawn()
                state.sprite:SetAttachment( state.parent, state.eyes )

                expect( state.sprite:GetPos() ).to.equal( Vector( 100, 0, 1000 ) )
            end,

            cleanup = function( state )
                SafeRemoveEntity( state.sprite )
            end
        },

        {
            name = "Unparents the sprite when given NULL",
            func = function( state )
                state.sprite = ents.Create( "env_sprite" )
                state.sprite:SetPos( Vector( 5, 5, 1000 ) )
                state.sprite:Spawn()
                state.sprite:SetAttachment( state.parent, state.eyes )

                state.sprite:SetAttachment( NULL, 1 )
                expect( state.sprite:GetParent() ).to.equal( NULL )
            end,

            cleanup = function( state )
                SafeRemoveEntity( state.sprite )
            end
        },

        {
            name = "Does nothing to entities that aren't sprites",
            func = function( state )
                state.child:SetAttachment( state.parent, state.eyes )
                expect( state.child:GetParent() ).to.equal( NULL )
            end
        }
    }
} )
