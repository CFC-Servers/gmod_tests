local function getTraceHits( ent, filter )
    local center = ent:WorldSpaceCenter()
    local traceData = {
        start = center + Vector( 0, 40, 0 ),
        endpos = center,
        filter = filter,
        ignoreworld = true
    }

    local line = util.TraceLine( traceData ).Entity

    traceData.mins = Vector( -2, -2, -2 )
    traceData.maxs = Vector( 2, 2, 2 )
    local hull = util.TraceHull( traceData ).Entity

    return line, hull
end

--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:SetParent",

    beforeEach = function( state )
        state.parent = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl", { origin = "100 0 1000" } )
        state.eyes = state.parent:LookupAttachment( "eyes" )

        state.child = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "150 0 1000" } )
        state.child:GetPhysicsObject():EnableMotion( false )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.SetParent ).to.beA( "function" )
            end
        },

        {
            name = "Keeps the child in place and makes its position relative",
            func = function( state )
                state.parent:SetAngles( Angle( 0, 90, 0 ) )
                state.child:SetParent( state.parent )

                local pos = state.child:GetPos()
                expect( pos:Distance( Vector( 150, 0, 1000 ) ) ).to.aboutEqual( 0, 0.01 )

                local localPos = state.child:GetLocalPos()
                expect( localPos:Distance( Vector( 0, -50, 0 ) ) ).to.aboutEqual( 0, 0.01 )
                expect( state.child:GetLocalAngles().y ).to.aboutEqual( -90, 0.01 )
            end
        },

        {
            name = "Moves and rotates the child with its parent",
            func = function( state )
                state.child:SetParent( state.parent )
                state.parent:SetPos( Vector( 200, 0, 1000 ) )
                state.parent:SetAngles( Angle( 0, 90, 0 ) )

                local pos = state.child:GetPos()
                expect( pos:Distance( Vector( 200, 50, 1000 ) ) ).to.aboutEqual( 0, 0.01 )
                expect( state.child:GetAngles().y ).to.aboutEqual( 90, 0.01 )
            end
        },

        {
            name = "Makes SetPos relative to the parent",
            func = function( state )
                state.child:SetParent( state.parent )
                state.child:SetPos( Vector( 0, 0, 10 ) )

                local pos = state.child:GetPos()
                expect( pos:Distance( Vector( 100, 0, 1010 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Leaves a prop solid to traces when it shares no bone names with its parent",
            async = true,
            coroutine = true,
            func = function( state )
                state.child:SetParent( state.parent )
                expect( state.child:IsSolid() ).to.beTrue()

                WaitForTicks( 10 )
                local line, hull = getTraceHits( state.child, { state.parent } )
                expect( line ).to.equal( state.child )
                expect( hull ).to.equal( state.child )

                done()
            end
        },

        {
            name = "Hides a prop from line traces, but not from hull traces, when it shares a bone name with its parent",
            async = true,
            coroutine = true,
            func = function( state )
                local parentDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "400 0 1000" } )
                parentDrum:GetPhysicsObject():EnableMotion( false )

                state.child:SetParent( parentDrum )
                expect( state.child:IsSolid() ).to.beTrue()

                WaitForTicks( 10 )
                local line, hull = getTraceHits( state.child, { state.parent, parentDrum } )
                expect( line ).to.equal( NULL )
                expect( hull ).to.equal( state.child )

                local parentBonePos = parentDrum:GetBonePosition( 0 )
                local childBonePos = state.child:GetBonePosition( 0 )
                expect( childBonePos:Distance( parentBonePos ) ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Hides npc_kleiner from line traces, but not from hull traces, when its parent has the same bones",
            async = true,
            coroutine = true,
            func = function( state )
                local npc = state.addEntity( "npc_kleiner", "models/kleiner.mdl", { origin = "200 0 1000" } )

                WaitForTicks( 5 )
                local lineBefore, hullBefore = getTraceHits( npc, { state.parent, state.child } )
                expect( lineBefore ).to.equal( npc )
                expect( hullBefore ).to.equal( npc )

                npc:SetParent( state.parent )

                WaitForTicks( 10 )
                local lineAfter, hullAfter = getTraceHits( npc, { state.parent, state.child } )
                expect( lineAfter ).to.equal( NULL )
                expect( hullAfter ).to.equal( npc )

                done()
            end
        },

        {
            name = "Leaves npc_kleiner solid to line traces when it shares no bone names with its parent",
            async = true,
            coroutine = true,
            func = function( state )
                local npc = state.addEntity( "npc_kleiner", "models/kleiner.mdl", { origin = "300 0 1000" } )
                npc:SetParent( state.child )

                WaitForTicks( 10 )
                local line = getTraceHits( npc, { state.parent, state.child } )
                expect( line ).to.equal( npc )

                done()
            end
        },

        {
            name = "Makes the position relative to an attachment",
            func = function( state )
                state.child:SetParent( state.parent, state.eyes )

                local pos = state.child:GetPos()
                expect( pos:Distance( Vector( 150, 0, 1000 ) ) ).to.aboutEqual( 0, 0.01 )

                state.child:SetLocalPos( Vector( 0, 0, 0 ) )
                local eyesPos = state.parent:GetAttachment( state.eyes ).Pos
                expect( state.child:GetPos():Distance( eyesPos ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Follows an attachment without changing the child's move type",
            async = true,
            coroutine = true,
            func = function( state )
                state.child:SetParent( state.parent, state.eyes )
                state.child:SetLocalPos( Vector( 0, 0, 0 ) )
                expect( state.child:GetMoveType() ).to.equal( MOVETYPE_VPHYSICS )

                WaitForTicks( 10 )
                state.parent:SetPos( Vector( 300, 0, 1000 ) )

                WaitForTicks( 10 )
                local eyesPos = state.parent:GetAttachment( state.eyes ).Pos
                expect( eyesPos.x ).to.beGreaterThan( 290 )
                expect( state.child:GetPos():Distance( eyesPos ) ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Uses the attachment's old position just after the parent moves (before 2026.12.11)",
            when = VERSION < 261211,
            async = true,
            coroutine = true,
            func = function( state )
                local oldEyesPos = state.parent:GetAttachment( state.eyes ).Pos
                state.parent:SetPos( Vector( 300, 0, 1000 ) )
                state.child:SetParent( state.parent, state.eyes )

                local offset = state.child:GetLocalPos():Length()
                expect( offset ).to.aboutEqual( Vector( 150, 0, 1000 ):Distance( oldEyesPos ), 0.01 )
                expect( state.child:GetPos():Distance( Vector( 150, 0, 1000 ) ) ).to.aboutEqual( 0, 0.01 )

                WaitForTicks( 10 )
                state.parent:SetPos( Vector( 400, 0, 1000 ) )
                expect( state.child:GetPos():Distance( Vector( 450, 0, 1000 ) ) ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Uses the attachment's new position just after the parent moves (since 2026.12.11)",
            when = VERSION >= 261211,
            async = true,
            coroutine = true,
            func = function( state )
                state.parent:SetPos( Vector( 300, 0, 1000 ) )
                local newEyesPos = state.parent:GetAttachment( state.eyes ).Pos
                state.child:SetParent( state.parent, state.eyes )

                local offset = state.child:GetLocalPos():Length()
                expect( offset ).to.aboutEqual( Vector( 150, 0, 1000 ):Distance( newEyesPos ), 0.01 )
                expect( state.child:GetPos():Distance( Vector( 150, 0, 1000 ) ) ).to.aboutEqual( 0, 0.01 )

                WaitForTicks( 10 )
                state.parent:SetPos( Vector( 400, 0, 1000 ) )
                expect( state.child:GetPos():Distance( Vector( 250, 0, 1000 ) ) ).to.aboutEqual( 0, 0.01 )

                done()
            end
        },

        {
            name = "Accepts an attachment the parent doesn't have",
            func = function( state )
                state.child:SetParent( state.parent, 200 )

                expect( state.child:GetParent() ).to.equal( state.parent )
                expect( state.child:GetParentAttachment() ).to.equal( 200 )
                expect( state.child:GetPos():Distance( Vector( 150, 0, 1000 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Wraps attachments above 255",
            func = function( state )
                local errors = {}
                hook.Add( "OnLuaError", "GmodTests", function( err ) table.insert( errors, err ) end )

                state.child:SetParent( state.parent, 255 )
                expect( state.child:GetParentAttachment() ).to.equal( 255 )
                expect( errors ).to.deepEqual( {} )

                state.child:SetParent( state.parent, 256 )
                expect( state.child:GetParentAttachment() ).to.equal( 0 )
                expect( state.child:GetParent() ).to.equal( state.parent )
                expect( errors ).to.deepEqual( {
                    "Invalid attachment supplied to Entity.SetParent, must be 0 or above, and less than the attachment count."
                } )
            end
        },

        {
            name = "Accepts the world as a parent",
            func = function( state )
                local world = game.GetWorld()
                state.child:SetParent( world )

                expect( state.child:GetParent() ).to.equal( world )
                expect( state.child:GetPos() ).to.equal( Vector( 150, 0, 1000 ) )
            end
        },

        {
            name = "Clears the parent when given nil, NULL or nothing",
            func = function( state )
                state.child:SetParent( state.parent )
                state.child:SetParent( nil )
                expect( state.child:GetParent() ).to.equal( NULL )

                state.child:SetParent( state.parent )
                state.child:SetParent( NULL )
                expect( state.child:GetParent() ).to.equal( NULL )

                state.child:SetParent( state.parent )
                state.child:SetParent()
                expect( state.child:GetParent() ).to.equal( NULL )
            end
        },

        {
            name = "Leaves the child where it is when the parent is cleared",
            func = function( state )
                state.child:SetParent( state.parent )
                state.parent:SetPos( Vector( 200, 0, 1000 ) )
                state.child:SetParent( nil )

                local pos = state.child:GetPos()
                expect( pos:Distance( Vector( 250, 0, 1000 ) ) ).to.aboutEqual( 0, 0.01 )
            end
        },

        {
            name = "Does nothing when an entity is parented to itself",
            func = function( state )
                state.child:SetParent( state.child )
                expect( state.child:GetParent() ).to.equal( NULL )
            end
        },

        {
            name = "Unparents the new parent if it was a child of this entity",
            func = function( state )
                state.child:SetParent( state.parent )
                state.parent:SetParent( state.child )

                expect( state.parent:GetParent() ).to.equal( state.child )
                expect( state.child:GetParent() ).to.equal( NULL )
            end
        },

        {
            name = "Removes the child when the parent is removed",
            async = true,
            coroutine = true,
            func = function( state )
                state.child:SetParent( state.parent )
                state.parent:Remove()

                WaitForTicks( 2 )
                expect( state.child ).to.beInvalid()

                done()
            end
        },

        {
            name = "Errors when the parent isn't an entity",
            func = function( state )
                local subject = function()
                    state.child:SetParent( "parent" )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'SetParent' (Entity expected, got string)" )
            end
        }
    }
} )
