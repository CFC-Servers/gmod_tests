if not SERVER then return end

local characterModel = "models/player/kleiner.mdl"
local headBoneName = "ValveBiped.Bip01_Head1"
local followerClass = "gmod_tests_bone_follower_parent"

--- Gives each test entities with different skeletons, and removes them after each test
---  - `state.ent`: A character with many bones, whose head is `state.headBone`
---  - `state.prop`: A frozen prop with one bone and one physics object
---  - `state.modelless`: An entity without a model
--- @param testGroup table The test group to modify
WithBoneTools = function( testGroup )
    local function setup( state )
        state.ent = MakeTestEntity( "prop_dynamic", characterModel, true )
        state.headBone = state.ent:LookupBone( headBoneName )

        state.prop = MakeTestEntity( nil, nil, true, true )

        state.modelless = ents.Create( "info_target" )
        state.modelless:Spawn()
    end

    local function teardown( state )
        SafeRemoveEntity( state.ent )
        SafeRemoveEntity( state.prop )
        SafeRemoveEntity( state.modelless )
    end

    return WrapTestGroup( testGroup, setup, teardown )
end

local function registerFollowerClass()
    if scripted_ents.GetStored( followerClass ) then return end

    scripted_ents.Register( {
        Type = "anim",
        Base = "base_anim",
        Initialize = function( self )
            self:SetModel( characterModel )
        end
    }, followerClass )
end

--- Gives each test a scripted `state.ent` with the character model, which can create bone followers
--- @param testGroup table The test group to modify
WithBoneFollowerEntity = function( testGroup )
    local function setup( state )
        registerFollowerClass()

        state.ent = MakeTestEntity( followerClass, characterModel, true )
        state.headBoneName = headBoneName
        state.headBone = state.ent:LookupBone( headBoneName )
    end

    local function teardown( state )
        SafeRemoveEntity( state.ent )
    end

    return WrapTestGroup( testGroup, setup, teardown )
end
