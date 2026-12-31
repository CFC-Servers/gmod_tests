--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:SetSaveValue",

    beforeEach = function( state )
        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
        state.oilDrum:GetPhysicsObject():EnableMotion( false )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.SetSaveValue ).to.beA( "function" )
            end
        },

        {
            name = "Changes the entity right away and returns true",
            func = function( state )
                local success = state.oilDrum:SetSaveValue( "m_iHealth", 50 )
                expect( success ).to.beTrue()
                expect( state.oilDrum:Health() ).to.equal( 50 )
            end
        },

        {
            name = "Accepts the name of the field or its key, in any case",
            func = function( state )
                state.oilDrum:SetSaveValue( "health", 60 )
                expect( state.oilDrum:Health() ).to.equal( 60 )

                state.oilDrum:SetSaveValue( "M_IHEALTH", 70 )
                expect( state.oilDrum:Health() ).to.equal( 70 )
            end
        },

        {
            name = "Converts text to numbers",
            func = function( state )
                local success = state.oilDrum:SetSaveValue( "m_iHealth", "50" )
                expect( success ).to.beTrue()
                expect( state.oilDrum:Health() ).to.equal( 50 )
            end
        },

        {
            name = "Returns false for a name that doesn't exist",
            func = function( state )
                local success = state.oilDrum:SetSaveValue( "not_a_field", 1 )
                expect( success ).to.beFalse()
            end
        },

        {
            name = "Returns false and changes nothing for the owner of an entity",
            func = function( state )
                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl" )

                local success = state.oilDrum:SetSaveValue( "m_hOwnerEntity", crate )
                expect( success ).to.beFalse()
                expect( state.oilDrum:GetOwner() ).to.equal( NULL )
            end
        },

        {
            name = "Can set an entity as the damage filter",
            func = function( state )
                local filter = state.addEntity( "filter_activator_name" )

                local success = state.oilDrum:SetSaveValue( "m_hDamageFilter", filter )
                expect( success ).to.beTrue()
                expect( state.oilDrum:GetInternalVariable( "m_hDamageFilter" ) ).to.equal( filter )
            end
        },

        {
            name = "Takes times relative to the current time",
            async = true,
            coroutine = true,
            func = function( state )
                state.oilDrum:SetSaveValue( "m_flLastPhysicsInfluenceTime", 10 )
                expect( state.oilDrum:GetInternalVariable( "m_flLastPhysicsInfluenceTime" ) ).to.aboutEqual( 10, 0.001 )

                local setAt = CurTime()
                WaitForTicks( 10 )

                local remaining = state.oilDrum:GetInternalVariable( "m_flLastPhysicsInfluenceTime" )
                expect( remaining ).to.aboutEqual( setAt + 10 - CurTime(), 0.001 )

                done()
            end
        },

        {
            name = "Sets a boolean field",
            func = function( state )
                local door = state.addEntity( "prop_door_rotating", "models/props_c17/door01_left.mdl" )
                expect( door:GetInternalVariable( "m_bLocked" ) ).to.beFalse()

                local success = door:SetSaveValue( "m_bLocked", true )
                expect( success ).to.beTrue()
                expect( door:GetInternalVariable( "m_bLocked" ) ).to.beTrue()
            end
        },

        {
            name = "Changes the result of GetLocalAngles for m_angRotation, but not of GetAngles",
            async = true,
            coroutine = true,
            func = function( state )
                local success = state.oilDrum:SetSaveValue( "m_angRotation", Vector( 0, 90, 0 ) )
                expect( success ).to.beTrue()

                WaitForTicks( 10 )
                expect( state.oilDrum:GetLocalAngles().y ).to.aboutEqual( 90, 0.01 )
                expect( state.oilDrum:GetAngles().y ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Errors when an angle is given for m_angRotation instead of a vector",
            func = function( state )
                local subject = function()
                    state.oilDrum:SetSaveValue( "m_angRotation", Angle( 0, 90, 0 ) )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'SetSaveValue' (Vector expected, got userdata)" )
            end
        },

        {
            name = "Errors when the value has the wrong type for the field",
            func = function( state )
                local text = function()
                    state.oilDrum:SetSaveValue( "m_iHealth", "full" )
                end

                expect( text ).to.errWith( "bad argument #2 to 'SetSaveValue' (number expected, got string)" )

                local boolean = function()
                    state.oilDrum:SetSaveValue( "m_iHealth", true )
                end

                expect( boolean ).to.errWith( "bad argument #2 to 'SetSaveValue' (number expected, got boolean)" )
            end
        }
    }
} )
