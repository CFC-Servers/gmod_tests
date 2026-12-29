if not SERVER then return end

--- Makes an entity for test purposes
--- @param class string? The class of the entity
--- @param model string? The model of the entity
--- @param shouldSpawn boolean? Whether the entity should be :Spawn()'d
--- @param shouldFreeze boolean? Whether the entity should be :Freeze()'d (only valid if shouldSpawn is true)
--- @param pos Vector? Where to put the entity before it spawns
MakeTestEntity = function( class, model, shouldSpawn, shouldFreeze, pos )
    shouldSpawn = shouldSpawn == true

    local ent = ents.Create( class or "prop_physics" )
    ent:SetModel( model or "models/props_c17/oildrum001.mdl" )
    if pos then ent:SetPos( pos ) end

    if shouldSpawn then
        ent:Spawn()

        if shouldFreeze then
            local physObj = ent:GetPhysicsObject()

            if not IsValid( physObj ) then
                ent:Remove()
                error( "Can't freeze an entity without a physics object: " .. tostring( ent ) )
            end

            physObj:EnableMotion( false )
        end
    end

    return ent
end

--- @class TestEntityConfig
--- @field class string? The class of the entity
--- @field model string? The model of the Entity
--- @field shouldSpawn boolean? Whether the entity should be :Spawn()'d
--- @field shouldFreeze boolean? Whether the entity should be :Freeze()'d (only valid if shouldSpawn is true)
--- @field pos Vector? Where to put the entity before it spawns
--- @field createdCallback fun( ent: Entity )? A callback to run after the entity is created

--- Sets up a testGroup to make a test ent for each test, and remove it after each test
--- @param testGroup table The test group to modify
--- @param config TestEntityConfig? The configuration for the test entity
WithTestEntity = function( testGroup, config )
    config = config or {}

    local function setup( state )
        state.ent = MakeTestEntity( config.class, config.model, config.shouldSpawn, config.shouldFreeze, config.pos )

        local cb = config.createdCallback
        if cb then cb( state.ent ) end
    end

    local function teardown( state )
        SafeRemoveEntity( state.ent )
    end

    return WrapTestGroup( testGroup, setup, teardown )
end
