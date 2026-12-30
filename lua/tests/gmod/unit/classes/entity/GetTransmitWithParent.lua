--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:GetTransmitWithParent",

    beforeEach = function( state )
        state.parent = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.child = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetTransmitWithParent ).to.beA( "function" )
            end
        },

        {
            name = "Returns false by default",
            func = function( state )
                expect( state.child:GetTransmitWithParent() ).to.beFalse()
            end
        },

        {
            name = "Is not changed by setting a parent",
            func = function( state )
                state.child:SetParent( state.parent )
                expect( state.child:GetTransmitWithParent() ).to.beFalse()
            end
        }
    }
} )
