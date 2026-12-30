--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:SetAttachment",

    beforeEach = function( state )
        state.parent = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.parent:SetPos( Vector( 100, 0, 1000 ) )
        state.eyes = state.parent:LookupAttachment( "eyes" )

        state.child = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
    end,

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
                local sprite = state.addEntity( "env_sprite" )
                sprite:SetPos( Vector( 5, 5, 1000 ) )
                sprite:SetAttachment( state.parent, state.eyes )

                expect( sprite:GetParent() ).to.equal( state.parent )
                expect( sprite:GetParentAttachment() ).to.equal( 0 )
                expect( sprite:GetInternalVariable( "m_nAttachment" ) ).to.equal( state.eyes )
            end
        },

        {
            name = "Moves the sprite to the origin of the entity, not to the attachment",
            func = function( state )
                local sprite = state.addEntity( "env_sprite" )
                sprite:SetPos( Vector( 5, 5, 1000 ) )
                sprite:SetAttachment( state.parent, state.eyes )

                expect( sprite:GetPos() ).to.equal( Vector( 100, 0, 1000 ) )
            end
        },

        {
            name = "Unparents the sprite when given NULL",
            func = function( state )
                local sprite = state.addEntity( "env_sprite" )
                sprite:SetPos( Vector( 5, 5, 1000 ) )
                sprite:SetAttachment( state.parent, state.eyes )

                sprite:SetAttachment( NULL, 1 )
                expect( sprite:GetParent() ).to.equal( NULL )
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
