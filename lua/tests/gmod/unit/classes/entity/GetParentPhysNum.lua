--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:GetParentPhysNum",

    beforeEach = function( state )
        state.parent = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.child = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetParentPhysNum ).to.beA( "function" )
            end
        },

        {
            name = "Returns nil for an entity without a parent",
            func = function( state )
                local physNum = state.child:GetParentPhysNum()
                expect( physNum ).to.beNil()
            end
        },

        {
            name = "Returns nil on the server for an entity with a parent",
            func = function( state )
                state.child:SetParent( state.parent )

                local physNum = state.child:GetParentPhysNum()
                expect( physNum ).to.beNil()
            end
        }
    }
} )
