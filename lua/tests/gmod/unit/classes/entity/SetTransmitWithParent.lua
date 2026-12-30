--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:SetTransmitWithParent",

    beforeEach = function( state )
        state.child = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.SetTransmitWithParent ).to.beA( "function" )
            end
        },

        {
            name = "Sets and clears the flag",
            func = function( state )
                state.child:SetTransmitWithParent( true )
                expect( state.child:GetTransmitWithParent() ).to.beTrue()

                state.child:SetTransmitWithParent( false )
                expect( state.child:GetTransmitWithParent() ).to.beFalse()
            end
        },

        {
            name = "Clears the flag when given no argument",
            func = function( state )
                state.child:SetTransmitWithParent( true )
                state.child:SetTransmitWithParent()
                expect( state.child:GetTransmitWithParent() ).to.beFalse()
            end
        }
    }
} )
