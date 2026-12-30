--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:SetParentPhysNum",

    beforeEach = function( state )
        state.parent = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.child = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.SetParentPhysNum ).to.beA( "function" )
            end
        },

        {
            name = "Does nothing on the server",
            func = function( state )
                state.child:SetParent( state.parent )
                state.child:SetParentPhysNum( 3 )

                local physNum = state.child:GetParentPhysNum()
                expect( physNum ).to.beNil()
                expect( state.child:GetParentAttachment() ).to.equal( 0 )
            end
        }
    }
} )
