local customCollisionFlags = bit.bor( FSOLID_CUSTOMRAYTEST, FSOLID_CUSTOMBOXTEST )

local cube = {
    Vector( -10, -10, 0 ),
    Vector( -10, -10, 20 ),
    Vector( -10, 10, 0 ),
    Vector( -10, 10, 20 ),
    Vector( 10, -10, 0 ),
    Vector( 10, -10, 20 ),
    Vector( 10, 10, 0 ),
    Vector( 10, 10, 20 )
}

--- @type GLuaTest_TestGroup
return WithBotTestTools( WithEntityTools( {
    groupName = "Entity:EnableCustomCollisions",

    beforeAll = function()
        scripted_ents.Register( { Type = "anim", Base = "base_anim" }, "gmod_tests_enable_custom_collisions" )

        scripted_ents.Register( {
            Type = "anim",
            Base = "base_anim",

            TestCollision = function( self, _, _, isBox, extents )
                self.testCount = ( self.testCount or 0 ) + 1
                self.testedBox = isBox
                self.testedExtents = extents

                return self.collisionResult
            end
        }, "gmod_tests_test_collision" )
    end,

    beforeEach = function( state )
        state.oilDrum = state.addEntity( "gmod_tests_enable_custom_collisions", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )

        state.traceAlongX = function( ent )
            return util.TraceLine( {
                start = Vector( -100, 0, 1010 ),
                endpos = Vector( 100, 0, 1010 ),
                filter = function( hitEnt ) return hitEnt == ent end
            } )
        end

        state.traceHullAlongX = function( ent )
            return util.TraceHull( {
                start = Vector( -100, 0, 1010 ),
                endpos = Vector( 100, 0, 1010 ),
                mins = Vector( -5, -5, -5 ),
                maxs = Vector( 5, 5, 5 ),
                filter = function( hitEnt ) return hitEnt == ent end
            } )
        end
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.EnableCustomCollisions ).to.beA( "function" )
            end
        },

        {
            name = "Adds the custom collision flags to the other solid flags and returns nothing",
            func = function( state )
                state.oilDrum:SetTrigger( true )

                local returnCount = select( "#", state.oilDrum:EnableCustomCollisions() )
                expect( returnCount ).to.equal( 0 )
                expect( state.oilDrum:GetSolidFlags() ).to.equal( bit.bor( FSOLID_TRIGGER, customCollisionFlags ) )
            end
        },

        {
            name = "Stays enabled when given false",
            func = function( state )
                state.oilDrum:EnableCustomCollisions( true )
                state.oilDrum:EnableCustomCollisions( false )

                expect( state.oilDrum:GetSolidFlags() ).to.equal( customCollisionFlags )
            end
        },

        {
            name = "Is undone by a later PhysicsInit",
            func = function( state )
                state.oilDrum:EnableCustomCollisions()
                state.oilDrum:PhysicsInit( SOLID_VPHYSICS )

                expect( state.oilDrum:GetSolidFlags() ).to.equal( 0 )
            end
        },

        {
            name = "Makes traces hit a custom physics object instead of the model",
            func = function( state )
                state.oilDrum:PhysicsInitConvex( cube )
                state.oilDrum:SetSolid( SOLID_VPHYSICS )

                local modelTrace = state.traceAlongX( state.oilDrum )
                expect( modelTrace.HitPos.x ).to.aboutEqual( -14, 0.5 )

                state.oilDrum:EnableCustomCollisions()

                local customTrace = state.traceAlongX( state.oilDrum )
                expect( customTrace.HitPos.x ).to.aboutEqual( -10, 0.5 )
            end
        },

        {
            name = "Makes hull traces hit a custom physics object too, unlike FSOLID_CUSTOMRAYTEST alone",
            func = function( state )
                state.oilDrum:PhysicsInitConvex( cube )
                state.oilDrum:SetSolid( SOLID_VPHYSICS )
                state.oilDrum:AddSolidFlags( FSOLID_CUSTOMRAYTEST )

                local modelTrace = state.traceHullAlongX( state.oilDrum )
                expect( modelTrace.HitPos.x ).to.aboutEqual( -19, 0.5 )

                state.oilDrum:EnableCustomCollisions()

                local customTrace = state.traceHullAlongX( state.oilDrum )
                expect( customTrace.HitPos.x ).to.aboutEqual( -15, 0.5 )
            end
        },

        {
            name = "Keeps players from sinking into a custom physics object that is larger than the model",
            async = true,
            coroutine = true,
            func = function( state )
                -- Dead bots respawn after 2 seconds, and kill anyone who is on the spawn point
                hook.Add( "PlayerDeathThink", "gmod_tests", function()
                    return false
                end )

                state.bot = state.addBot()
                state.bot:Spawn()

                WaitForTicks( 5 )
                local floorPos = state.bot:GetPos()

                local getLandingHeight = function()
                    state.bot:SetPos( floorPos + Vector( 0, 0, 60 ) )
                    WaitForTicks( 40 )

                    return state.bot:GetPos().z - floorPos.z
                end

                state.bot:SetPos( floorPos + Vector( 0, 0, 60 ) )

                local can = state.addEntity( "gmod_tests_enable_custom_collisions", "models/props_junk/popcan01a.mdl" )
                can:SetPos( floorPos )
                can:PhysicsInitConvex( cube )
                can:SetSolid( SOLID_VPHYSICS )
                can:GetPhysicsObject():EnableMotion( false )
                expect( getLandingHeight() ).to.beLessThan( 5 )

                can:EnableCustomCollisions()
                expect( getLandingHeight() ).to.aboutEqual( 20, 1 )

                done()
            end,

            cleanup = function( state )
                if IsValid( state.bot ) then state.bot:Spawn() end
            end
        },

        {
            name = "Is needed for ENT:TestCollision to run",
            func = function( state )
                local shield = state.addEntity( "gmod_tests_test_collision", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
                shield:PhysicsInit( SOLID_VPHYSICS )

                local normalTrace = state.traceAlongX( shield )
                expect( normalTrace.Entity ).to.equal( shield )
                expect( shield.testCount ).to.beNil()

                shield:EnableCustomCollisions()
                state.traceAlongX( shield )
                expect( shield.testCount ).to.beGreaterThan( 0 )
            end
        },

        {
            name = "Lets traces through when ENT:TestCollision returns nothing",
            func = function( state )
                local shield = state.addEntity( "gmod_tests_test_collision", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
                shield:PhysicsInit( SOLID_VPHYSICS )
                shield:EnableCustomCollisions()

                local ignored = state.traceAlongX( shield )
                expect( ignored.Hit ).to.beFalse()

                shield.collisionResult = true

                local accepted = state.traceAlongX( shield )
                expect( accepted.Entity ).to.equal( shield )
            end
        },

        {
            name = "Runs ENT:TestCollision for hull traces with half the size of the hull",
            func = function( state )
                local shield = state.addEntity( "gmod_tests_test_collision", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
                shield:PhysicsInit( SOLID_VPHYSICS )
                shield:EnableCustomCollisions()

                state.traceAlongX( shield )
                expect( shield.testedBox ).to.beFalse()

                local ignored = state.traceHullAlongX( shield )
                expect( ignored.Hit ).to.beFalse()
                expect( shield.testedBox ).to.beTrue()
                expect( shield.testedExtents ).to.equal( Vector( 5, 5, 5 ) )

                shield.collisionResult = true

                local accepted = state.traceHullAlongX( shield )
                expect( accepted.Entity ).to.equal( shield )
            end
        },

        {
            name = "Lets ENT:TestCollision choose where a trace hits",
            func = function( state )
                local shield = state.addEntity( "gmod_tests_test_collision", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
                shield:PhysicsInit( SOLID_VPHYSICS )
                shield:EnableCustomCollisions()

                shield.collisionResult = {
                    HitPos = Vector( -50, 0, 1010 ),
                    Normal = Vector( 0, 0, 1 ),
                    Fraction = 0.25
                }

                local trace = state.traceAlongX( shield )
                expect( trace.Entity ).to.equal( shield )
                expect( trace.HitPos.x ).to.aboutEqual( -50, 0.01 )
                expect( trace.HitNormal ).to.equal( Vector( 0, 0, 1 ) )
            end
        }
    }
} ) )
