--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:GetLocalPos",

    beforeEach = function( state )
        state.parent = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.parent:SetPos( Vector( 100, 0, 1000 ) )
        state.headBone = state.parent:LookupBone( "ValveBiped.Bip01_Head1" )

        state.child = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
        state.child:SetPos( Vector( 150, 0, 1000 ) )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetLocalPos ).to.beA( "function" )
            end
        },

        {
            name = "Returns the world position without a parent",
            func = function( state )
                expect( state.child:GetLocalPos() ).to.equal( Vector( 150, 0, 1000 ) )
            end
        },

        {
            name = "Returns the position relative to the parent",
            func = function( state )
                state.child:SetParent( state.parent )
                expect( state.child:GetLocalPos():Distance( Vector( 50, 0, 0 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Does not change when the parent moves",
            func = function( state )
                state.child:SetParent( state.parent )
                state.parent:SetPos( Vector( 500, 500, 1000 ) )
                expect( state.child:GetLocalPos():Distance( Vector( 50, 0, 0 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Returns the position relative to a followed bone",
            func = function( state )
                state.child:FollowBone( state.parent, state.headBone )
                state.child:SetLocalPos( Vector( 1, 2, 3 ) )
                expect( state.child:GetLocalPos() ).to.equal( Vector( 1, 2, 3 ) )
            end
        }
    }
} )
