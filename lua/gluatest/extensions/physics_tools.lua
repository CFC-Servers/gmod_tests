if not SERVER then return end

--- Makes a box-shaped physics entity for test purposes, which starts asleep
--- @param pos Vector The center of the box
--- @param halfSize Vector The distance from the center to each side
--- @param material string? The physical material of the box
MakePhysicsBox = function( pos, halfSize, material )
    local ent = MakeTestEntity( nil, nil, true )
    ent:SetPos( pos )
    ent:PhysicsInitBox( -halfSize, halfSize, material or "wood" )

    return ent
end

--- Gives each test a frozen `state.platform` with a `state.box` just above it, and removes both after each test
--- The box starts awake at a height of 1015.5, and lands on the platform if nothing moves it
--- @param testGroup table The test group to modify
WithPhysicsPlatform = function( testGroup )
    local function setup( state )
        state.platform = MakePhysicsBox( Vector( 0, 0, 1000 ), Vector( 40, 40, 5 ), "metal" )
        state.platform:GetPhysicsObject():EnableMotion( false )

        state.box = MakePhysicsBox( Vector( 0, 0, 1015.5 ), Vector( 10, 10, 10 ) )
        state.box:GetPhysicsObject():Wake()
    end

    local function teardown( state )
        SafeRemoveEntity( state.box )
        SafeRemoveEntity( state.platform )
    end

    return WrapTestGroup( testGroup, setup, teardown )
end
