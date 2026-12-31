--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:GetInternalVariable",

    beforeEach = function( state )
        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
        state.oilDrum:GetPhysicsObject():EnableMotion( false )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetInternalVariable ).to.beA( "function" )
            end
        },

        {
            name = "Returns the value of a field by its name or its key, in any case",
            func = function( state )
                state.oilDrum:SetHealth( 50 )

                expect( state.oilDrum:GetInternalVariable( "m_iHealth" ) ).to.equal( 50 )
                expect( state.oilDrum:GetInternalVariable( "health" ) ).to.equal( 50 )
                expect( state.oilDrum:GetInternalVariable( "M_IHEALTH" ) ).to.equal( 50 )
            end
        },

        {
            name = "Finds fields by names that GetSaveTable doesn't list",
            func = function( state )
                state.oilDrum:SetHealth( 50 )

                local saveTable = state.oilDrum:GetSaveTable( true )
                expect( saveTable.health ).to.equal( 50 )
                expect( saveTable.m_iHealth ).to.beNil()

                expect( state.oilDrum:GetInternalVariable( "m_iHealth" ) ).to.equal( 50 )
            end
        },

        {
            name = "Returns nothing for a name that doesn't exist",
            func = function( state )
                local returnCount = select( "#", state.oilDrum:GetInternalVariable( "not_a_field" ) )
                expect( returnCount ).to.equal( 0 )
            end
        },

        {
            name = "Returns the name of an entity for m_iName but not for targetname",
            func = function( state )
                state.oilDrum:SetName( "gmod_tests_drum" )

                expect( state.oilDrum:GetInternalVariable( "m_iName" ) ).to.equal( "gmod_tests_drum" )
                expect( state.oilDrum:GetInternalVariable( "targetname" ) ).to.beNil()
            end
        },

        {
            name = "Returns a boolean field as a boolean",
            func = function( state )
                local door = state.addEntity( "prop_door_rotating", "models/props_c17/door01_left.mdl" )
                expect( door:GetInternalVariable( "m_bLocked" ) ).to.beFalse()

                door:Input( "Lock" )
                expect( door:GetInternalVariable( "m_bLocked" ) ).to.beTrue()
            end
        },

        {
            name = "Returns angles as a vector",
            func = function( state )
                state.oilDrum:SetAngles( Angle( 10, 20, 30 ) )

                local angles = state.oilDrum:GetInternalVariable( "m_angRotation" )
                expect( isvector( angles ) ).to.beTrue()
                expect( angles:Distance( Vector( 10, 20, 30 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Returns colors as text",
            func = function( state )
                state.oilDrum:SetColor( Color( 255, 100, 0, 200 ) )
                expect( state.oilDrum:GetInternalVariable( "m_clrRender" ) ).to.equal( "255 100 0 200" )
            end
        },

        {
            name = "Returns arrays as tables that start at 1",
            func = function( state )
                local poseParameters = state.oilDrum:GetInternalVariable( "m_flPoseParameter" )

                expect( poseParameters ).to.beA( "table" )
                expect( #poseParameters ).to.equal( 24 )
            end
        },

        {
            name = "Returns times relative to the current time, so a time that was never set is negative",
            func = function( state )
                local neverSet = state.oilDrum:GetInternalVariable( "m_flLastPhysicsInfluenceTime" )
                expect( neverSet ).to.aboutEqual( -CurTime(), 0.001 )
            end
        },

        {
            name = "Returns fields that hold an entity",
            func = function( state )
                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl" )
                state.oilDrum:SetOwner( crate )

                expect( state.oilDrum:GetInternalVariable( "m_hOwnerEntity" ) ).to.equal( crate )
            end
        },

        {
            name = "Errors without a name",
            func = function( state )
                local subject = function()
                    state.oilDrum:GetInternalVariable()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GetInternalVariable' (string expected, got no value)" )
            end
        }
    }
} )
