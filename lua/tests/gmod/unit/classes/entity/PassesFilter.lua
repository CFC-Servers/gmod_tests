--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:PassesFilter",

    beforeAll = function()
        scripted_ents.Register( {
            Type = "filter",
            Base = "base_filter",

            PassesFilter = function( self, caller, ent )
                self.receivedCaller = caller
                self.receivedEnt = ent

                return self.result
            end
        }, "gmod_tests_passes_filter" )
    end,

    beforeEach = function( state )
        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
        state.oilDrum:SetName( "red_drum" )

        state.caller = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.PassesFilter ).to.beA( "function" )
            end
        },

        {
            name = "Returns whether the entity has the name of a filter_activator_name",
            func = function( state )
                local filter = state.addEntity( "filter_activator_name", nil, { filtername = "red_drum" } )

                local named = filter:PassesFilter( state.caller, state.oilDrum )
                expect( named ).to.beTrue()

                local unnamed = filter:PassesFilter( state.caller, state.caller )
                expect( unnamed ).to.beFalse()
            end
        },

        {
            name = "Ignores case and accepts a wildcard at the end of the name",
            func = function( state )
                local upperCase = state.addEntity( "filter_activator_name", nil, { filtername = "RED_DRUM" } )
                expect( upperCase:PassesFilter( state.caller, state.oilDrum ) ).to.beTrue()

                local wildcard = state.addEntity( "filter_activator_name", nil, { filtername = "red*" } )
                expect( wildcard:PassesFilter( state.caller, state.oilDrum ) ).to.beTrue()
            end
        },

        {
            name = "Returns whether the entity has the class of a filter_activator_class",
            func = function( state )
                local propFilter = state.addEntity( "filter_activator_class", nil, { filterclass = "prop_physics" } )
                expect( propFilter:PassesFilter( state.caller, state.oilDrum ) ).to.beTrue()

                local npcFilter = state.addEntity( "filter_activator_class", nil, { filterclass = "npc_kleiner" } )
                expect( npcFilter:PassesFilter( state.caller, state.oilDrum ) ).to.beFalse()
            end
        },

        {
            name = "Inverts the result when Negated is 1",
            func = function( state )
                local filter = state.addEntity( "filter_activator_name", nil, { filtername = "red_drum", Negated = "1" } )

                local named = filter:PassesFilter( state.caller, state.oilDrum )
                expect( named ).to.beFalse()

                local unnamed = filter:PassesFilter( state.caller, state.caller )
                expect( unnamed ).to.beTrue()
            end
        },

        {
            name = "Combines filters with a filter_multi",
            func = function( state )
                state.addEntity( "filter_activator_name", nil, { filtername = "red_drum", targetname = "gmod_tests_is_red" } )
                state.addEntity( "filter_activator_class", nil, { filterclass = "npc_kleiner", targetname = "gmod_tests_is_kleiner" } )

                local both = state.addEntity( "filter_multi", nil, {
                    filtertype = "0",
                    Filter01 = "gmod_tests_is_red",
                    Filter02 = "gmod_tests_is_kleiner"
                } )

                both:Activate()
                expect( both:PassesFilter( state.caller, state.oilDrum ) ).to.beFalse()

                local either = state.addEntity( "filter_multi", nil, {
                    filtertype = "1",
                    Filter01 = "gmod_tests_is_red",
                    Filter02 = "gmod_tests_is_kleiner"
                } )

                either:Activate()
                expect( either:PassesFilter( state.caller, state.oilDrum ) ).to.beTrue()
            end
        },

        {
            name = "Runs ENT:PassesFilter on a scripted filter with the caller and the entity",
            func = function( state )
                local filter = state.addEntity( "gmod_tests_passes_filter" )
                filter.result = true

                local passes = filter:PassesFilter( state.caller, state.oilDrum )
                expect( passes ).to.beTrue()
                expect( filter.receivedCaller ).to.equal( state.caller )
                expect( filter.receivedEnt ).to.equal( state.oilDrum )
            end
        },

        {
            name = "Returns false when a scripted filter returns nothing or a value that isn't a boolean",
            func = function( state )
                local filter = state.addEntity( "gmod_tests_passes_filter" )

                local nothing = filter:PassesFilter( state.caller, state.oilDrum )
                expect( nothing ).to.beFalse()

                filter.result = "yes"

                local text = filter:PassesFilter( state.caller, state.oilDrum )
                expect( text ).to.beFalse()
            end
        },

        {
            name = "Returns nothing for an entity that isn't a filter",
            func = function( state )
                local returnCount = select( "#", state.oilDrum:PassesFilter( state.caller, state.oilDrum ) )
                expect( returnCount ).to.equal( 0 )
            end
        },

        {
            name = "Errors when the caller is NULL",
            func = function( state )
                local filter = state.addEntity( "filter_activator_name", nil, { filtername = "red_drum" } )

                local subject = function()
                    filter:PassesFilter( NULL, state.oilDrum )
                end

                expect( subject ).to.errWith( "Tried to use a NULL entity!" )
            end
        }
    }
} )
