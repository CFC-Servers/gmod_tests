--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:SetLocalAngles",

    beforeEach = function( state )
        state.parent = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.child = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.SetLocalAngles ).to.beA( "function" )
            end
        },

        {
            name = "Rotates a child relative to its parent",
            func = function( state )
                state.parent:SetAngles( Angle( 0, 90, 0 ) )
                state.child:SetParent( state.parent )
                state.child:SetLocalAngles( Angle( 0, 45, 0 ) )

                expect( state.child:GetAngles().y ).to.aboutEqual( 135, 0.01 )
            end
        },

        {
            name = "Sets the world angles without a parent",
            func = function( state )
                state.child:SetLocalAngles( Angle( 10, 20, 30 ) )
                expect( state.child:GetAngles() ).to.equal( Angle( 10, 20, 30 ) )
            end
        },

        {
            name = "Does not normalize the angles",
            func = function( state )
                state.child:SetLocalAngles( Angle( 0, 400, 0 ) )
                expect( state.child:GetLocalAngles() ).to.equal( Angle( 0, 400, 0 ) )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.child:SetLocalAngles()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetLocalAngles' (Angle expected, got no value)" )
            end
        }
    }
} )
