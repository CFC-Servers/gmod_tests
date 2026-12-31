--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:GibBreakServer",

    beforeAll = function()
        scripted_ents.Register( { Type = "anim", Base = "base_anim" }, "gmod_tests_gib_break_server" )
    end,

    beforeEach = function( state )
        state.pot = state.addEntity( "gmod_tests_gib_break_server", "models/props_junk/terracotta01.mdl", { origin = "0 0 1000" } )

        state.findGibs = function( ent )
            local gibs = {}
            for _, prop in ipairs( ents.FindByClass( "prop_physics" ) ) do
                if prop:GetOwner() == ent then table.insert( gibs, prop ) end
            end

            return gibs
        end
    end,

    afterEach = function( state )
        for _, gib in ipairs( state.findGibs( state.pot ) ) do
            gib:Remove()
        end
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GibBreakServer ).to.beA( "function" )
            end
        },

        {
            name = "Creates a prop for each gib and returns nothing",
            func = function( state )
                local gibCount = state.pot:PrecacheGibs()
                expect( gibCount ).to.equal( 3 )

                local returnCount = select( "#", state.pot:GibBreakServer( Vector() ) )
                expect( returnCount ).to.equal( 0 )
                expect( #state.findGibs( state.pot ) ).to.equal( gibCount )
            end
        },

        {
            name = "Creates nothing for a model whose gibs were never precached",
            func = function( state )
                local chair = state.addEntity( "gmod_tests_gib_break_server", "models/props_c17/furniturechair001a.mdl" )
                chair:GibBreakServer( Vector() )

                expect( #state.findGibs( chair ) ).to.equal( 0 )
            end
        },

        {
            name = "Creates nothing for a model without gibs",
            func = function( state )
                local oilDrum = state.addEntity( "gmod_tests_gib_break_server", "models/props_c17/oildrum001.mdl" )
                expect( oilDrum:PrecacheGibs() ).to.equal( 0 )

                oilDrum:GibBreakServer( Vector() )
                expect( #state.findGibs( oilDrum ) ).to.equal( 0 )
            end
        },

        {
            name = "Leaves the entity itself in place, so calling it again creates more gibs",
            func = function( state )
                state.pot:PrecacheGibs()
                state.pot:GibBreakServer( Vector() )
                state.pot:GibBreakServer( Vector() )

                expect( state.pot:IsMarkedForDeletion() ).to.beFalse()
                expect( state.pot:GetNoDraw() ).to.beFalse()
                expect( #state.findGibs( state.pot ) ).to.equal( 6 )
            end
        },

        {
            name = "Gives the gibs COLLISION_GROUP_DEBRIS",
            func = function( state )
                state.pot:PrecacheGibs()
                state.pot:GibBreakServer( Vector() )

                local gib = state.findGibs( state.pot )[1]
                expect( gib:GetCollisionGroup() ).to.equal( COLLISION_GROUP_DEBRIS )
            end
        },

        {
            name = "Pushes the gibs with the force",
            async = true,
            coroutine = true,
            func = function( state )
                state.pot:PrecacheGibs()
                state.pot:GibBreakServer( Vector( 0, 0, 500 ) )

                WaitForTicks( 2 )

                local gib = state.findGibs( state.pot )[1]
                expect( gib:GetPhysicsObject():GetVelocity().z ).to.beGreaterThan( 300 )

                done()
            end
        },

        {
            name = "Errors without a force",
            func = function( state )
                local subject = function()
                    state.pot:GibBreakServer()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'GibBreakServer' (Vector expected, got no value)" )
            end
        }
    }
} )
