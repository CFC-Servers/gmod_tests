if not SERVER then return end

local parentPos = Vector( 100, 0, 1000 )
local childPos = Vector( 150, 0, 1000 )

--- Gives each test a `state.parent` and a `state.child` 50 units in front of it, and removes both after each test
--- They aren't parented yet. The parent is a character with bones and attachments, and the child is a frozen prop
--- @param testGroup table The test group to modify
WithParentTools = function( testGroup )
    local function setup( state )
        state.parent = MakeTestEntity( "prop_dynamic", "models/player/kleiner.mdl", true, false, parentPos )
        state.child = MakeTestEntity( nil, nil, true, true, childPos )

        state.headBone = state.parent:LookupBone( "ValveBiped.Bip01_Head1" )
        state.eyes = state.parent:LookupAttachment( "eyes" )
    end

    local function teardown( state )
        SafeRemoveEntity( state.child )
        SafeRemoveEntity( state.parent )
    end

    return WrapTestGroup( testGroup, setup, teardown )
end
