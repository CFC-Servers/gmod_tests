if not SERVER then return end

local victimPos = Vector( 1000, 0, 1000 )
local attackerPos = Vector( 1200, 0, 1000 )
local entityPos = Vector( 1000, 400, 1000 )

--- @class GmodTests_DamageState: GmodTests_BotState
--- @field victim Player A living bot with 100 health and no armor
--- @field attacker Player Another living bot
--- @field recordHooks fun( events: string[] ): string[] Returns a list that gains the name of each given event when it runs
--- @field makeDamage fun( amount: number, damageType: number? ): CTakeDamageInfo Makes damage dealt by the attacker
--- @field addEntity fun( class: string, model: string?, keyValues: table<string, string>? ): Entity Spawns an entity that is removed after the test
--- @field addUnusedBot fun(): Player Makes a bot that has never been hurt, and kicks it after the test

--- Sets up a testGroup to give each test a `state.victim` and a `state.attacker`, and tools to hurt things with
--- Players save up fractions of damage, even through a respawn, so tests that deal them need `state.addUnusedBot()`
--- @param testGroup table The test group to modify
WithDamageTools = function( testGroup )
    local function setup( state )
        state.damageEntities = {}
        state.unusedBots = {}

        state.recordHooks = function( events )
            local calls = {}

            for _, event in ipairs( events ) do
                hook.Add( event, "GmodTests_RecordHooks", function()
                    table.insert( calls, event )
                end )
            end

            return calls
        end

        state.makeDamage = function( amount, damageType )
            local damageInfo = DamageInfo()
            damageInfo:SetDamage( amount )
            damageInfo:SetDamageType( damageType or DMG_GENERIC )
            damageInfo:SetAttacker( state.attacker )
            damageInfo:SetInflictor( state.attacker )

            return damageInfo
        end

        state.addEntity = function( class, model, keyValues )
            local ent = ents.Create( class )
            table.insert( state.damageEntities, ent )

            if model then ent:SetModel( model ) end
            for key, value in pairs( keyValues or {} ) do
                ent:SetKeyValue( key, value )
            end

            ent:SetPos( entityPos )
            ent:Spawn()

            return ent
        end

        state.addUnusedBot = function()
            local bot = MakeTestBot( nil, false )
            table.insert( state.unusedBots, bot )

            return bot
        end

        -- Spawning a player kills anyone who is standing on the spawn point
        state.victim = state.addBot()
        state.victim:Spawn()
        state.victim:SetPos( victimPos )

        state.attacker = state.addBot()
        state.attacker:Spawn()
        state.attacker:SetPos( attackerPos )
    end

    local function teardown( state )
        if not state.damageEntities then return end

        for _, ent in ipairs( state.damageEntities ) do
            SafeRemoveEntity( ent )
        end

        for _, bot in ipairs( state.unusedBots ) do
            state.kickBot( bot )
        end
    end

    WrapTestGroup( testGroup, setup, teardown )
    return WithBotTestTools( testGroup )
end
