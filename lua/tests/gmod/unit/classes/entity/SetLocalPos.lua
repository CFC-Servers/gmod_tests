--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:SetLocalPos",

    beforeEach = function( state )
        state.parent = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )
        state.parent:SetPos( Vector( 100, 0, 1000 ) )

        state.child = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
        state.child:SetPos( Vector( 150, 0, 1000 ) )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.SetLocalPos ).to.beA( "function" )
            end
        },

        {
            name = "Moves a child relative to the position and angles of its parent",
            func = function( state )
                state.parent:SetAngles( Angle( 0, 90, 0 ) )
                state.child:SetParent( state.parent )
                state.child:SetLocalPos( Vector( 10, 0, 0 ) )

                local pos = state.child:GetPos()
                expect( pos:Distance( Vector( 100, 10, 1000 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Sets the world position without a parent",
            func = function( state )
                state.child:SetLocalPos( Vector( 5, 6, 1007 ) )
                expect( state.child:GetPos() ).to.equal( Vector( 5, 6, 1007 ) )
            end
        },

        {
            name = "Ignores positions that are too far away",
            func = function( state )
                state.child:SetLocalPos( Vector( 1000000, 0, 0 ) )
                expect( state.child:GetPos() ).to.equal( Vector( 150, 0, 1000 ) )
            end
        },

        {
            name = "Errors when given no argument",
            func = function( state )
                local subject = function()
                    state.child:SetLocalPos()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetLocalPos' (Vector expected, got no value)" )
            end
        }
    }
} )
