# Progress

<picture><source media="(prefers-color-scheme: dark)" srcset="total-dark.svg"><img src="total-light.svg" alt="Share of server functions that are tested, overall and by section"></picture>
<picture><source media="(prefers-color-scheme: dark)" srcset="groups-grid-dark.svg"><img src="groups-grid-light.svg" alt="Completion of each library, class and hook group"></picture>

<picture><source media="(prefers-color-scheme: dark)" srcset="mosaic-dark.svg"><img src="mosaic-light.svg" alt="One square per server function, filled when it is tested"></picture>

<picture><source media="(prefers-color-scheme: dark)" srcset="groups-dark.svg"><img src="groups-light.svg" alt="Finished and in-progress groups"></picture>

**459 of 3,103** server functions are tested (14.8%).

> [!IMPORTANT]
> This file is generated from the test files and the wiki, so edits here are overwritten.

| Section | Tested | Total | Done |
|---|--:|--:|--:|
| Globals | 37 | 191 | 19% |
| Libraries | 87 | 821 | 11% |
| Classes | 319 | 1,763 | 18% |
| Hooks | 16 | 328 | 5% |

## Where to start

| 🏁 Almost done | 🌱 Small and easy | 🐘 Biggest gaps |
|---|---|---|
| [Vector](#classes-vector) · 2 left · 🔵 Very Easy | [ai_schedule](#libraries-ai_schedule) · 1 left · 🔵 Very Easy | [Entity](#classes-entity-2) · 452 left · 🔴 Hard |
| [CUserCmd](#classes-cusercmd) · 9 left · 🟢 Easy | [ai_task](#libraries-ai_task) · 1 left · 🔵 Very Easy | [Player](#classes-player) · 254 left · 🔴 Hard |
|  | [baseclass](#libraries-baseclass) · 2 left · 🔵 Very Easy | [NPC](#classes-npc) · 187 left · 🔴 Hard |
|  | [package](#libraries-package) · 2 left · 🔵 Very Easy | [Globals](#globals-globals) · 154 left · 🟡 Medium |
|  | [cookie](#libraries-cookie) · 4 left · 🔵 Very Easy | [GM hooks](#hooks-gm-hooks) · 144 left · 🔴 Hard |

## Globals

<details id="globals-globals">
<summary><b>Globals</b> · 37/191 · 19% · 🟡 Medium</summary>

- [ ] [`Global.AccessorFunc`](https://gmodwiki.com/Global.AccessorFunc)
- [ ] [`Global.Add_NPC_Class`](https://gmodwiki.com/Global.Add_NPC_Class)
- [ ] [`Global.AddConsoleCommand`](https://gmodwiki.com/Global.AddConsoleCommand) · 🔒 internal
- [ ] [`Global.AddCSLuaFile`](https://gmodwiki.com/Global.AddCSLuaFile)
- [ ] [`Global.AddOriginToPVS`](https://gmodwiki.com/Global.AddOriginToPVS)
- [ ] [`Global.BRANCH`](https://gmodwiki.com/Global.BRANCH)
- [ ] [`Global.CompileFile`](https://gmodwiki.com/Global.CompileFile)
- [ ] [`Global.CompileString`](https://gmodwiki.com/Global.CompileString)
- [ ] [`Global.ConVarExists`](https://gmodwiki.com/Global.ConVarExists)
- [ ] [`Global.CreateClientConVar`](https://gmodwiki.com/Global.CreateClientConVar)
- [ ] [`Global.CreateConVar`](https://gmodwiki.com/Global.CreateConVar)
- [ ] [`Global.CreatePhysCollideBox`](https://gmodwiki.com/Global.CreatePhysCollideBox) · 🐛 known bug
- [ ] [`Global.CreatePhysCollidesFromModel`](https://gmodwiki.com/Global.CreatePhysCollidesFromModel)
- [ ] [`Global.CreateSound`](https://gmodwiki.com/Global.CreateSound)
- [ ] [`Global.DebugInfo`](https://gmodwiki.com/Global.DebugInfo)
- [ ] [`Global.DEFINE_BASECLASS`](https://gmodwiki.com/Global.DEFINE_BASECLASS)
- [ ] [`Global.DeriveGamemode`](https://gmodwiki.com/Global.DeriveGamemode)
- [ ] [`Global.DropEntityIfHeld`](https://gmodwiki.com/Global.DropEntityIfHeld) · ⚠️ deprecated
- [ ] [`Global.DTVar_ReceiveProxyGL`](https://gmodwiki.com/Global.DTVar_ReceiveProxyGL)
- [ ] [`Global.EffectData`](https://gmodwiki.com/Global.EffectData) · 🐛 known bug
- [ ] [`Global.Either`](https://gmodwiki.com/Global.Either)
- [ ] [`Global.EmitSentence`](https://gmodwiki.com/Global.EmitSentence)
- [ ] [`Global.EmitSound`](https://gmodwiki.com/Global.EmitSound)
- [ ] [`Global.Entity`](https://gmodwiki.com/Global.Entity)
- [ ] [`Global.Error`](https://gmodwiki.com/Global.Error) · 🐛 known bug
- [ ] [`Global.error(lowercase)`](https://gmodwiki.com/Global.error%28lowercase%29)
- [ ] [`Global.ErrorNoHalt`](https://gmodwiki.com/Global.ErrorNoHalt)
- [ ] [`Global.ErrorNoHaltWithStack`](https://gmodwiki.com/Global.ErrorNoHaltWithStack)
- [ ] [`Global.FindMetaTable`](https://gmodwiki.com/Global.FindMetaTable)
- [ ] [`Global.Format`](https://gmodwiki.com/Global.Format)
- [ ] [`Global.FrameNumber`](https://gmodwiki.com/Global.FrameNumber)
- [ ] [`Global.FrameTime`](https://gmodwiki.com/Global.FrameTime)
- [ ] [`Global.gcinfo`](https://gmodwiki.com/Global.gcinfo) · ⚠️ deprecated
- [ ] [`Global.GetConVar`](https://gmodwiki.com/Global.GetConVar)
- [ ] [`Global.GetConVar_Internal`](https://gmodwiki.com/Global.GetConVar_Internal) · 🔒 internal
- [ ] [`Global.GetConVarNumber`](https://gmodwiki.com/Global.GetConVarNumber)
- [ ] [`Global.GetConVarString`](https://gmodwiki.com/Global.GetConVarString)
- [ ] [`Global.GetGlobal2Angle`](https://gmodwiki.com/Global.GetGlobal2Angle)
- [ ] [`Global.GetGlobal2Bool`](https://gmodwiki.com/Global.GetGlobal2Bool)
- [ ] [`Global.GetGlobal2Entity`](https://gmodwiki.com/Global.GetGlobal2Entity)
- [ ] [`Global.GetGlobal2Float`](https://gmodwiki.com/Global.GetGlobal2Float)
- [ ] [`Global.GetGlobal2Int`](https://gmodwiki.com/Global.GetGlobal2Int)
- [ ] [`Global.GetGlobal2String`](https://gmodwiki.com/Global.GetGlobal2String)
- [ ] [`Global.GetGlobal2Var`](https://gmodwiki.com/Global.GetGlobal2Var)
- [ ] [`Global.GetGlobal2Vector`](https://gmodwiki.com/Global.GetGlobal2Vector)
- [ ] [`Global.GetGlobalAngle`](https://gmodwiki.com/Global.GetGlobalAngle)
- [ ] [`Global.GetGlobalBool`](https://gmodwiki.com/Global.GetGlobalBool)
- [ ] [`Global.GetGlobalEntity`](https://gmodwiki.com/Global.GetGlobalEntity)
- [ ] [`Global.GetGlobalFloat`](https://gmodwiki.com/Global.GetGlobalFloat)
- [ ] [`Global.GetGlobalInt`](https://gmodwiki.com/Global.GetGlobalInt) · 🐛 known bug
- [ ] [`Global.GetGlobalString`](https://gmodwiki.com/Global.GetGlobalString)
- [ ] [`Global.GetGlobalVar`](https://gmodwiki.com/Global.GetGlobalVar)
- [ ] [`Global.GetGlobalVector`](https://gmodwiki.com/Global.GetGlobalVector)
- [ ] [`Global.GetHostName`](https://gmodwiki.com/Global.GetHostName)
- [ ] [`Global.getmetatable`](https://gmodwiki.com/Global.getmetatable)
- [ ] [`Global.GetPredictionPlayer`](https://gmodwiki.com/Global.GetPredictionPlayer)
- [ ] [`Global.HexToColor`](https://gmodwiki.com/Global.HexToColor)
- [ ] [`Global.HTTP`](https://gmodwiki.com/Global.HTTP) · 🐛 known bug
- [ ] [`Global.HWBToColor`](https://gmodwiki.com/Global.HWBToColor)
- [ ] [`Global.include`](https://gmodwiki.com/Global.include)
- [ ] [`Global.IncludeCS`](https://gmodwiki.com/Global.IncludeCS) · ⚠️ deprecated
- [ ] [`Global.IsConCommandBlocked`](https://gmodwiki.com/Global.IsConCommandBlocked) · 🔒 internal
- [ ] [`Global.IsEnemyEntityName`](https://gmodwiki.com/Global.IsEnemyEntityName)
- [ ] [`Global.IsEntity`](https://gmodwiki.com/Global.IsEntity)
- [ ] [`Global.IsEntity(legacy)`](https://gmodwiki.com/Global.IsEntity%28legacy%29) · ⚠️ deprecated
- [ ] [`Global.IsFirstTimePredicted`](https://gmodwiki.com/Global.IsFirstTimePredicted)
- [ ] [`Global.IsFriendEntityName`](https://gmodwiki.com/Global.IsFriendEntityName)
- [ ] [`Global.isfunction`](https://gmodwiki.com/Global.isfunction)
- [ ] [`Global.ismatrix`](https://gmodwiki.com/Global.ismatrix)
- [ ] [`Global.IsMounted`](https://gmodwiki.com/Global.IsMounted)
- [ ] [`Global.isnumber`](https://gmodwiki.com/Global.isnumber)
- [ ] [`Global.ispanel`](https://gmodwiki.com/Global.ispanel)
- [ ] [`Global.isstring`](https://gmodwiki.com/Global.isstring)
- [ ] [`Global.istable`](https://gmodwiki.com/Global.istable)
- [ ] [`Global.IsTableOfEntitiesValid`](https://gmodwiki.com/Global.IsTableOfEntitiesValid)
- [ ] [`Global.IsUselessModel`](https://gmodwiki.com/Global.IsUselessModel)
- [ ] [`Global.IsValid`](https://gmodwiki.com/Global.IsValid)
- [ ] [`Global.Lerp`](https://gmodwiki.com/Global.Lerp)
- [ ] [`Global.LerpAngle`](https://gmodwiki.com/Global.LerpAngle)
- [ ] [`Global.LerpVector`](https://gmodwiki.com/Global.LerpVector)
- [ ] [`Global.LocalToWorld`](https://gmodwiki.com/Global.LocalToWorld)
- [ ] [`Global.Material`](https://gmodwiki.com/Global.Material)
- [ ] [`Global.Matrix`](https://gmodwiki.com/Global.Matrix)
- [ ] [`Global.Model`](https://gmodwiki.com/Global.Model)
- [ ] [`Global.module`](https://gmodwiki.com/Global.module)
- [ ] [`Global.Msg`](https://gmodwiki.com/Global.Msg)
- [ ] [`Global.MsgAll`](https://gmodwiki.com/Global.MsgAll)
- [ ] [`Global.MsgC`](https://gmodwiki.com/Global.MsgC)
- [ ] [`Global.MsgN`](https://gmodwiki.com/Global.MsgN)
- [ ] [`Global.newproxy`](https://gmodwiki.com/Global.newproxy) · 🐛 known bug
- [ ] [`Global.OrderVectors`](https://gmodwiki.com/Global.OrderVectors)
- [ ] [`Global.Particle`](https://gmodwiki.com/Global.Particle)
- [ ] [`Global.ParticleEffect`](https://gmodwiki.com/Global.ParticleEffect)
- [ ] [`Global.ParticleEffectAttach`](https://gmodwiki.com/Global.ParticleEffectAttach)
- [ ] [`Global.Path`](https://gmodwiki.com/Global.Path)
- [ ] [`Global.Player`](https://gmodwiki.com/Global.Player)
- [ ] [`Global.PrecacheParticleSystem`](https://gmodwiki.com/Global.PrecacheParticleSystem)
- [ ] [`Global.PrecacheScene`](https://gmodwiki.com/Global.PrecacheScene)
- [ ] [`Global.PrecacheSentenceFile`](https://gmodwiki.com/Global.PrecacheSentenceFile)
- [ ] [`Global.PrecacheSentenceGroup`](https://gmodwiki.com/Global.PrecacheSentenceGroup)
- [ ] [`Global.print`](https://gmodwiki.com/Global.print)
- [ ] [`Global.PrintMessage`](https://gmodwiki.com/Global.PrintMessage)
- [ ] [`Global.PrintTable`](https://gmodwiki.com/Global.PrintTable)
- [ ] [`Global.ProtectedCall`](https://gmodwiki.com/Global.ProtectedCall)
- [ ] [`Global.RandomPairs`](https://gmodwiki.com/Global.RandomPairs)
- [ ] [`Global.RealTime`](https://gmodwiki.com/Global.RealTime)
- [ ] [`Global.RecipientFilter`](https://gmodwiki.com/Global.RecipientFilter)
- [ ] [`Global.RegisterMetaTable`](https://gmodwiki.com/Global.RegisterMetaTable)
- [ ] [`Global.require`](https://gmodwiki.com/Global.require) · 🐛 known bug
- [ ] [`Global.RunConsoleCommand`](https://gmodwiki.com/Global.RunConsoleCommand)
- [ ] [`Global.RunString`](https://gmodwiki.com/Global.RunString)
- [ ] [`Global.RunStringEx`](https://gmodwiki.com/Global.RunStringEx) · ⚠️ deprecated
- [ ] [`Global.SafeRemoveEntity`](https://gmodwiki.com/Global.SafeRemoveEntity)
- [ ] [`Global.SafeRemoveEntityDelayed`](https://gmodwiki.com/Global.SafeRemoveEntityDelayed)
- [ ] [`Global.SendUserMessage`](https://gmodwiki.com/Global.SendUserMessage) · ⚠️ deprecated
- [ ] [`Global.SentenceDuration`](https://gmodwiki.com/Global.SentenceDuration)
- [ ] [`Global.ServerLog`](https://gmodwiki.com/Global.ServerLog)
- [ ] [`Global.SetGlobal2Angle`](https://gmodwiki.com/Global.SetGlobal2Angle)
- [ ] [`Global.SetGlobal2Bool`](https://gmodwiki.com/Global.SetGlobal2Bool)
- [ ] [`Global.SetGlobal2Entity`](https://gmodwiki.com/Global.SetGlobal2Entity)
- [ ] [`Global.SetGlobal2Float`](https://gmodwiki.com/Global.SetGlobal2Float)
- [ ] [`Global.SetGlobal2Int`](https://gmodwiki.com/Global.SetGlobal2Int)
- [ ] [`Global.SetGlobal2String`](https://gmodwiki.com/Global.SetGlobal2String)
- [ ] [`Global.SetGlobal2Var`](https://gmodwiki.com/Global.SetGlobal2Var)
- [ ] [`Global.SetGlobal2Vector`](https://gmodwiki.com/Global.SetGlobal2Vector)
- [ ] [`Global.SetGlobalAngle`](https://gmodwiki.com/Global.SetGlobalAngle)
- [ ] [`Global.SetGlobalBool`](https://gmodwiki.com/Global.SetGlobalBool)
- [ ] [`Global.SetGlobalEntity`](https://gmodwiki.com/Global.SetGlobalEntity)
- [ ] [`Global.SetGlobalFloat`](https://gmodwiki.com/Global.SetGlobalFloat)
- [ ] [`Global.SetGlobalInt`](https://gmodwiki.com/Global.SetGlobalInt) · 🐛 known bug
- [ ] [`Global.SetGlobalString`](https://gmodwiki.com/Global.SetGlobalString)
- [ ] [`Global.SetGlobalVar`](https://gmodwiki.com/Global.SetGlobalVar)
- [ ] [`Global.SetGlobalVector`](https://gmodwiki.com/Global.SetGlobalVector)
- [ ] [`Global.setmetatable`](https://gmodwiki.com/Global.setmetatable)
- [ ] [`Global.SetPhysConstraintSystem`](https://gmodwiki.com/Global.SetPhysConstraintSystem)
- [ ] [`Global.SortedPairs`](https://gmodwiki.com/Global.SortedPairs)
- [ ] [`Global.SortedPairsByMemberValue`](https://gmodwiki.com/Global.SortedPairsByMemberValue)
- [ ] [`Global.SortedPairsByValue`](https://gmodwiki.com/Global.SortedPairsByValue)
- [ ] [`Global.Sound`](https://gmodwiki.com/Global.Sound) · 🐛 known bug
- [ ] [`Global.SoundDuration`](https://gmodwiki.com/Global.SoundDuration) · 🐛 known bug
- [ ] [`Global.SQLStr`](https://gmodwiki.com/Global.SQLStr)
- [ ] [`Global.STNDRD`](https://gmodwiki.com/Global.STNDRD)
- [ ] [`Global.SuppressHostEvents`](https://gmodwiki.com/Global.SuppressHostEvents)
- [ ] [`Global.SysTime`](https://gmodwiki.com/Global.SysTime)
- [ ] [`Global.TauntCamera`](https://gmodwiki.com/Global.TauntCamera)
- [ ] [`Global.TimedCos`](https://gmodwiki.com/Global.TimedCos)
- [ ] [`Global.TimedSin`](https://gmodwiki.com/Global.TimedSin) · 🐛 known bug
- [ ] [`Global.TypeID`](https://gmodwiki.com/Global.TypeID) · 🐛 known bug
- [ ] [`Global.UnPredictedCurTime`](https://gmodwiki.com/Global.UnPredictedCurTime)
- [ ] [`Global.UTIL_IsUselessModel`](https://gmodwiki.com/Global.UTIL_IsUselessModel) · ⚠️ deprecated
- [ ] [`Global.VGUIFrameTime`](https://gmodwiki.com/Global.VGUIFrameTime) · ⚠️ deprecated
- [ ] [`Global.WorldToLocal`](https://gmodwiki.com/Global.WorldToLocal)
- [ ] [`InvalidateInternalEntityCache`](https://gmodwiki.com/InvalidateInternalEntityCache) · 🔒 internal
- [ ] [`MakeBalloon`](https://gmodwiki.com/MakeBalloon) · 🔒 internal

<details>
<summary>✅ 37 tested</summary>

- [x] [`Global.Angle`](https://gmodwiki.com/Global.Angle) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/angle.lua)
- [x] [`Global.AngleRand`](https://gmodwiki.com/Global.AngleRand) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/AngleRand.lua)
- [x] [`Global.assert`](https://gmodwiki.com/Global.assert) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/assert.lua)
- [x] [`Global.BroadcastLua`](https://gmodwiki.com/Global.BroadcastLua) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/BroadcastLua.lua)
- [x] [`Global.BuildNetworkedVarsTable`](https://gmodwiki.com/Global.BuildNetworkedVarsTable) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/BuildNetworkedVarsTable.lua)
- [x] [`Global.collectgarbage`](https://gmodwiki.com/Global.collectgarbage) · [tests](https://github.com/CFC-Servers/gmod_tests/tree/main/lua/tests/gmod/unit/globals/collectgarbage)
- [x] [`Global.Color`](https://gmodwiki.com/Global.Color) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/Color.lua)
- [x] [`Global.ColorAlpha`](https://gmodwiki.com/Global.ColorAlpha) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/ColorAlpha.lua)
- [x] [`Global.ColorRand`](https://gmodwiki.com/Global.ColorRand) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/ColorRand.lua)
- [x] [`Global.ColorToHSL`](https://gmodwiki.com/Global.ColorToHSL) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/ColorToHSL.lua)
- [x] [`Global.ColorToHSV`](https://gmodwiki.com/Global.ColorToHSV) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/ColorToHSV.lua)
- [x] [`Global.CurTime`](https://gmodwiki.com/Global.CurTime) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/CurTime.lua)
- [x] [`Global.DamageInfo`](https://gmodwiki.com/Global.DamageInfo) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/DamageInfo.lua) · 🐛 known bug
- [x] [`Global.getfenv`](https://gmodwiki.com/Global.getfenv) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/getfenv.lua)
- [x] [`Global.HSLToColor`](https://gmodwiki.com/Global.HSLToColor) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/HSLToColor.lua)
- [x] [`Global.HSVToColor`](https://gmodwiki.com/Global.HSVToColor) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/HSVToColor.lua)
- [x] [`Global.ipairs`](https://gmodwiki.com/Global.ipairs) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/ipairs.lua)
- [x] [`Global.isangle`](https://gmodwiki.com/Global.isangle) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/isangle.lua)
- [x] [`Global.isbool`](https://gmodwiki.com/Global.isbool) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/isbool.lua)
- [x] [`Global.IsColor`](https://gmodwiki.com/Global.IsColor) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/IsColor.lua)
- [x] [`Global.isvector`](https://gmodwiki.com/Global.isvector) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/isvector.lua)
- [x] [`Global.next`](https://gmodwiki.com/Global.next) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/next.lua)
- [x] [`Global.pairs`](https://gmodwiki.com/Global.pairs) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/pairs.lua)
- [x] [`Global.pcall`](https://gmodwiki.com/Global.pcall) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/pcall.lua) · 🐛 known bug
- [x] [`Global.rawequal`](https://gmodwiki.com/Global.rawequal) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/rawequal.lua)
- [x] [`Global.rawget`](https://gmodwiki.com/Global.rawget) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/rawget.lua)
- [x] [`Global.rawset`](https://gmodwiki.com/Global.rawset) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/rawset.lua)
- [x] [`Global.select`](https://gmodwiki.com/Global.select) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/select.lua)
- [x] [`Global.setfenv`](https://gmodwiki.com/Global.setfenv) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/setfenv.lua)
- [x] [`Global.tobool`](https://gmodwiki.com/Global.tobool) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/tobool.lua)
- [x] [`Global.tonumber`](https://gmodwiki.com/Global.tonumber) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/tonumber.lua)
- [x] [`Global.tostring`](https://gmodwiki.com/Global.tostring) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/tostring.lua)
- [x] [`Global.type`](https://gmodwiki.com/Global.type) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/type.lua)
- [x] [`Global.unpack`](https://gmodwiki.com/Global.unpack) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/unpack.lua)
- [x] [`Global.Vector`](https://gmodwiki.com/Global.Vector) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/Vector.lua)
- [x] [`Global.VectorRand`](https://gmodwiki.com/Global.VectorRand) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/VectorRand.lua)
- [x] [`Global.xpcall`](https://gmodwiki.com/Global.xpcall) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/globals/xpcall.lua) · 🐛 known bug

</details>

</details>

## Libraries

| Group | Progress | Left | Difficulty |
|---|---|--:|---|
| [string](#libraries-string) | `██████████` 100% | 0 | ✅ |
| [file](#libraries-file) | `██████████` 100% | 0 | ✅ |
| [bit](#libraries-bit) | `██████████` 100% | 0 | ✅ |
| [coroutine](#libraries-coroutine) | `██████████` 100% | 0 | ✅ |
| [gmod](#libraries-gmod) | `██████████` 100% | 0 | ✅ |
| [debug](#libraries-debug) | `█░░░░░░░░░` 12% | 15 | 🟢 Easy |
| [math](#libraries-math) | `█░░░░░░░░░` 4% | 55 | 🔵 Very Easy |
| [util](#libraries-util) | `█░░░░░░░░░` 3% | 77 | 🟡 Medium |
| [net](#libraries-net) | `░░░░░░░░░░` 0% | 51 | 🟡 Medium |
| [table](#libraries-table) | `░░░░░░░░░░` 0% | 46 | 🔵 Very Easy |
| [game](#libraries-game) | `░░░░░░░░░░` 0% | 40 | 🟡 Medium |
| [duplicator](#libraries-duplicator) | `░░░░░░░░░░` 0% | 34 | 🟡 Medium |
| [math.ease](#libraries-math.ease) | `░░░░░░░░░░` 0% | 30 | 🔵 Very Easy |
| [constraint](#libraries-constraint) | `░░░░░░░░░░` 0% | 29 | 🟡 Medium |
| [navmesh](#libraries-navmesh) | `░░░░░░░░░░` 0% | 27 | 🔴 Hard |
| [jit](#libraries-jit) | `░░░░░░░░░░` 0% | 21 | 🟡 Medium |
| [team](#libraries-team) | `░░░░░░░░░░` 0% | 20 | 🟢 Easy |
| [ents](#libraries-ents) | `░░░░░░░░░░` 0% | 17 | 🟢 Easy |
| [player_manager](#libraries-player_manager) | `░░░░░░░░░░` 0% | 16 | 🟡 Medium |
| [timer](#libraries-timer) | `░░░░░░░░░░` 0% | 15 | 🟢 Easy |
| [saverestore](#libraries-saverestore) | `░░░░░░░░░░` 0% | 13 | 🔴 Hard |
| [umsg](#libraries-umsg) | `░░░░░░░░░░` 0% | 13 | 🟢 Easy |
| [debugoverlay](#libraries-debugoverlay) | `░░░░░░░░░░` 0% | 12 | 🟢 Easy |
| [drive](#libraries-drive) | `░░░░░░░░░░` 0% | 12 | 🟡 Medium |
| [physenv](#libraries-physenv) | `░░░░░░░░░░` 0% | 12 | 🟢 Easy |
| [player](#libraries-player) | `░░░░░░░░░░` 0% | 12 | 🟡 Medium |
| [scripted_ents](#libraries-scripted_ents) | `░░░░░░░░░░` 0% | 10 | 🟢 Easy |
| [sql](#libraries-sql) | `░░░░░░░░░░` 0% | 10 | 🟢 Easy |
| [engine](#libraries-engine) | `░░░░░░░░░░` 0% | 9 | 🟢 Easy |
| [list](#libraries-list) | `░░░░░░░░░░` 0% | 9 | 🔵 Very Easy |
| [system](#libraries-system) | `░░░░░░░░░░` 0% | 9 | 🔵 Very Easy |
| [undo](#libraries-undo) | `░░░░░░░░░░` 0% | 9 | 🟡 Medium |
| [numpad](#libraries-numpad) | `░░░░░░░░░░` 0% | 8 | 🟡 Medium |
| [sound](#libraries-sound) | `░░░░░░░░░░` 0% | 8 | 🟢 Easy |
| [utf8](#libraries-utf8) | `░░░░░░░░░░` 0% | 8 | 🔵 Very Easy |
| [cleanup](#libraries-cleanup) | `░░░░░░░░░░` 0% | 7 | 🟡 Medium |
| [cvars](#libraries-cvars) | `░░░░░░░░░░` 0% | 7 | 🟢 Easy |
| [ai](#libraries-ai) | `░░░░░░░░░░` 0% | 6 | 🟡 Medium |
| [properties](#libraries-properties) | `░░░░░░░░░░` 0% | 6 | 🟢 Easy |
| [weapons](#libraries-weapons) | `░░░░░░░░░░` 0% | 6 | 🟢 Easy |
| [concommand](#libraries-concommand) | `░░░░░░░░░░` 0% | 5 | 🟢 Easy |
| [gmsave](#libraries-gmsave) | `░░░░░░░░░░` 0% | 5 | 🟡 Medium |
| [hook](#libraries-hook) | `░░░░░░░░░░` 0% | 5 | 🔵 Very Easy |
| [motionsensor](#libraries-motionsensor) | `░░░░░░░░░░` 0% | 5 | 🟢 Easy |
| [cookie](#libraries-cookie) | `░░░░░░░░░░` 0% | 4 | 🔵 Very Easy |
| [os](#libraries-os) | `░░░░░░░░░░` 0% | 4 | 🔵 Very Easy |
| [effects](#libraries-effects) | `░░░░░░░░░░` 0% | 3 | 🟢 Easy |
| [gamemode](#libraries-gamemode) | `░░░░░░░░░░` 0% | 3 | 🟢 Easy |
| [resource](#libraries-resource) | `░░░░░░░░░░` 0% | 3 | 🟢 Easy |
| [usermessage](#libraries-usermessage) | `░░░░░░░░░░` 0% | 3 | 🟡 Medium |
| [baseclass](#libraries-baseclass) | `░░░░░░░░░░` 0% | 2 | 🔵 Very Easy |
| [construct](#libraries-construct) | `░░░░░░░░░░` 0% | 2 | 🟡 Medium |
| [http](#libraries-http) | `░░░░░░░░░░` 0% | 2 | 🟡 Medium |
| [package](#libraries-package) | `░░░░░░░░░░` 0% | 2 | 🔵 Very Easy |
| [steamworks](#libraries-steamworks) | `░░░░░░░░░░` 0% | 2 | 🟡 Medium |
| [ai_schedule](#libraries-ai_schedule) | `░░░░░░░░░░` 0% | 1 | 🔵 Very Easy |
| [ai_task](#libraries-ai_task) | `░░░░░░░░░░` 0% | 1 | 🔵 Very Easy |
| [gameevent](#libraries-gameevent) | `░░░░░░░░░░` 0% | 1 | 🟢 Easy |
| [hammer](#libraries-hammer) | `░░░░░░░░░░` 0% | 1 | 🟢 Easy |
| [widgets](#libraries-widgets) | `░░░░░░░░░░` 0% | 1 | 🟡 Medium |

<details id="libraries-string">
<summary><b>string</b> · 47/47 · 100% · ✅</summary>

- [x] [`string.byte`](https://gmodwiki.com/string.byte) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/byte.lua)
- [x] [`string.CardinalToOrdinal`](https://gmodwiki.com/string.CardinalToOrdinal) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/CardinalToOrdinal.lua)
- [x] [`string.char`](https://gmodwiki.com/string.char) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/char.lua)
- [x] [`string.Comma`](https://gmodwiki.com/string.Comma) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/Comma.lua)
- [x] [`string.dump`](https://gmodwiki.com/string.dump) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/dump.lua)
- [x] [`string.EndsWith`](https://gmodwiki.com/string.EndsWith) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/EndsWith.lua)
- [x] [`string.Explode`](https://gmodwiki.com/string.Explode) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/Explode.lua)
- [x] [`string.find`](https://gmodwiki.com/string.find) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/find.lua)
- [x] [`string.format`](https://gmodwiki.com/string.format) · [tests](https://github.com/CFC-Servers/gmod_tests/tree/main/lua/tests/gmod/unit/libraries/string/format)
- [x] [`string.FormattedTime`](https://gmodwiki.com/string.FormattedTime) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/FormattedTime.lua)
- [x] [`string.FromColor`](https://gmodwiki.com/string.FromColor) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/FromColor.lua)
- [x] [`string.GetChar`](https://gmodwiki.com/string.GetChar) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/GetChar.lua) · ⚠️ deprecated
- [x] [`string.GetExtensionFromFilename`](https://gmodwiki.com/string.GetExtensionFromFilename) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/GetExtensionFromFilename.lua)
- [x] [`string.GetFileFromFilename`](https://gmodwiki.com/string.GetFileFromFilename) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/GetFileFromFilename.lua)
- [x] [`string.GetPathFromFilename`](https://gmodwiki.com/string.GetPathFromFilename) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/GetPathFromFilename.lua)
- [x] [`string.gfind`](https://gmodwiki.com/string.gfind) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/gfind.lua) · ⚠️ deprecated
- [x] [`string.gmatch`](https://gmodwiki.com/string.gmatch) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/gmatch.lua)
- [x] [`string.gsub`](https://gmodwiki.com/string.gsub) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/gsub.lua)
- [x] [`string.Implode`](https://gmodwiki.com/string.Implode) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/Implode.lua) · ⚠️ deprecated
- [x] [`string.Interpolate`](https://gmodwiki.com/string.Interpolate) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/Interpolate.lua)
- [x] [`string.JavascriptSafe`](https://gmodwiki.com/string.JavascriptSafe) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/JavascriptSafe.lua)
- [x] [`string.Left`](https://gmodwiki.com/string.Left) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/Left.lua)
- [x] [`string.len`](https://gmodwiki.com/string.len) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/len.lua)
- [x] [`string.lower`](https://gmodwiki.com/string.lower) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/lower.lua)
- [x] [`string.match`](https://gmodwiki.com/string.match) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/match.lua)
- [x] [`string.NiceName`](https://gmodwiki.com/string.NiceName) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/NiceName.lua)
- [x] [`string.NiceSize`](https://gmodwiki.com/string.NiceSize) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/NiceSize.lua)
- [x] [`string.NiceTime`](https://gmodwiki.com/string.NiceTime) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/NiceTime.lua)
- [x] [`string.PatternSafe`](https://gmodwiki.com/string.PatternSafe) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/PatternSafe.lua)
- [x] [`string.rep`](https://gmodwiki.com/string.rep) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/rep.lua)
- [x] [`string.Replace`](https://gmodwiki.com/string.Replace) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/Replace.lua)
- [x] [`string.reverse`](https://gmodwiki.com/string.reverse) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/reverse.lua)
- [x] [`string.Right`](https://gmodwiki.com/string.Right) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/Right.lua)
- [x] [`string.SetChar`](https://gmodwiki.com/string.SetChar) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/SetChar.lua)
- [x] [`string.Split`](https://gmodwiki.com/string.Split) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/Split.lua)
- [x] [`string.StartsWith`](https://gmodwiki.com/string.StartsWith) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/StartsWith.lua)
- [x] [`string.StartWith`](https://gmodwiki.com/string.StartWith) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/StartWith.lua) · ⚠️ deprecated
- [x] [`string.StripExtension`](https://gmodwiki.com/string.StripExtension) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/StripExtension.lua)
- [x] [`string.sub`](https://gmodwiki.com/string.sub) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/sub.lua)
- [x] [`string.ToColor`](https://gmodwiki.com/string.ToColor) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/ToColor.lua)
- [x] [`string.ToMinutesSeconds`](https://gmodwiki.com/string.ToMinutesSeconds) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/ToMinutesSeconds.lua)
- [x] [`string.ToMinutesSecondsMilliseconds`](https://gmodwiki.com/string.ToMinutesSecondsMilliseconds) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/ToMinutesSecondsMilliseconds.lua)
- [x] [`string.ToTable`](https://gmodwiki.com/string.ToTable) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/ToTable.lua)
- [x] [`string.Trim`](https://gmodwiki.com/string.Trim) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/Trim.lua)
- [x] [`string.TrimLeft`](https://gmodwiki.com/string.TrimLeft) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/TrimLeft.lua)
- [x] [`string.TrimRight`](https://gmodwiki.com/string.TrimRight) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/TrimRight.lua)
- [x] [`string.upper`](https://gmodwiki.com/string.upper) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/string/upper.lua)

</details>

<details id="libraries-file">
<summary><b>file</b> · 13/13 · 100% · ✅</summary>

- [x] [`file.Append`](https://gmodwiki.com/file.Append) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/file/Append.lua)
- [x] [`file.AsyncRead`](https://gmodwiki.com/file.AsyncRead) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/file/AsyncRead.lua)
- [x] [`file.CreateDir`](https://gmodwiki.com/file.CreateDir) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/file/CreateDir.lua)
- [x] [`file.Delete`](https://gmodwiki.com/file.Delete) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/file/Delete.lua)
- [x] [`file.Exists`](https://gmodwiki.com/file.Exists) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/file/Exists.lua)
- [x] [`file.Find`](https://gmodwiki.com/file.Find) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/file/Find.lua)
- [x] [`file.IsDir`](https://gmodwiki.com/file.IsDir) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/file/IsDir.lua)
- [x] [`file.Open`](https://gmodwiki.com/file.Open) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/file/Open.lua)
- [x] [`file.Read`](https://gmodwiki.com/file.Read) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/file/Read.lua)
- [x] [`file.Rename`](https://gmodwiki.com/file.Rename) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/file/Rename.lua)
- [x] [`file.Size`](https://gmodwiki.com/file.Size) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/file/Size.lua)
- [x] [`file.Time`](https://gmodwiki.com/file.Time) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/file/Time.lua)
- [x] [`file.Write`](https://gmodwiki.com/file.Write) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/file/Write.lua)

</details>

<details id="libraries-bit">
<summary><b>bit</b> · 12/12 · 100% · ✅</summary>

- [x] [`bit.arshift`](https://gmodwiki.com/bit.arshift) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/bit/arshift.lua)
- [x] [`bit.band`](https://gmodwiki.com/bit.band) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/bit/band.lua)
- [x] [`bit.bnot`](https://gmodwiki.com/bit.bnot) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/bit/bnot.lua)
- [x] [`bit.bor`](https://gmodwiki.com/bit.bor) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/bit/bor.lua)
- [x] [`bit.bswap`](https://gmodwiki.com/bit.bswap) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/bit/bswap.lua)
- [x] [`bit.bxor`](https://gmodwiki.com/bit.bxor) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/bit/bxor.lua)
- [x] [`bit.lshift`](https://gmodwiki.com/bit.lshift) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/bit/lshift.lua)
- [x] [`bit.rol`](https://gmodwiki.com/bit.rol) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/bit/rol.lua)
- [x] [`bit.ror`](https://gmodwiki.com/bit.ror) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/bit/ror.lua)
- [x] [`bit.rshift`](https://gmodwiki.com/bit.rshift) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/bit/rshift.lua)
- [x] [`bit.tobit`](https://gmodwiki.com/bit.tobit) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/bit/tobit.lua)
- [x] [`bit.tohex`](https://gmodwiki.com/bit.tohex) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/bit/tohex.lua)

</details>

<details id="libraries-coroutine">
<summary><b>coroutine</b> · 8/8 · 100% · ✅</summary>

- [x] [`coroutine.create`](https://gmodwiki.com/coroutine.create) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/coroutine/create.lua)
- [x] [`coroutine.isyieldable`](https://gmodwiki.com/coroutine.isyieldable) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/coroutine/isyieldable.lua)
- [x] [`coroutine.resume`](https://gmodwiki.com/coroutine.resume) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/coroutine/resume.lua)
- [x] [`coroutine.running`](https://gmodwiki.com/coroutine.running) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/coroutine/running.lua)
- [x] [`coroutine.status`](https://gmodwiki.com/coroutine.status) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/coroutine/status.lua)
- [x] [`coroutine.wait`](https://gmodwiki.com/coroutine.wait) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/coroutine/wait.lua)
- [x] [`coroutine.wrap`](https://gmodwiki.com/coroutine.wrap) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/coroutine/wrap.lua)
- [x] [`coroutine.yield`](https://gmodwiki.com/coroutine.yield) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/coroutine/yield.lua)

</details>

<details id="libraries-gmod">
<summary><b>gmod</b> · 1/1 · 100% · ✅</summary>

- [x] [`gmod.GetGamemode`](https://gmodwiki.com/gmod.GetGamemode) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/gmod/GetGamemode.lua)

</details>

<details id="libraries-debug">
<summary><b>debug</b> · 2/17 · 12% · 🟢 Easy</summary>

- [ ] [`debug.debug`](https://gmodwiki.com/debug.debug) · ⚠️ deprecated
- [ ] [`debug.gethook`](https://gmodwiki.com/debug.gethook) · ⚠️ deprecated
- [ ] [`debug.getinfo`](https://gmodwiki.com/debug.getinfo)
- [ ] [`debug.getlocal`](https://gmodwiki.com/debug.getlocal) · ⚠️ deprecated
- [ ] [`debug.getmetatable`](https://gmodwiki.com/debug.getmetatable) · ⚠️ deprecated
- [ ] [`debug.getregistry`](https://gmodwiki.com/debug.getregistry) · ⚠️ deprecated
- [ ] [`debug.getupvalue`](https://gmodwiki.com/debug.getupvalue) · ⚠️ deprecated
- [ ] [`debug.sethook`](https://gmodwiki.com/debug.sethook) · ⚠️ deprecated
- [ ] [`debug.setlocal`](https://gmodwiki.com/debug.setlocal) · 🪦 removed
- [ ] [`debug.setmetatable`](https://gmodwiki.com/debug.setmetatable) · ⚠️ deprecated
- [ ] [`debug.setupvalue`](https://gmodwiki.com/debug.setupvalue) · 🪦 removed
- [ ] [`debug.Trace`](https://gmodwiki.com/debug.Trace)
- [ ] [`debug.traceback`](https://gmodwiki.com/debug.traceback) · ⚠️ deprecated
- [ ] [`debug.upvalueid`](https://gmodwiki.com/debug.upvalueid) · 🪦 removed
- [ ] [`debug.upvaluejoin`](https://gmodwiki.com/debug.upvaluejoin) · 🪦 removed

<details>
<summary>✅ 2 tested</summary>

- [x] [`debug.getfenv`](https://gmodwiki.com/debug.getfenv) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/debug/getfenv.lua) · ⚠️ deprecated
- [x] [`debug.setfenv`](https://gmodwiki.com/debug.setfenv) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/debug/setfenv.lua) · ⚠️ deprecated

</details>

</details>

<details id="libraries-math">
<summary><b>math</b> · 2/57 · 4% · 🔵 Very Easy</summary>

- [ ] [`math.acos`](https://gmodwiki.com/math.acos)
- [ ] [`math.AngleDifference`](https://gmodwiki.com/math.AngleDifference)
- [ ] [`math.Approach`](https://gmodwiki.com/math.Approach)
- [ ] [`math.ApproachAngle`](https://gmodwiki.com/math.ApproachAngle)
- [ ] [`math.asin`](https://gmodwiki.com/math.asin)
- [ ] [`math.atan`](https://gmodwiki.com/math.atan)
- [ ] [`math.atan2`](https://gmodwiki.com/math.atan2)
- [ ] [`math.BinToInt`](https://gmodwiki.com/math.BinToInt)
- [ ] [`math.BSplinePoint`](https://gmodwiki.com/math.BSplinePoint)
- [ ] [`math.calcBSplineN`](https://gmodwiki.com/math.calcBSplineN) · 🔒 internal · 🐛 known bug
- [ ] [`math.ceil`](https://gmodwiki.com/math.ceil)
- [ ] [`math.CHSpline`](https://gmodwiki.com/math.CHSpline)
- [ ] [`math.Clamp`](https://gmodwiki.com/math.Clamp)
- [ ] [`math.cos`](https://gmodwiki.com/math.cos)
- [ ] [`math.cosh`](https://gmodwiki.com/math.cosh)
- [ ] [`math.CubicBezier`](https://gmodwiki.com/math.CubicBezier)
- [ ] [`math.deg`](https://gmodwiki.com/math.deg)
- [ ] [`math.Dist`](https://gmodwiki.com/math.Dist) · ⚠️ deprecated
- [ ] [`math.Distance`](https://gmodwiki.com/math.Distance)
- [ ] [`math.DistanceSqr`](https://gmodwiki.com/math.DistanceSqr)
- [ ] [`math.EaseInOut`](https://gmodwiki.com/math.EaseInOut)
- [ ] [`math.exp`](https://gmodwiki.com/math.exp)
- [ ] [`math.Factorial`](https://gmodwiki.com/math.Factorial)
- [ ] [`math.floor`](https://gmodwiki.com/math.floor)
- [ ] [`math.fmod`](https://gmodwiki.com/math.fmod)
- [ ] [`math.frexp`](https://gmodwiki.com/math.frexp)
- [ ] [`math.IntToBin`](https://gmodwiki.com/math.IntToBin)
- [ ] [`math.IsNearlyEqual`](https://gmodwiki.com/math.IsNearlyEqual)
- [ ] [`math.ldexp`](https://gmodwiki.com/math.ldexp)
- [ ] [`math.log`](https://gmodwiki.com/math.log)
- [ ] [`math.log10`](https://gmodwiki.com/math.log10)
- [ ] [`math.max`](https://gmodwiki.com/math.max)
- [ ] [`math.min`](https://gmodwiki.com/math.min)
- [ ] [`math.mod`](https://gmodwiki.com/math.mod) · ⚠️ deprecated
- [ ] [`math.modf`](https://gmodwiki.com/math.modf)
- [ ] [`math.NormalizeAngle`](https://gmodwiki.com/math.NormalizeAngle)
- [ ] [`math.pi`](https://gmodwiki.com/math.pi)
- [ ] [`math.pow`](https://gmodwiki.com/math.pow)
- [ ] [`math.QuadraticBezier`](https://gmodwiki.com/math.QuadraticBezier)
- [ ] [`math.rad`](https://gmodwiki.com/math.rad)
- [ ] [`math.Rand`](https://gmodwiki.com/math.Rand)
- [ ] [`math.random`](https://gmodwiki.com/math.random)
- [ ] [`math.randomseed`](https://gmodwiki.com/math.randomseed)
- [ ] [`math.Remap`](https://gmodwiki.com/math.Remap)
- [ ] [`math.Round`](https://gmodwiki.com/math.Round)
- [ ] [`math.Sign`](https://gmodwiki.com/math.Sign)
- [ ] [`math.sin`](https://gmodwiki.com/math.sin)
- [ ] [`math.sinh`](https://gmodwiki.com/math.sinh)
- [ ] [`math.SnapTo`](https://gmodwiki.com/math.SnapTo)
- [ ] [`math.sqrt`](https://gmodwiki.com/math.sqrt)
- [ ] [`math.tan`](https://gmodwiki.com/math.tan)
- [ ] [`math.tanh`](https://gmodwiki.com/math.tanh)
- [ ] [`math.tau`](https://gmodwiki.com/math.tau)
- [ ] [`math.TimeFraction`](https://gmodwiki.com/math.TimeFraction)
- [ ] [`math.Truncate`](https://gmodwiki.com/math.Truncate)

<details>
<summary>✅ 2 tested</summary>

- [x] [`math.abs`](https://gmodwiki.com/math.abs) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/math/abs.lua)
- [x] [`math.huge`](https://gmodwiki.com/math.huge) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/math/huge.lua)

</details>

</details>

<details id="libraries-util">
<summary><b>util</b> · 2/79 · 3% · 🟡 Medium</summary>

- [ ] [`util.AddNetworkString`](https://gmodwiki.com/util.AddNetworkString)
- [ ] [`util.AimVector`](https://gmodwiki.com/util.AimVector)
- [ ] [`util.Base64Decode`](https://gmodwiki.com/util.Base64Decode)
- [ ] [`util.Base64Encode`](https://gmodwiki.com/util.Base64Encode)
- [ ] [`util.Compress`](https://gmodwiki.com/util.Compress)
- [ ] [`util.CRC`](https://gmodwiki.com/util.CRC)
- [ ] [`util.DateStamp`](https://gmodwiki.com/util.DateStamp)
- [ ] [`util.Decal`](https://gmodwiki.com/util.Decal)
- [ ] [`util.DecalMaterial`](https://gmodwiki.com/util.DecalMaterial)
- [ ] [`util.Decompress`](https://gmodwiki.com/util.Decompress)
- [ ] [`util.DistanceToLine`](https://gmodwiki.com/util.DistanceToLine)
- [ ] [`util.Effect`](https://gmodwiki.com/util.Effect)
- [ ] [`util.GetActivityIDByName`](https://gmodwiki.com/util.GetActivityIDByName)
- [ ] [`util.GetActivityNameByID`](https://gmodwiki.com/util.GetActivityNameByID)
- [ ] [`util.GetAnimEventIDByName`](https://gmodwiki.com/util.GetAnimEventIDByName)
- [ ] [`util.GetAnimEventNameByID`](https://gmodwiki.com/util.GetAnimEventNameByID)
- [ ] [`util.GetModelInfo`](https://gmodwiki.com/util.GetModelInfo)
- [ ] [`util.GetModelMeshes`](https://gmodwiki.com/util.GetModelMeshes)
- [ ] [`util.GetPData`](https://gmodwiki.com/util.GetPData)
- [ ] [`util.GetPlayerTrace`](https://gmodwiki.com/util.GetPlayerTrace)
- [ ] [`util.GetSurfaceData`](https://gmodwiki.com/util.GetSurfaceData)
- [ ] [`util.GetSurfaceIndex`](https://gmodwiki.com/util.GetSurfaceIndex)
- [ ] [`util.GetSurfacePropName`](https://gmodwiki.com/util.GetSurfacePropName)
- [ ] [`util.GetUserGroups`](https://gmodwiki.com/util.GetUserGroups)
- [ ] [`util.IntersectRayWithOBB`](https://gmodwiki.com/util.IntersectRayWithOBB)
- [ ] [`util.IntersectRayWithPlane`](https://gmodwiki.com/util.IntersectRayWithPlane)
- [ ] [`util.IntersectRayWithSphere`](https://gmodwiki.com/util.IntersectRayWithSphere)
- [ ] [`util.IntersectRayWithTriangle`](https://gmodwiki.com/util.IntersectRayWithTriangle)
- [ ] [`util.IsBinaryModuleInstalled`](https://gmodwiki.com/util.IsBinaryModuleInstalled)
- [ ] [`util.IsBoxIntersectingBox`](https://gmodwiki.com/util.IsBoxIntersectingBox)
- [ ] [`util.IsBoxIntersectingSphere`](https://gmodwiki.com/util.IsBoxIntersectingSphere)
- [ ] [`util.IsInWorld`](https://gmodwiki.com/util.IsInWorld)
- [ ] [`util.IsModelLoaded`](https://gmodwiki.com/util.IsModelLoaded)
- [ ] [`util.IsOBBIntersectingOBB`](https://gmodwiki.com/util.IsOBBIntersectingOBB)
- [ ] [`util.IsPointInCone`](https://gmodwiki.com/util.IsPointInCone)
- [ ] [`util.IsRayIntersectingRay`](https://gmodwiki.com/util.IsRayIntersectingRay)
- [ ] [`util.IsSphereIntersectingCone`](https://gmodwiki.com/util.IsSphereIntersectingCone)
- [ ] [`util.IsSphereIntersectingSphere`](https://gmodwiki.com/util.IsSphereIntersectingSphere)
- [ ] [`util.IsValidModel`](https://gmodwiki.com/util.IsValidModel)
- [ ] [`util.IsValidPhysicsObject`](https://gmodwiki.com/util.IsValidPhysicsObject)
- [ ] [`util.IsValidProp`](https://gmodwiki.com/util.IsValidProp)
- [ ] [`util.IsValidRagdoll`](https://gmodwiki.com/util.IsValidRagdoll)
- [ ] [`util.JSONToTable`](https://gmodwiki.com/util.JSONToTable) · 🐛 known bug
- [ ] [`util.KeyValuesToTable`](https://gmodwiki.com/util.KeyValuesToTable)
- [ ] [`util.KeyValuesToTablePreserveOrder`](https://gmodwiki.com/util.KeyValuesToTablePreserveOrder)
- [ ] [`util.LocalToWorld`](https://gmodwiki.com/util.LocalToWorld)
- [ ] [`util.MD5`](https://gmodwiki.com/util.MD5)
- [ ] [`util.NetworkIDToString`](https://gmodwiki.com/util.NetworkIDToString)
- [ ] [`util.NetworkStringToID`](https://gmodwiki.com/util.NetworkStringToID)
- [ ] [`util.NiceFloat`](https://gmodwiki.com/util.NiceFloat)
- [ ] [`util.ParticleTracer`](https://gmodwiki.com/util.ParticleTracer)
- [ ] [`util.ParticleTracerEx`](https://gmodwiki.com/util.ParticleTracerEx)
- [ ] [`util.PointContents`](https://gmodwiki.com/util.PointContents)
- [ ] [`util.PrecacheModel`](https://gmodwiki.com/util.PrecacheModel)
- [ ] [`util.PrecacheSound`](https://gmodwiki.com/util.PrecacheSound) · 🐛 known bug
- [ ] [`util.QuickTrace`](https://gmodwiki.com/util.QuickTrace)
- [ ] [`util.RemovePData`](https://gmodwiki.com/util.RemovePData)
- [ ] [`util.ScreenShake`](https://gmodwiki.com/util.ScreenShake)
- [ ] [`util.SetPData`](https://gmodwiki.com/util.SetPData)
- [ ] [`util.SHA1`](https://gmodwiki.com/util.SHA1)
- [ ] [`util.SHA256`](https://gmodwiki.com/util.SHA256)
- [ ] [`util.SharedRandom`](https://gmodwiki.com/util.SharedRandom)
- [ ] [`util.SpriteTrail`](https://gmodwiki.com/util.SpriteTrail)
- [ ] [`util.Stack`](https://gmodwiki.com/util.Stack)
- [ ] [`util.SteamIDFrom64`](https://gmodwiki.com/util.SteamIDFrom64)
- [ ] [`util.SteamIDTo64`](https://gmodwiki.com/util.SteamIDTo64)
- [ ] [`util.StringToType`](https://gmodwiki.com/util.StringToType)
- [ ] [`util.TableToJSON`](https://gmodwiki.com/util.TableToJSON)
- [ ] [`util.TableToKeyValues`](https://gmodwiki.com/util.TableToKeyValues)
- [ ] [`util.Timer`](https://gmodwiki.com/util.Timer)
- [ ] [`util.TimerCycle`](https://gmodwiki.com/util.TimerCycle)
- [ ] [`util.tobool`](https://gmodwiki.com/util.tobool) · ⚠️ deprecated
- [ ] [`util.TraceEntity`](https://gmodwiki.com/util.TraceEntity)
- [ ] [`util.TraceEntityHull`](https://gmodwiki.com/util.TraceEntityHull)
- [ ] [`util.TraceHull`](https://gmodwiki.com/util.TraceHull)
- [ ] [`util.TraceLine`](https://gmodwiki.com/util.TraceLine)
- [ ] [`util.TypeToString`](https://gmodwiki.com/util.TypeToString)

<details>
<summary>✅ 2 tested</summary>

- [x] [`util.BlastDamage`](https://gmodwiki.com/util.BlastDamage) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/util/BlastDamage.lua)
- [x] [`util.BlastDamageInfo`](https://gmodwiki.com/util.BlastDamageInfo) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/libraries/util/BlastDamageInfo.lua)

</details>

</details>

<details id="libraries-net">
<summary><b>net</b> · 0/51 · 0% · 🟡 Medium</summary>

- [ ] [`net.Abort`](https://gmodwiki.com/net.Abort)
- [ ] [`net.Broadcast`](https://gmodwiki.com/net.Broadcast)
- [ ] [`net.BytesLeft`](https://gmodwiki.com/net.BytesLeft)
- [ ] [`net.BytesWritten`](https://gmodwiki.com/net.BytesWritten)
- [ ] [`net.Incoming`](https://gmodwiki.com/net.Incoming) · 🔒 internal
- [ ] [`net.ReadAngle`](https://gmodwiki.com/net.ReadAngle)
- [ ] [`net.ReadBit`](https://gmodwiki.com/net.ReadBit)
- [ ] [`net.ReadBool`](https://gmodwiki.com/net.ReadBool)
- [ ] [`net.ReadColor`](https://gmodwiki.com/net.ReadColor)
- [ ] [`net.ReadData`](https://gmodwiki.com/net.ReadData)
- [ ] [`net.ReadDouble`](https://gmodwiki.com/net.ReadDouble)
- [ ] [`net.ReadEntity`](https://gmodwiki.com/net.ReadEntity)
- [ ] [`net.ReadFloat`](https://gmodwiki.com/net.ReadFloat)
- [ ] [`net.ReadHeader`](https://gmodwiki.com/net.ReadHeader) · 🔒 internal
- [ ] [`net.ReadInt`](https://gmodwiki.com/net.ReadInt)
- [ ] [`net.ReadMatrix`](https://gmodwiki.com/net.ReadMatrix)
- [ ] [`net.ReadNormal`](https://gmodwiki.com/net.ReadNormal)
- [ ] [`net.ReadPlayer`](https://gmodwiki.com/net.ReadPlayer)
- [ ] [`net.ReadString`](https://gmodwiki.com/net.ReadString)
- [ ] [`net.ReadTable`](https://gmodwiki.com/net.ReadTable)
- [ ] [`net.ReadType`](https://gmodwiki.com/net.ReadType) · 🔒 internal
- [ ] [`net.ReadUInt`](https://gmodwiki.com/net.ReadUInt)
- [ ] [`net.ReadUInt64`](https://gmodwiki.com/net.ReadUInt64)
- [ ] [`net.ReadVars`](https://gmodwiki.com/net.ReadVars) · 🔒 internal
- [ ] [`net.ReadVector`](https://gmodwiki.com/net.ReadVector)
- [ ] [`net.Receive`](https://gmodwiki.com/net.Receive)
- [ ] [`net.Receivers`](https://gmodwiki.com/net.Receivers) · 🔒 internal
- [ ] [`net.Send`](https://gmodwiki.com/net.Send)
- [ ] [`net.SendOmit`](https://gmodwiki.com/net.SendOmit)
- [ ] [`net.SendPAS`](https://gmodwiki.com/net.SendPAS)
- [ ] [`net.SendPVS`](https://gmodwiki.com/net.SendPVS)
- [ ] [`net.Start`](https://gmodwiki.com/net.Start)
- [ ] [`net.WriteAngle`](https://gmodwiki.com/net.WriteAngle)
- [ ] [`net.WriteBit`](https://gmodwiki.com/net.WriteBit)
- [ ] [`net.WriteBool`](https://gmodwiki.com/net.WriteBool)
- [ ] [`net.WriteColor`](https://gmodwiki.com/net.WriteColor)
- [ ] [`net.WriteData`](https://gmodwiki.com/net.WriteData)
- [ ] [`net.WriteDouble`](https://gmodwiki.com/net.WriteDouble)
- [ ] [`net.WriteEntity`](https://gmodwiki.com/net.WriteEntity)
- [ ] [`net.WriteFloat`](https://gmodwiki.com/net.WriteFloat)
- [ ] [`net.WriteInt`](https://gmodwiki.com/net.WriteInt)
- [ ] [`net.WriteMatrix`](https://gmodwiki.com/net.WriteMatrix)
- [ ] [`net.WriteNormal`](https://gmodwiki.com/net.WriteNormal)
- [ ] [`net.WritePlayer`](https://gmodwiki.com/net.WritePlayer)
- [ ] [`net.WriteString`](https://gmodwiki.com/net.WriteString)
- [ ] [`net.WriteTable`](https://gmodwiki.com/net.WriteTable)
- [ ] [`net.WriteType`](https://gmodwiki.com/net.WriteType) · 🔒 internal
- [ ] [`net.WriteUInt`](https://gmodwiki.com/net.WriteUInt)
- [ ] [`net.WriteUInt64`](https://gmodwiki.com/net.WriteUInt64)
- [ ] [`net.WriteVars`](https://gmodwiki.com/net.WriteVars) · 🔒 internal
- [ ] [`net.WriteVector`](https://gmodwiki.com/net.WriteVector)

</details>

<details id="libraries-table">
<summary><b>table</b> · 0/46 · 0% · 🔵 Very Easy</summary>

- [ ] [`table.Add`](https://gmodwiki.com/table.Add)
- [ ] [`table.ClearKeys`](https://gmodwiki.com/table.ClearKeys)
- [ ] [`table.CollapseKeyValue`](https://gmodwiki.com/table.CollapseKeyValue)
- [ ] [`table.concat`](https://gmodwiki.com/table.concat)
- [ ] [`table.Copy`](https://gmodwiki.com/table.Copy) · 🔒 internal
- [ ] [`table.CopyFromTo`](https://gmodwiki.com/table.CopyFromTo)
- [ ] [`table.Count`](https://gmodwiki.com/table.Count)
- [ ] [`table.DeSanitise`](https://gmodwiki.com/table.DeSanitise)
- [ ] [`table.Empty`](https://gmodwiki.com/table.Empty)
- [ ] [`table.FindNext`](https://gmodwiki.com/table.FindNext) · ⚠️ deprecated
- [ ] [`table.FindPrev`](https://gmodwiki.com/table.FindPrev) · ⚠️ deprecated
- [ ] [`table.Flip`](https://gmodwiki.com/table.Flip)
- [ ] [`table.ForceInsert`](https://gmodwiki.com/table.ForceInsert)
- [ ] [`table.foreach`](https://gmodwiki.com/table.foreach) · ⚠️ deprecated
- [ ] [`table.foreachi`](https://gmodwiki.com/table.foreachi) · ⚠️ deprecated
- [ ] [`table.GetFirstKey`](https://gmodwiki.com/table.GetFirstKey) · ⚠️ deprecated
- [ ] [`table.GetFirstValue`](https://gmodwiki.com/table.GetFirstValue) · ⚠️ deprecated
- [ ] [`table.GetKeys`](https://gmodwiki.com/table.GetKeys)
- [ ] [`table.GetLastKey`](https://gmodwiki.com/table.GetLastKey) · ⚠️ deprecated
- [ ] [`table.GetLastValue`](https://gmodwiki.com/table.GetLastValue) · ⚠️ deprecated
- [ ] [`table.getn`](https://gmodwiki.com/table.getn) · ⚠️ deprecated
- [ ] [`table.GetWinningKey`](https://gmodwiki.com/table.GetWinningKey)
- [ ] [`table.HasValue`](https://gmodwiki.com/table.HasValue)
- [ ] [`table.Inherit`](https://gmodwiki.com/table.Inherit) · 🐛 known bug
- [ ] [`table.insert`](https://gmodwiki.com/table.insert)
- [ ] [`table.IsEmpty`](https://gmodwiki.com/table.IsEmpty)
- [ ] [`table.IsSequential`](https://gmodwiki.com/table.IsSequential)
- [ ] [`table.KeyFromValue`](https://gmodwiki.com/table.KeyFromValue)
- [ ] [`table.KeysFromValue`](https://gmodwiki.com/table.KeysFromValue)
- [ ] [`table.LowerKeyNames`](https://gmodwiki.com/table.LowerKeyNames)
- [ ] [`table.maxn`](https://gmodwiki.com/table.maxn)
- [ ] [`table.MemberValuesFromKey`](https://gmodwiki.com/table.MemberValuesFromKey)
- [ ] [`table.Merge`](https://gmodwiki.com/table.Merge)
- [ ] [`table.move`](https://gmodwiki.com/table.move)
- [ ] [`table.Pack`](https://gmodwiki.com/table.Pack)
- [ ] [`table.Random`](https://gmodwiki.com/table.Random)
- [ ] [`table.remove`](https://gmodwiki.com/table.remove)
- [ ] [`table.RemoveByValue`](https://gmodwiki.com/table.RemoveByValue)
- [ ] [`table.Reverse`](https://gmodwiki.com/table.Reverse)
- [ ] [`table.Sanitise`](https://gmodwiki.com/table.Sanitise)
- [ ] [`table.Shuffle`](https://gmodwiki.com/table.Shuffle)
- [ ] [`table.sort`](https://gmodwiki.com/table.sort)
- [ ] [`table.SortByKey`](https://gmodwiki.com/table.SortByKey)
- [ ] [`table.SortByMember`](https://gmodwiki.com/table.SortByMember)
- [ ] [`table.SortDesc`](https://gmodwiki.com/table.SortDesc)
- [ ] [`table.ToString`](https://gmodwiki.com/table.ToString)

</details>

<details id="libraries-game">
<summary><b>game</b> · 0/40 · 0% · 🟡 Medium</summary>

- [ ] [`game.AddAmmoType`](https://gmodwiki.com/game.AddAmmoType)
- [ ] [`game.AddDecal`](https://gmodwiki.com/game.AddDecal)
- [ ] [`game.AddParticles`](https://gmodwiki.com/game.AddParticles)
- [ ] [`game.BuildAmmoTypes`](https://gmodwiki.com/game.BuildAmmoTypes) · 🔒 internal
- [ ] [`game.CleanUpMap`](https://gmodwiki.com/game.CleanUpMap) · 🐛 known bug
- [ ] [`game.ConsoleCommand`](https://gmodwiki.com/game.ConsoleCommand)
- [ ] [`game.Get3DSkyboxInfo`](https://gmodwiki.com/game.Get3DSkyboxInfo)
- [ ] [`game.GetAmmoDamageType`](https://gmodwiki.com/game.GetAmmoDamageType)
- [ ] [`game.GetAmmoData`](https://gmodwiki.com/game.GetAmmoData)
- [ ] [`game.GetAmmoForce`](https://gmodwiki.com/game.GetAmmoForce)
- [ ] [`game.GetAmmoID`](https://gmodwiki.com/game.GetAmmoID)
- [ ] [`game.GetAmmoMax`](https://gmodwiki.com/game.GetAmmoMax)
- [ ] [`game.GetAmmoName`](https://gmodwiki.com/game.GetAmmoName)
- [ ] [`game.GetAmmoNPCDamage`](https://gmodwiki.com/game.GetAmmoNPCDamage)
- [ ] [`game.GetAmmoPlayerDamage`](https://gmodwiki.com/game.GetAmmoPlayerDamage)
- [ ] [`game.GetAmmoTypes`](https://gmodwiki.com/game.GetAmmoTypes)
- [ ] [`game.GetGlobalCounter`](https://gmodwiki.com/game.GetGlobalCounter)
- [ ] [`game.GetGlobalState`](https://gmodwiki.com/game.GetGlobalState)
- [ ] [`game.GetIPAddress`](https://gmodwiki.com/game.GetIPAddress) · 🐛 known bug
- [ ] [`game.GetMap`](https://gmodwiki.com/game.GetMap)
- [ ] [`game.GetMapChangeCount`](https://gmodwiki.com/game.GetMapChangeCount)
- [ ] [`game.GetMapNext`](https://gmodwiki.com/game.GetMapNext)
- [ ] [`game.GetMapVersion`](https://gmodwiki.com/game.GetMapVersion)
- [ ] [`game.GetSkillLevel`](https://gmodwiki.com/game.GetSkillLevel)
- [ ] [`game.GetTimeScale`](https://gmodwiki.com/game.GetTimeScale)
- [ ] [`game.GetWindSpeed`](https://gmodwiki.com/game.GetWindSpeed)
- [ ] [`game.GetWorld`](https://gmodwiki.com/game.GetWorld)
- [ ] [`game.IsDedicated`](https://gmodwiki.com/game.IsDedicated)
- [ ] [`game.KickID`](https://gmodwiki.com/game.KickID)
- [ ] [`game.LoadNextMap`](https://gmodwiki.com/game.LoadNextMap)
- [ ] [`game.MapLoadType`](https://gmodwiki.com/game.MapLoadType)
- [ ] [`game.MaxPlayers`](https://gmodwiki.com/game.MaxPlayers)
- [ ] [`game.MountGMA`](https://gmodwiki.com/game.MountGMA)
- [ ] [`game.RemoveRagdolls`](https://gmodwiki.com/game.RemoveRagdolls)
- [ ] [`game.SetGlobalCounter`](https://gmodwiki.com/game.SetGlobalCounter)
- [ ] [`game.SetGlobalState`](https://gmodwiki.com/game.SetGlobalState)
- [ ] [`game.SetSkillLevel`](https://gmodwiki.com/game.SetSkillLevel)
- [ ] [`game.SetTimeScale`](https://gmodwiki.com/game.SetTimeScale)
- [ ] [`game.SinglePlayer`](https://gmodwiki.com/game.SinglePlayer)
- [ ] [`game.StartSpot`](https://gmodwiki.com/game.StartSpot)

</details>

<details id="libraries-duplicator">
<summary><b>duplicator</b> · 0/34 · 0% · 🟡 Medium</summary>

- [ ] [`duplicator.Allow`](https://gmodwiki.com/duplicator.Allow)
- [ ] [`duplicator.ApplyBoneModifiers`](https://gmodwiki.com/duplicator.ApplyBoneModifiers)
- [ ] [`duplicator.ApplyEntityModifiers`](https://gmodwiki.com/duplicator.ApplyEntityModifiers)
- [ ] [`duplicator.BoneModifiers`](https://gmodwiki.com/duplicator.BoneModifiers)
- [ ] [`duplicator.ClearEntityModifier`](https://gmodwiki.com/duplicator.ClearEntityModifier)
- [ ] [`duplicator.ConstraintType`](https://gmodwiki.com/duplicator.ConstraintType)
- [ ] [`duplicator.Copy`](https://gmodwiki.com/duplicator.Copy)
- [ ] [`duplicator.CopyEnts`](https://gmodwiki.com/duplicator.CopyEnts)
- [ ] [`duplicator.CopyEntTable`](https://gmodwiki.com/duplicator.CopyEntTable)
- [ ] [`duplicator.CreateConstraintFromTable`](https://gmodwiki.com/duplicator.CreateConstraintFromTable) · 🔒 internal
- [ ] [`duplicator.CreateEntityFromTable`](https://gmodwiki.com/duplicator.CreateEntityFromTable)
- [ ] [`duplicator.Disallow`](https://gmodwiki.com/duplicator.Disallow)
- [ ] [`duplicator.DoBoneManipulator`](https://gmodwiki.com/duplicator.DoBoneManipulator)
- [ ] [`duplicator.DoFlex`](https://gmodwiki.com/duplicator.DoFlex)
- [ ] [`duplicator.DoGeneric`](https://gmodwiki.com/duplicator.DoGeneric)
- [ ] [`duplicator.DoGenericPhysics`](https://gmodwiki.com/duplicator.DoGenericPhysics)
- [ ] [`duplicator.EntityClasses`](https://gmodwiki.com/duplicator.EntityClasses)
- [ ] [`duplicator.EntityModifiers`](https://gmodwiki.com/duplicator.EntityModifiers)
- [ ] [`duplicator.FigureOutRequiredAddons`](https://gmodwiki.com/duplicator.FigureOutRequiredAddons)
- [ ] [`duplicator.FindEntityClass`](https://gmodwiki.com/duplicator.FindEntityClass)
- [ ] [`duplicator.GenericDuplicatorFunction`](https://gmodwiki.com/duplicator.GenericDuplicatorFunction)
- [ ] [`duplicator.GetAllConstrainedEntitiesAndConstraints`](https://gmodwiki.com/duplicator.GetAllConstrainedEntitiesAndConstraints) · 🔒 internal
- [ ] [`duplicator.IsAllowed`](https://gmodwiki.com/duplicator.IsAllowed)
- [ ] [`duplicator.Paste`](https://gmodwiki.com/duplicator.Paste)
- [ ] [`duplicator.RegisterBoneModifier`](https://gmodwiki.com/duplicator.RegisterBoneModifier)
- [ ] [`duplicator.RegisterConstraint`](https://gmodwiki.com/duplicator.RegisterConstraint)
- [ ] [`duplicator.RegisterEntityClass`](https://gmodwiki.com/duplicator.RegisterEntityClass)
- [ ] [`duplicator.RegisterEntityModifier`](https://gmodwiki.com/duplicator.RegisterEntityModifier)
- [ ] [`duplicator.RemoveMapCreatedEntities`](https://gmodwiki.com/duplicator.RemoveMapCreatedEntities)
- [ ] [`duplicator.SetLocalAng`](https://gmodwiki.com/duplicator.SetLocalAng)
- [ ] [`duplicator.SetLocalPos`](https://gmodwiki.com/duplicator.SetLocalPos)
- [ ] [`duplicator.StoreBoneModifier`](https://gmodwiki.com/duplicator.StoreBoneModifier)
- [ ] [`duplicator.StoreEntityModifier`](https://gmodwiki.com/duplicator.StoreEntityModifier)
- [ ] [`duplicator.WorkoutSize`](https://gmodwiki.com/duplicator.WorkoutSize)

</details>

<details id="libraries-math.ease">
<summary><b>math.ease</b> · 0/30 · 0% · 🔵 Very Easy</summary>

- [ ] [`math.ease.InBack`](https://gmodwiki.com/math.ease.InBack)
- [ ] [`math.ease.InBounce`](https://gmodwiki.com/math.ease.InBounce)
- [ ] [`math.ease.InCirc`](https://gmodwiki.com/math.ease.InCirc)
- [ ] [`math.ease.InCubic`](https://gmodwiki.com/math.ease.InCubic)
- [ ] [`math.ease.InElastic`](https://gmodwiki.com/math.ease.InElastic)
- [ ] [`math.ease.InExpo`](https://gmodwiki.com/math.ease.InExpo)
- [ ] [`math.ease.InOutBack`](https://gmodwiki.com/math.ease.InOutBack)
- [ ] [`math.ease.InOutBounce`](https://gmodwiki.com/math.ease.InOutBounce)
- [ ] [`math.ease.InOutCirc`](https://gmodwiki.com/math.ease.InOutCirc)
- [ ] [`math.ease.InOutCubic`](https://gmodwiki.com/math.ease.InOutCubic)
- [ ] [`math.ease.InOutElastic`](https://gmodwiki.com/math.ease.InOutElastic)
- [ ] [`math.ease.InOutExpo`](https://gmodwiki.com/math.ease.InOutExpo)
- [ ] [`math.ease.InOutQuad`](https://gmodwiki.com/math.ease.InOutQuad)
- [ ] [`math.ease.InOutQuart`](https://gmodwiki.com/math.ease.InOutQuart)
- [ ] [`math.ease.InOutQuint`](https://gmodwiki.com/math.ease.InOutQuint)
- [ ] [`math.ease.InOutSine`](https://gmodwiki.com/math.ease.InOutSine)
- [ ] [`math.ease.InQuad`](https://gmodwiki.com/math.ease.InQuad)
- [ ] [`math.ease.InQuart`](https://gmodwiki.com/math.ease.InQuart)
- [ ] [`math.ease.InQuint`](https://gmodwiki.com/math.ease.InQuint)
- [ ] [`math.ease.InSine`](https://gmodwiki.com/math.ease.InSine)
- [ ] [`math.ease.OutBack`](https://gmodwiki.com/math.ease.OutBack)
- [ ] [`math.ease.OutBounce`](https://gmodwiki.com/math.ease.OutBounce)
- [ ] [`math.ease.OutCirc`](https://gmodwiki.com/math.ease.OutCirc)
- [ ] [`math.ease.OutCubic`](https://gmodwiki.com/math.ease.OutCubic)
- [ ] [`math.ease.OutElastic`](https://gmodwiki.com/math.ease.OutElastic)
- [ ] [`math.ease.OutExpo`](https://gmodwiki.com/math.ease.OutExpo)
- [ ] [`math.ease.OutQuad`](https://gmodwiki.com/math.ease.OutQuad)
- [ ] [`math.ease.OutQuart`](https://gmodwiki.com/math.ease.OutQuart)
- [ ] [`math.ease.OutQuint`](https://gmodwiki.com/math.ease.OutQuint)
- [ ] [`math.ease.OutSine`](https://gmodwiki.com/math.ease.OutSine)

</details>

<details id="libraries-constraint">
<summary><b>constraint</b> · 0/29 · 0% · 🟡 Medium</summary>

- [ ] [`constraint.AddConstraintTable`](https://gmodwiki.com/constraint.AddConstraintTable) · 🔒 internal
- [ ] [`constraint.AddConstraintTableNoDelete`](https://gmodwiki.com/constraint.AddConstraintTableNoDelete) · 🔒 internal
- [ ] [`constraint.AdvBallsocket`](https://gmodwiki.com/constraint.AdvBallsocket)
- [ ] [`constraint.Axis`](https://gmodwiki.com/constraint.Axis)
- [ ] [`constraint.Ballsocket`](https://gmodwiki.com/constraint.Ballsocket)
- [ ] [`constraint.CanConstrain`](https://gmodwiki.com/constraint.CanConstrain)
- [ ] [`constraint.CreateKeyframeRope`](https://gmodwiki.com/constraint.CreateKeyframeRope)
- [ ] [`constraint.CreateStaticAnchorPoint`](https://gmodwiki.com/constraint.CreateStaticAnchorPoint)
- [ ] [`constraint.Elastic`](https://gmodwiki.com/constraint.Elastic)
- [ ] [`constraint.Find`](https://gmodwiki.com/constraint.Find)
- [ ] [`constraint.FindConstraint`](https://gmodwiki.com/constraint.FindConstraint)
- [ ] [`constraint.FindConstraintEntity`](https://gmodwiki.com/constraint.FindConstraintEntity)
- [ ] [`constraint.FindConstraints`](https://gmodwiki.com/constraint.FindConstraints)
- [ ] [`constraint.ForgetConstraints`](https://gmodwiki.com/constraint.ForgetConstraints)
- [ ] [`constraint.GetAllConstrainedEntities`](https://gmodwiki.com/constraint.GetAllConstrainedEntities)
- [ ] [`constraint.GetTable`](https://gmodwiki.com/constraint.GetTable)
- [ ] [`constraint.HasConstraints`](https://gmodwiki.com/constraint.HasConstraints)
- [ ] [`constraint.Hydraulic`](https://gmodwiki.com/constraint.Hydraulic)
- [ ] [`constraint.Keepupright`](https://gmodwiki.com/constraint.Keepupright)
- [ ] [`constraint.Motor`](https://gmodwiki.com/constraint.Motor)
- [ ] [`constraint.Muscle`](https://gmodwiki.com/constraint.Muscle)
- [ ] [`constraint.NoCollide`](https://gmodwiki.com/constraint.NoCollide)
- [ ] [`constraint.Pulley`](https://gmodwiki.com/constraint.Pulley)
- [ ] [`constraint.RemoveAll`](https://gmodwiki.com/constraint.RemoveAll)
- [ ] [`constraint.RemoveConstraints`](https://gmodwiki.com/constraint.RemoveConstraints)
- [ ] [`constraint.Rope`](https://gmodwiki.com/constraint.Rope)
- [ ] [`constraint.Slider`](https://gmodwiki.com/constraint.Slider)
- [ ] [`constraint.Weld`](https://gmodwiki.com/constraint.Weld)
- [ ] [`constraint.Winch`](https://gmodwiki.com/constraint.Winch)

</details>

<details id="libraries-navmesh">
<summary><b>navmesh</b> · 0/27 · 0% · 🔴 Hard</summary>

- [ ] [`navmesh.AddWalkableSeed`](https://gmodwiki.com/navmesh.AddWalkableSeed)
- [ ] [`navmesh.BeginGeneration`](https://gmodwiki.com/navmesh.BeginGeneration)
- [ ] [`navmesh.ClearWalkableSeeds`](https://gmodwiki.com/navmesh.ClearWalkableSeeds)
- [ ] [`navmesh.CreateNavArea`](https://gmodwiki.com/navmesh.CreateNavArea)
- [ ] [`navmesh.CreateNavLadder`](https://gmodwiki.com/navmesh.CreateNavLadder)
- [ ] [`navmesh.Find`](https://gmodwiki.com/navmesh.Find)
- [ ] [`navmesh.FindInBox`](https://gmodwiki.com/navmesh.FindInBox)
- [ ] [`navmesh.GetAllNavAreas`](https://gmodwiki.com/navmesh.GetAllNavAreas)
- [ ] [`navmesh.GetBlockedAreas`](https://gmodwiki.com/navmesh.GetBlockedAreas)
- [ ] [`navmesh.GetEditCursorPosition`](https://gmodwiki.com/navmesh.GetEditCursorPosition)
- [ ] [`navmesh.GetGroundHeight`](https://gmodwiki.com/navmesh.GetGroundHeight)
- [ ] [`navmesh.GetMarkedArea`](https://gmodwiki.com/navmesh.GetMarkedArea)
- [ ] [`navmesh.GetMarkedLadder`](https://gmodwiki.com/navmesh.GetMarkedLadder)
- [ ] [`navmesh.GetNavArea`](https://gmodwiki.com/navmesh.GetNavArea)
- [ ] [`navmesh.GetNavAreaByID`](https://gmodwiki.com/navmesh.GetNavAreaByID)
- [ ] [`navmesh.GetNavAreaCount`](https://gmodwiki.com/navmesh.GetNavAreaCount)
- [ ] [`navmesh.GetNavLadderByID`](https://gmodwiki.com/navmesh.GetNavLadderByID)
- [ ] [`navmesh.GetNearestNavArea`](https://gmodwiki.com/navmesh.GetNearestNavArea)
- [ ] [`navmesh.GetPlayerSpawnName`](https://gmodwiki.com/navmesh.GetPlayerSpawnName)
- [ ] [`navmesh.IsGenerating`](https://gmodwiki.com/navmesh.IsGenerating)
- [ ] [`navmesh.IsLoaded`](https://gmodwiki.com/navmesh.IsLoaded)
- [ ] [`navmesh.Load`](https://gmodwiki.com/navmesh.Load)
- [ ] [`navmesh.Reset`](https://gmodwiki.com/navmesh.Reset)
- [ ] [`navmesh.Save`](https://gmodwiki.com/navmesh.Save)
- [ ] [`navmesh.SetMarkedArea`](https://gmodwiki.com/navmesh.SetMarkedArea)
- [ ] [`navmesh.SetMarkedLadder`](https://gmodwiki.com/navmesh.SetMarkedLadder)
- [ ] [`navmesh.SetPlayerSpawnName`](https://gmodwiki.com/navmesh.SetPlayerSpawnName)

</details>

<details id="libraries-jit">
<summary><b>jit</b> · 0/21 · 0% · 🟡 Medium</summary>

- [ ] [`jit.arch`](https://gmodwiki.com/jit.arch)
- [ ] [`jit.attach`](https://gmodwiki.com/jit.attach) · ⚠️ deprecated
- [ ] [`jit.flush`](https://gmodwiki.com/jit.flush)
- [ ] [`jit.off`](https://gmodwiki.com/jit.off)
- [ ] [`jit.on`](https://gmodwiki.com/jit.on)
- [ ] [`jit.opt.start`](https://gmodwiki.com/jit.opt.start)
- [ ] [`jit.os`](https://gmodwiki.com/jit.os)
- [ ] [`jit.status`](https://gmodwiki.com/jit.status)
- [ ] [`jit.util.funcbc`](https://gmodwiki.com/jit.util.funcbc)
- [ ] [`jit.util.funcinfo`](https://gmodwiki.com/jit.util.funcinfo)
- [ ] [`jit.util.funck`](https://gmodwiki.com/jit.util.funck) · ⚠️ deprecated
- [ ] [`jit.util.funcuvname`](https://gmodwiki.com/jit.util.funcuvname) · ⚠️ deprecated
- [ ] [`jit.util.ircalladdr`](https://gmodwiki.com/jit.util.ircalladdr) · ⚠️ deprecated
- [ ] [`jit.util.traceexitstub`](https://gmodwiki.com/jit.util.traceexitstub) · ⚠️ deprecated
- [ ] [`jit.util.traceinfo`](https://gmodwiki.com/jit.util.traceinfo) · ⚠️ deprecated
- [ ] [`jit.util.traceir`](https://gmodwiki.com/jit.util.traceir) · ⚠️ deprecated
- [ ] [`jit.util.tracek`](https://gmodwiki.com/jit.util.tracek) · ⚠️ deprecated
- [ ] [`jit.util.tracemc`](https://gmodwiki.com/jit.util.tracemc) · ⚠️ deprecated
- [ ] [`jit.util.tracesnap`](https://gmodwiki.com/jit.util.tracesnap) · ⚠️ deprecated
- [ ] [`jit.version`](https://gmodwiki.com/jit.version)
- [ ] [`jit.version_num`](https://gmodwiki.com/jit.version_num)

</details>

<details id="libraries-team">
<summary><b>team</b> · 0/20 · 0% · 🟢 Easy</summary>

- [ ] [`team.AddScore`](https://gmodwiki.com/team.AddScore)
- [ ] [`team.BestAutoJoinTeam`](https://gmodwiki.com/team.BestAutoJoinTeam)
- [ ] [`team.GetAllTeams`](https://gmodwiki.com/team.GetAllTeams)
- [ ] [`team.GetClass`](https://gmodwiki.com/team.GetClass)
- [ ] [`team.GetColor`](https://gmodwiki.com/team.GetColor)
- [ ] [`team.GetName`](https://gmodwiki.com/team.GetName)
- [ ] [`team.GetPlayers`](https://gmodwiki.com/team.GetPlayers)
- [ ] [`team.GetScore`](https://gmodwiki.com/team.GetScore)
- [ ] [`team.GetSpawnPoint`](https://gmodwiki.com/team.GetSpawnPoint)
- [ ] [`team.GetSpawnPoints`](https://gmodwiki.com/team.GetSpawnPoints)
- [ ] [`team.Joinable`](https://gmodwiki.com/team.Joinable)
- [ ] [`team.NumPlayers`](https://gmodwiki.com/team.NumPlayers)
- [ ] [`team.SetClass`](https://gmodwiki.com/team.SetClass)
- [ ] [`team.SetColor`](https://gmodwiki.com/team.SetColor)
- [ ] [`team.SetScore`](https://gmodwiki.com/team.SetScore)
- [ ] [`team.SetSpawnPoint`](https://gmodwiki.com/team.SetSpawnPoint)
- [ ] [`team.SetUp`](https://gmodwiki.com/team.SetUp)
- [ ] [`team.TotalDeaths`](https://gmodwiki.com/team.TotalDeaths)
- [ ] [`team.TotalFrags`](https://gmodwiki.com/team.TotalFrags)
- [ ] [`team.Valid`](https://gmodwiki.com/team.Valid)

</details>

<details id="libraries-ents">
<summary><b>ents</b> · 0/17 · 0% · 🟢 Easy</summary>

- [ ] [`ents.Create`](https://gmodwiki.com/ents.Create)
- [ ] [`ents.FindAlongRay`](https://gmodwiki.com/ents.FindAlongRay)
- [ ] [`ents.FindByClass`](https://gmodwiki.com/ents.FindByClass)
- [ ] [`ents.FindByClassAndParent`](https://gmodwiki.com/ents.FindByClassAndParent)
- [ ] [`ents.FindByModel`](https://gmodwiki.com/ents.FindByModel)
- [ ] [`ents.FindByName`](https://gmodwiki.com/ents.FindByName)
- [ ] [`ents.FindInBox`](https://gmodwiki.com/ents.FindInBox)
- [ ] [`ents.FindInCone`](https://gmodwiki.com/ents.FindInCone)
- [ ] [`ents.FindInPVS`](https://gmodwiki.com/ents.FindInPVS)
- [ ] [`ents.FindInSphere`](https://gmodwiki.com/ents.FindInSphere)
- [ ] [`ents.FireTargets`](https://gmodwiki.com/ents.FireTargets)
- [ ] [`ents.GetAll`](https://gmodwiki.com/ents.GetAll)
- [ ] [`ents.GetByIndex`](https://gmodwiki.com/ents.GetByIndex)
- [ ] [`ents.GetCount`](https://gmodwiki.com/ents.GetCount)
- [ ] [`ents.GetEdictCount`](https://gmodwiki.com/ents.GetEdictCount)
- [ ] [`ents.GetMapCreatedEntity`](https://gmodwiki.com/ents.GetMapCreatedEntity)
- [ ] [`ents.Iterator`](https://gmodwiki.com/ents.Iterator)

</details>

<details id="libraries-player_manager">
<summary><b>player_manager</b> · 0/16 · 0% · 🟡 Medium</summary>

- [ ] [`player_manager.AddValidHands`](https://gmodwiki.com/player_manager.AddValidHands)
- [ ] [`player_manager.AddValidModel`](https://gmodwiki.com/player_manager.AddValidModel)
- [ ] [`player_manager.AllValidModels`](https://gmodwiki.com/player_manager.AllValidModels)
- [ ] [`player_manager.ClearPlayerClass`](https://gmodwiki.com/player_manager.ClearPlayerClass)
- [ ] [`player_manager.GetAllPlayerModels`](https://gmodwiki.com/player_manager.GetAllPlayerModels)
- [ ] [`player_manager.GetPlayerClass`](https://gmodwiki.com/player_manager.GetPlayerClass)
- [ ] [`player_manager.GetPlayerClasses`](https://gmodwiki.com/player_manager.GetPlayerClasses)
- [ ] [`player_manager.GetPlayerClassTable`](https://gmodwiki.com/player_manager.GetPlayerClassTable)
- [ ] [`player_manager.OnPlayerSpawn`](https://gmodwiki.com/player_manager.OnPlayerSpawn)
- [ ] [`player_manager.RegisterClass`](https://gmodwiki.com/player_manager.RegisterClass)
- [ ] [`player_manager.RemoveValidModel`](https://gmodwiki.com/player_manager.RemoveValidModel)
- [ ] [`player_manager.RunClass`](https://gmodwiki.com/player_manager.RunClass)
- [ ] [`player_manager.SetPlayerClass`](https://gmodwiki.com/player_manager.SetPlayerClass)
- [ ] [`player_manager.TranslatePlayerHands`](https://gmodwiki.com/player_manager.TranslatePlayerHands)
- [ ] [`player_manager.TranslatePlayerModel`](https://gmodwiki.com/player_manager.TranslatePlayerModel)
- [ ] [`player_manager.TranslateToPlayerModelName`](https://gmodwiki.com/player_manager.TranslateToPlayerModelName)

</details>

<details id="libraries-timer">
<summary><b>timer</b> · 0/15 · 0% · 🟢 Easy</summary>

- [ ] [`timer.Adjust`](https://gmodwiki.com/timer.Adjust)
- [ ] [`timer.Check`](https://gmodwiki.com/timer.Check) · ⚠️ deprecated
- [ ] [`timer.Create`](https://gmodwiki.com/timer.Create)
- [ ] [`timer.Destroy`](https://gmodwiki.com/timer.Destroy) · ⚠️ deprecated
- [ ] [`timer.Exists`](https://gmodwiki.com/timer.Exists)
- [ ] [`timer.IsPaused`](https://gmodwiki.com/timer.IsPaused)
- [ ] [`timer.Pause`](https://gmodwiki.com/timer.Pause)
- [ ] [`timer.Remove`](https://gmodwiki.com/timer.Remove)
- [ ] [`timer.RepsLeft`](https://gmodwiki.com/timer.RepsLeft)
- [ ] [`timer.Simple`](https://gmodwiki.com/timer.Simple)
- [ ] [`timer.Start`](https://gmodwiki.com/timer.Start)
- [ ] [`timer.Stop`](https://gmodwiki.com/timer.Stop)
- [ ] [`timer.TimeLeft`](https://gmodwiki.com/timer.TimeLeft)
- [ ] [`timer.Toggle`](https://gmodwiki.com/timer.Toggle)
- [ ] [`timer.UnPause`](https://gmodwiki.com/timer.UnPause)

</details>

<details id="libraries-saverestore">
<summary><b>saverestore</b> · 0/13 · 0% · 🔴 Hard</summary>

- [ ] [`saverestore.AddRestoreHook`](https://gmodwiki.com/saverestore.AddRestoreHook)
- [ ] [`saverestore.AddSaveHook`](https://gmodwiki.com/saverestore.AddSaveHook)
- [ ] [`saverestore.LoadEntity`](https://gmodwiki.com/saverestore.LoadEntity)
- [ ] [`saverestore.LoadGlobal`](https://gmodwiki.com/saverestore.LoadGlobal) · 🔒 internal
- [ ] [`saverestore.PreRestore`](https://gmodwiki.com/saverestore.PreRestore) · 🔒 internal
- [ ] [`saverestore.PreSave`](https://gmodwiki.com/saverestore.PreSave) · 🔒 internal
- [ ] [`saverestore.ReadTable`](https://gmodwiki.com/saverestore.ReadTable)
- [ ] [`saverestore.ReadVar`](https://gmodwiki.com/saverestore.ReadVar)
- [ ] [`saverestore.SaveEntity`](https://gmodwiki.com/saverestore.SaveEntity)
- [ ] [`saverestore.SaveGlobal`](https://gmodwiki.com/saverestore.SaveGlobal) · 🔒 internal
- [ ] [`saverestore.WritableKeysInTable`](https://gmodwiki.com/saverestore.WritableKeysInTable)
- [ ] [`saverestore.WriteTable`](https://gmodwiki.com/saverestore.WriteTable)
- [ ] [`saverestore.WriteVar`](https://gmodwiki.com/saverestore.WriteVar)

</details>

<details id="libraries-umsg">
<summary><b>umsg</b> · 0/13 · 0% · 🟢 Easy</summary>

- [ ] [`umsg.Angle`](https://gmodwiki.com/umsg.Angle) · ⚠️ deprecated
- [ ] [`umsg.Bool`](https://gmodwiki.com/umsg.Bool) · ⚠️ deprecated
- [ ] [`umsg.Char`](https://gmodwiki.com/umsg.Char) · ⚠️ deprecated
- [ ] [`umsg.End`](https://gmodwiki.com/umsg.End) · ⚠️ deprecated
- [ ] [`umsg.Entity`](https://gmodwiki.com/umsg.Entity) · ⚠️ deprecated
- [ ] [`umsg.Float`](https://gmodwiki.com/umsg.Float) · ⚠️ deprecated
- [ ] [`umsg.Long`](https://gmodwiki.com/umsg.Long) · ⚠️ deprecated
- [ ] [`umsg.PoolString`](https://gmodwiki.com/umsg.PoolString) · ⚠️ deprecated
- [ ] [`umsg.Short`](https://gmodwiki.com/umsg.Short) · ⚠️ deprecated
- [ ] [`umsg.Start`](https://gmodwiki.com/umsg.Start) · ⚠️ deprecated
- [ ] [`umsg.String`](https://gmodwiki.com/umsg.String) · ⚠️ deprecated
- [ ] [`umsg.Vector`](https://gmodwiki.com/umsg.Vector) · ⚠️ deprecated
- [ ] [`umsg.VectorNormal`](https://gmodwiki.com/umsg.VectorNormal) · ⚠️ deprecated

</details>

<details id="libraries-debugoverlay">
<summary><b>debugoverlay</b> · 0/12 · 0% · 🟢 Easy</summary>

- [ ] [`debugoverlay.Axis`](https://gmodwiki.com/debugoverlay.Axis)
- [ ] [`debugoverlay.Box`](https://gmodwiki.com/debugoverlay.Box)
- [ ] [`debugoverlay.BoxAngles`](https://gmodwiki.com/debugoverlay.BoxAngles)
- [ ] [`debugoverlay.Cross`](https://gmodwiki.com/debugoverlay.Cross)
- [ ] [`debugoverlay.EntityTextAtPosition`](https://gmodwiki.com/debugoverlay.EntityTextAtPosition)
- [ ] [`debugoverlay.Grid`](https://gmodwiki.com/debugoverlay.Grid)
- [ ] [`debugoverlay.Line`](https://gmodwiki.com/debugoverlay.Line)
- [ ] [`debugoverlay.ScreenText`](https://gmodwiki.com/debugoverlay.ScreenText)
- [ ] [`debugoverlay.Sphere`](https://gmodwiki.com/debugoverlay.Sphere)
- [ ] [`debugoverlay.SweptBox`](https://gmodwiki.com/debugoverlay.SweptBox)
- [ ] [`debugoverlay.Text`](https://gmodwiki.com/debugoverlay.Text)
- [ ] [`debugoverlay.Triangle`](https://gmodwiki.com/debugoverlay.Triangle)

</details>

<details id="libraries-drive">
<summary><b>drive</b> · 0/12 · 0% · 🟡 Medium</summary>

- [ ] [`drive.CalcView`](https://gmodwiki.com/drive.CalcView) · 🔒 internal
- [ ] [`drive.CreateMove`](https://gmodwiki.com/drive.CreateMove) · 🔒 internal
- [ ] [`drive.DestroyMethod`](https://gmodwiki.com/drive.DestroyMethod) · 🔒 internal
- [ ] [`drive.End`](https://gmodwiki.com/drive.End)
- [ ] [`drive.FinishMove`](https://gmodwiki.com/drive.FinishMove) · 🔒 internal
- [ ] [`drive.GetMethod`](https://gmodwiki.com/drive.GetMethod) · 🔒 internal
- [ ] [`drive.Move`](https://gmodwiki.com/drive.Move) · 🔒 internal
- [ ] [`drive.PlayerStartDriving`](https://gmodwiki.com/drive.PlayerStartDriving)
- [ ] [`drive.PlayerStopDriving`](https://gmodwiki.com/drive.PlayerStopDriving)
- [ ] [`drive.Register`](https://gmodwiki.com/drive.Register)
- [ ] [`drive.Start`](https://gmodwiki.com/drive.Start)
- [ ] [`drive.StartMove`](https://gmodwiki.com/drive.StartMove) · 🔒 internal

</details>

<details id="libraries-physenv">
<summary><b>physenv</b> · 0/12 · 0% · 🟢 Easy</summary>

- [ ] [`physenv.AddSurfaceData`](https://gmodwiki.com/physenv.AddSurfaceData) · 🐛 known bug
- [ ] [`physenv.GetAirDensity`](https://gmodwiki.com/physenv.GetAirDensity)
- [ ] [`physenv.GetGravity`](https://gmodwiki.com/physenv.GetGravity)
- [ ] [`physenv.GetLastSimulationTime`](https://gmodwiki.com/physenv.GetLastSimulationTime)
- [ ] [`physenv.GetPerformanceSettings`](https://gmodwiki.com/physenv.GetPerformanceSettings)
- [ ] [`physenv.GetPhysicsPaused`](https://gmodwiki.com/physenv.GetPhysicsPaused)
- [ ] [`physenv.GetTimeScale`](https://gmodwiki.com/physenv.GetTimeScale)
- [ ] [`physenv.SetAirDensity`](https://gmodwiki.com/physenv.SetAirDensity)
- [ ] [`physenv.SetGravity`](https://gmodwiki.com/physenv.SetGravity)
- [ ] [`physenv.SetPerformanceSettings`](https://gmodwiki.com/physenv.SetPerformanceSettings)
- [ ] [`physenv.SetPhysicsPaused`](https://gmodwiki.com/physenv.SetPhysicsPaused)
- [ ] [`physenv.SetTimeScale`](https://gmodwiki.com/physenv.SetTimeScale)

</details>

<details id="libraries-player">
<summary><b>player</b> · 0/12 · 0% · 🟡 Medium</summary>

- [ ] [`player.CreateNextBot`](https://gmodwiki.com/player.CreateNextBot)
- [ ] [`player.GetAll`](https://gmodwiki.com/player.GetAll)
- [ ] [`player.GetBots`](https://gmodwiki.com/player.GetBots)
- [ ] [`player.GetByAccountID`](https://gmodwiki.com/player.GetByAccountID)
- [ ] [`player.GetByID`](https://gmodwiki.com/player.GetByID)
- [ ] [`player.GetBySteamID`](https://gmodwiki.com/player.GetBySteamID)
- [ ] [`player.GetBySteamID64`](https://gmodwiki.com/player.GetBySteamID64)
- [ ] [`player.GetByUniqueID`](https://gmodwiki.com/player.GetByUniqueID) · ⚠️ deprecated
- [ ] [`player.GetCount`](https://gmodwiki.com/player.GetCount)
- [ ] [`player.GetCountConnecting`](https://gmodwiki.com/player.GetCountConnecting)
- [ ] [`player.GetHumans`](https://gmodwiki.com/player.GetHumans)
- [ ] [`player.Iterator`](https://gmodwiki.com/player.Iterator)

</details>

<details id="libraries-scripted_ents">
<summary><b>scripted_ents</b> · 0/10 · 0% · 🟢 Easy</summary>

- [ ] [`scripted_ents.Alias`](https://gmodwiki.com/scripted_ents.Alias)
- [ ] [`scripted_ents.Get`](https://gmodwiki.com/scripted_ents.Get) · 🔒 internal
- [ ] [`scripted_ents.GetList`](https://gmodwiki.com/scripted_ents.GetList)
- [ ] [`scripted_ents.GetMember`](https://gmodwiki.com/scripted_ents.GetMember)
- [ ] [`scripted_ents.GetSpawnable`](https://gmodwiki.com/scripted_ents.GetSpawnable)
- [ ] [`scripted_ents.GetStored`](https://gmodwiki.com/scripted_ents.GetStored)
- [ ] [`scripted_ents.GetType`](https://gmodwiki.com/scripted_ents.GetType)
- [ ] [`scripted_ents.IsBasedOn`](https://gmodwiki.com/scripted_ents.IsBasedOn)
- [ ] [`scripted_ents.OnLoaded`](https://gmodwiki.com/scripted_ents.OnLoaded) · 🔒 internal
- [ ] [`scripted_ents.Register`](https://gmodwiki.com/scripted_ents.Register) · 🐛 known bug

</details>

<details id="libraries-sql">
<summary><b>sql</b> · 0/10 · 0% · 🟢 Easy</summary>

- [ ] [`sql.Begin`](https://gmodwiki.com/sql.Begin)
- [ ] [`sql.Commit`](https://gmodwiki.com/sql.Commit)
- [ ] [`sql.IndexExists`](https://gmodwiki.com/sql.IndexExists)
- [ ] [`sql.LastError`](https://gmodwiki.com/sql.LastError)
- [ ] [`sql.Query`](https://gmodwiki.com/sql.Query)
- [ ] [`sql.QueryRow`](https://gmodwiki.com/sql.QueryRow)
- [ ] [`sql.QueryTyped`](https://gmodwiki.com/sql.QueryTyped)
- [ ] [`sql.QueryValue`](https://gmodwiki.com/sql.QueryValue)
- [ ] [`sql.SQLStr`](https://gmodwiki.com/sql.SQLStr)
- [ ] [`sql.TableExists`](https://gmodwiki.com/sql.TableExists)

</details>

<details id="libraries-engine">
<summary><b>engine</b> · 0/9 · 0% · 🟢 Easy</summary>

- [ ] [`engine.AbsoluteFrameTime`](https://gmodwiki.com/engine.AbsoluteFrameTime)
- [ ] [`engine.ActiveGamemode`](https://gmodwiki.com/engine.ActiveGamemode)
- [ ] [`engine.CloseServer`](https://gmodwiki.com/engine.CloseServer)
- [ ] [`engine.GetAddons`](https://gmodwiki.com/engine.GetAddons)
- [ ] [`engine.GetGamemodes`](https://gmodwiki.com/engine.GetGamemodes)
- [ ] [`engine.GetGames`](https://gmodwiki.com/engine.GetGames)
- [ ] [`engine.LightStyle`](https://gmodwiki.com/engine.LightStyle) · 🐛 known bug
- [ ] [`engine.TickCount`](https://gmodwiki.com/engine.TickCount)
- [ ] [`engine.TickInterval`](https://gmodwiki.com/engine.TickInterval)

</details>

<details id="libraries-list">
<summary><b>list</b> · 0/9 · 0% · 🔵 Very Easy</summary>

- [ ] [`list.Add`](https://gmodwiki.com/list.Add)
- [ ] [`list.Contains`](https://gmodwiki.com/list.Contains)
- [ ] [`list.Get`](https://gmodwiki.com/list.Get)
- [ ] [`list.GetEntry`](https://gmodwiki.com/list.GetEntry)
- [ ] [`list.GetForEdit`](https://gmodwiki.com/list.GetForEdit)
- [ ] [`list.GetTable`](https://gmodwiki.com/list.GetTable)
- [ ] [`list.HasEntry`](https://gmodwiki.com/list.HasEntry)
- [ ] [`list.RemoveEntry`](https://gmodwiki.com/list.RemoveEntry)
- [ ] [`list.Set`](https://gmodwiki.com/list.Set)

</details>

<details id="libraries-system">
<summary><b>system</b> · 0/9 · 0% · 🔵 Very Easy</summary>

- [ ] [`system.AppTime`](https://gmodwiki.com/system.AppTime)
- [ ] [`system.BatteryPower`](https://gmodwiki.com/system.BatteryPower)
- [ ] [`system.GetCountry`](https://gmodwiki.com/system.GetCountry)
- [ ] [`system.HasFocus`](https://gmodwiki.com/system.HasFocus)
- [ ] [`system.IsLinux`](https://gmodwiki.com/system.IsLinux)
- [ ] [`system.IsOSX`](https://gmodwiki.com/system.IsOSX)
- [ ] [`system.IsWindows`](https://gmodwiki.com/system.IsWindows)
- [ ] [`system.SteamTime`](https://gmodwiki.com/system.SteamTime)
- [ ] [`system.UpTime`](https://gmodwiki.com/system.UpTime)

</details>

<details id="libraries-undo">
<summary><b>undo</b> · 0/9 · 0% · 🟡 Medium</summary>

- [ ] [`undo.AddEntity`](https://gmodwiki.com/undo.AddEntity)
- [ ] [`undo.AddFunction`](https://gmodwiki.com/undo.AddFunction)
- [ ] [`undo.Create`](https://gmodwiki.com/undo.Create)
- [ ] [`undo.Do_Undo`](https://gmodwiki.com/undo.Do_Undo)
- [ ] [`undo.Finish`](https://gmodwiki.com/undo.Finish)
- [ ] [`undo.GetTable`](https://gmodwiki.com/undo.GetTable)
- [ ] [`undo.ReplaceEntity`](https://gmodwiki.com/undo.ReplaceEntity)
- [ ] [`undo.SetCustomUndoText`](https://gmodwiki.com/undo.SetCustomUndoText)
- [ ] [`undo.SetPlayer`](https://gmodwiki.com/undo.SetPlayer)

</details>

<details id="libraries-numpad">
<summary><b>numpad</b> · 0/8 · 0% · 🟡 Medium</summary>

- [ ] [`numpad.Activate`](https://gmodwiki.com/numpad.Activate)
- [ ] [`numpad.Deactivate`](https://gmodwiki.com/numpad.Deactivate)
- [ ] [`numpad.FromButton`](https://gmodwiki.com/numpad.FromButton)
- [ ] [`numpad.OnDown`](https://gmodwiki.com/numpad.OnDown)
- [ ] [`numpad.OnUp`](https://gmodwiki.com/numpad.OnUp)
- [ ] [`numpad.Register`](https://gmodwiki.com/numpad.Register)
- [ ] [`numpad.Remove`](https://gmodwiki.com/numpad.Remove)
- [ ] [`numpad.Toggle`](https://gmodwiki.com/numpad.Toggle)

</details>

<details id="libraries-sound">
<summary><b>sound</b> · 0/8 · 0% · 🟢 Easy</summary>

- [ ] [`sound.Add`](https://gmodwiki.com/sound.Add)
- [ ] [`sound.AddSoundOverrides`](https://gmodwiki.com/sound.AddSoundOverrides)
- [ ] [`sound.EmitHint`](https://gmodwiki.com/sound.EmitHint)
- [ ] [`sound.GetLoudestSoundHint`](https://gmodwiki.com/sound.GetLoudestSoundHint)
- [ ] [`sound.GetProperties`](https://gmodwiki.com/sound.GetProperties)
- [ ] [`sound.GetTable`](https://gmodwiki.com/sound.GetTable)
- [ ] [`sound.Play`](https://gmodwiki.com/sound.Play)
- [ ] [`sound.SetActorGender`](https://gmodwiki.com/sound.SetActorGender)

</details>

<details id="libraries-utf8">
<summary><b>utf8</b> · 0/8 · 0% · 🔵 Very Easy</summary>

- [ ] [`utf8.char`](https://gmodwiki.com/utf8.char)
- [ ] [`utf8.codepoint`](https://gmodwiki.com/utf8.codepoint)
- [ ] [`utf8.codes`](https://gmodwiki.com/utf8.codes)
- [ ] [`utf8.force`](https://gmodwiki.com/utf8.force)
- [ ] [`utf8.GetChar`](https://gmodwiki.com/utf8.GetChar)
- [ ] [`utf8.len`](https://gmodwiki.com/utf8.len)
- [ ] [`utf8.offset`](https://gmodwiki.com/utf8.offset)
- [ ] [`utf8.sub`](https://gmodwiki.com/utf8.sub)

</details>

<details id="libraries-cleanup">
<summary><b>cleanup</b> · 0/7 · 0% · 🟡 Medium</summary>

- [ ] [`cleanup.Add`](https://gmodwiki.com/cleanup.Add)
- [ ] [`cleanup.CC_AdminCleanup`](https://gmodwiki.com/cleanup.CC_AdminCleanup) · 🔒 internal
- [ ] [`cleanup.CC_Cleanup`](https://gmodwiki.com/cleanup.CC_Cleanup) · 🔒 internal
- [ ] [`cleanup.GetList`](https://gmodwiki.com/cleanup.GetList)
- [ ] [`cleanup.GetTable`](https://gmodwiki.com/cleanup.GetTable)
- [ ] [`cleanup.Register`](https://gmodwiki.com/cleanup.Register)
- [ ] [`cleanup.ReplaceEntity`](https://gmodwiki.com/cleanup.ReplaceEntity)

</details>

<details id="libraries-cvars">
<summary><b>cvars</b> · 0/7 · 0% · 🟢 Easy</summary>

- [ ] [`cvars.AddChangeCallback`](https://gmodwiki.com/cvars.AddChangeCallback) · 🐛 known bug
- [ ] [`cvars.Bool`](https://gmodwiki.com/cvars.Bool)
- [ ] [`cvars.GetConVarCallbacks`](https://gmodwiki.com/cvars.GetConVarCallbacks)
- [ ] [`cvars.Number`](https://gmodwiki.com/cvars.Number)
- [ ] [`cvars.OnConVarChanged`](https://gmodwiki.com/cvars.OnConVarChanged) · 🔒 internal
- [ ] [`cvars.RemoveChangeCallback`](https://gmodwiki.com/cvars.RemoveChangeCallback)
- [ ] [`cvars.String`](https://gmodwiki.com/cvars.String)

</details>

<details id="libraries-ai">
<summary><b>ai</b> · 0/6 · 0% · 🟡 Medium</summary>

- [ ] [`ai.GetNodeCount`](https://gmodwiki.com/ai.GetNodeCount)
- [ ] [`ai.GetScheduleID`](https://gmodwiki.com/ai.GetScheduleID)
- [ ] [`ai.GetSquadLeader`](https://gmodwiki.com/ai.GetSquadLeader)
- [ ] [`ai.GetSquadMemberCount`](https://gmodwiki.com/ai.GetSquadMemberCount)
- [ ] [`ai.GetSquadMembers`](https://gmodwiki.com/ai.GetSquadMembers)
- [ ] [`ai.GetTaskID`](https://gmodwiki.com/ai.GetTaskID)

</details>

<details id="libraries-properties">
<summary><b>properties</b> · 0/6 · 0% · 🟢 Easy</summary>

- [ ] [`properties.Add`](https://gmodwiki.com/properties.Add)
- [ ] [`properties.CanBeTargeted`](https://gmodwiki.com/properties.CanBeTargeted)
- [ ] [`properties.List`](https://gmodwiki.com/properties.List)
- [ ] [`properties.OnScreenClick`](https://gmodwiki.com/properties.OnScreenClick)
- [ ] [`properties.OpenEntityMenu`](https://gmodwiki.com/properties.OpenEntityMenu)
- [ ] [`properties.Remove`](https://gmodwiki.com/properties.Remove)

</details>

<details id="libraries-weapons">
<summary><b>weapons</b> · 0/6 · 0% · 🟢 Easy</summary>

- [ ] [`weapons.Get`](https://gmodwiki.com/weapons.Get)
- [ ] [`weapons.GetList`](https://gmodwiki.com/weapons.GetList)
- [ ] [`weapons.GetStored`](https://gmodwiki.com/weapons.GetStored)
- [ ] [`weapons.IsBasedOn`](https://gmodwiki.com/weapons.IsBasedOn)
- [ ] [`weapons.OnLoaded`](https://gmodwiki.com/weapons.OnLoaded) · 🔒 internal
- [ ] [`weapons.Register`](https://gmodwiki.com/weapons.Register) · 🐛 known bug

</details>

<details id="libraries-concommand">
<summary><b>concommand</b> · 0/5 · 0% · 🟢 Easy</summary>

- [ ] [`concommand.Add`](https://gmodwiki.com/concommand.Add) · 🐛 known bug
- [ ] [`concommand.AutoComplete`](https://gmodwiki.com/concommand.AutoComplete) · 🔒 internal
- [ ] [`concommand.GetTable`](https://gmodwiki.com/concommand.GetTable)
- [ ] [`concommand.Remove`](https://gmodwiki.com/concommand.Remove) · 🐛 known bug
- [ ] [`concommand.Run`](https://gmodwiki.com/concommand.Run) · 🔒 internal

</details>

<details id="libraries-gmsave">
<summary><b>gmsave</b> · 0/5 · 0% · 🟡 Medium</summary>

- [ ] [`gmsave.LoadMap`](https://gmodwiki.com/gmsave.LoadMap)
- [ ] [`gmsave.PlayerLoad`](https://gmodwiki.com/gmsave.PlayerLoad)
- [ ] [`gmsave.PlayerSave`](https://gmodwiki.com/gmsave.PlayerSave)
- [ ] [`gmsave.SaveMap`](https://gmodwiki.com/gmsave.SaveMap)
- [ ] [`gmsave.ShouldSaveEntity`](https://gmodwiki.com/gmsave.ShouldSaveEntity)

</details>

<details id="libraries-hook">
<summary><b>hook</b> · 0/5 · 0% · 🔵 Very Easy</summary>

- [ ] [`hook.Add`](https://gmodwiki.com/hook.Add)
- [ ] [`hook.Call`](https://gmodwiki.com/hook.Call)
- [ ] [`hook.GetTable`](https://gmodwiki.com/hook.GetTable)
- [ ] [`hook.Remove`](https://gmodwiki.com/hook.Remove)
- [ ] [`hook.Run`](https://gmodwiki.com/hook.Run)

</details>

<details id="libraries-motionsensor">
<summary><b>motionsensor</b> · 0/5 · 0% · 🟢 Easy</summary>

- [ ] [`motionsensor.BuildSkeleton`](https://gmodwiki.com/motionsensor.BuildSkeleton) · 🔒 internal
- [ ] [`motionsensor.ChooseBuilderFromEntity`](https://gmodwiki.com/motionsensor.ChooseBuilderFromEntity)
- [ ] [`motionsensor.ProcessAngle`](https://gmodwiki.com/motionsensor.ProcessAngle) · 🔒 internal
- [ ] [`motionsensor.ProcessAnglesTable`](https://gmodwiki.com/motionsensor.ProcessAnglesTable) · 🔒 internal
- [ ] [`motionsensor.ProcessPositionTable`](https://gmodwiki.com/motionsensor.ProcessPositionTable) · 🔒 internal

</details>

<details id="libraries-cookie">
<summary><b>cookie</b> · 0/4 · 0% · 🔵 Very Easy</summary>

- [ ] [`cookie.Delete`](https://gmodwiki.com/cookie.Delete)
- [ ] [`cookie.GetNumber`](https://gmodwiki.com/cookie.GetNumber)
- [ ] [`cookie.GetString`](https://gmodwiki.com/cookie.GetString)
- [ ] [`cookie.Set`](https://gmodwiki.com/cookie.Set)

</details>

<details id="libraries-os">
<summary><b>os</b> · 0/4 · 0% · 🔵 Very Easy</summary>

- [ ] [`os.clock`](https://gmodwiki.com/os.clock)
- [ ] [`os.date`](https://gmodwiki.com/os.date) · 🐛 known bug
- [ ] [`os.difftime`](https://gmodwiki.com/os.difftime)
- [ ] [`os.time`](https://gmodwiki.com/os.time)

</details>

<details id="libraries-effects">
<summary><b>effects</b> · 0/3 · 0% · 🟢 Easy</summary>

- [ ] [`effects.BeamRingPoint`](https://gmodwiki.com/effects.BeamRingPoint)
- [ ] [`effects.Bubbles`](https://gmodwiki.com/effects.Bubbles)
- [ ] [`effects.BubbleTrail`](https://gmodwiki.com/effects.BubbleTrail)

</details>

<details id="libraries-gamemode">
<summary><b>gamemode</b> · 0/3 · 0% · 🟢 Easy</summary>

- [ ] [`gamemode.Call`](https://gmodwiki.com/gamemode.Call)
- [ ] [`gamemode.Get`](https://gmodwiki.com/gamemode.Get) · 🔒 internal
- [ ] [`gamemode.Register`](https://gmodwiki.com/gamemode.Register) · 🔒 internal

</details>

<details id="libraries-resource">
<summary><b>resource</b> · 0/3 · 0% · 🟢 Easy</summary>

- [ ] [`resource.AddFile`](https://gmodwiki.com/resource.AddFile)
- [ ] [`resource.AddSingleFile`](https://gmodwiki.com/resource.AddSingleFile)
- [ ] [`resource.AddWorkshop`](https://gmodwiki.com/resource.AddWorkshop)

</details>

<details id="libraries-usermessage">
<summary><b>usermessage</b> · 0/3 · 0% · 🟡 Medium</summary>

- [ ] [`usermessage.GetTable`](https://gmodwiki.com/usermessage.GetTable) · ⚠️ deprecated
- [ ] [`usermessage.Hook`](https://gmodwiki.com/usermessage.Hook) · ⚠️ deprecated
- [ ] [`usermessage.IncomingMessage`](https://gmodwiki.com/usermessage.IncomingMessage) · 🔒 internal

</details>

<details id="libraries-baseclass">
<summary><b>baseclass</b> · 0/2 · 0% · 🔵 Very Easy</summary>

- [ ] [`baseclass.Get`](https://gmodwiki.com/baseclass.Get)
- [ ] [`baseclass.Set`](https://gmodwiki.com/baseclass.Set)

</details>

<details id="libraries-construct">
<summary><b>construct</b> · 0/2 · 0% · 🟡 Medium</summary>

- [ ] [`construct.Magnet`](https://gmodwiki.com/construct.Magnet)
- [ ] [`construct.SetPhysProp`](https://gmodwiki.com/construct.SetPhysProp)

</details>

<details id="libraries-http">
<summary><b>http</b> · 0/2 · 0% · 🟡 Medium</summary>

- [ ] [`http.Fetch`](https://gmodwiki.com/http.Fetch) · 🐛 known bug
- [ ] [`http.Post`](https://gmodwiki.com/http.Post) · 🐛 known bug

</details>

<details id="libraries-package">
<summary><b>package</b> · 0/2 · 0% · 🔵 Very Easy</summary>

- [ ] [`package.loaded`](https://gmodwiki.com/package.loaded)
- [ ] [`package.seeall`](https://gmodwiki.com/package.seeall)

</details>

<details id="libraries-steamworks">
<summary><b>steamworks</b> · 0/2 · 0% · 🟡 Medium</summary>

- [ ] [`steamworks.FileInfo`](https://gmodwiki.com/steamworks.FileInfo)
- [ ] [`steamworks.GetList`](https://gmodwiki.com/steamworks.GetList)

</details>

<details id="libraries-ai_schedule">
<summary><b>ai_schedule</b> · 0/1 · 0% · 🔵 Very Easy</summary>

- [ ] [`ai_schedule.New`](https://gmodwiki.com/ai_schedule.New)

</details>

<details id="libraries-ai_task">
<summary><b>ai_task</b> · 0/1 · 0% · 🔵 Very Easy</summary>

- [ ] [`ai_task.New`](https://gmodwiki.com/ai_task.New)

</details>

<details id="libraries-gameevent">
<summary><b>gameevent</b> · 0/1 · 0% · 🟢 Easy</summary>

- [ ] [`gameevent.Listen`](https://gmodwiki.com/gameevent.Listen)

</details>

<details id="libraries-hammer">
<summary><b>hammer</b> · 0/1 · 0% · 🟢 Easy</summary>

- [ ] [`hammer.SendCommand`](https://gmodwiki.com/hammer.SendCommand)

</details>

<details id="libraries-widgets">
<summary><b>widgets</b> · 0/1 · 0% · 🟡 Medium</summary>

- [ ] [`widgets.PlayerTick`](https://gmodwiki.com/widgets.PlayerTick) · 🔒 internal

</details>

## Classes

| Group | Progress | Left | Difficulty |
|---|---|--:|---|
| [PhysObj](#classes-physobj) | `██████████` 100% | 0 | ✅ |
| [CTakeDamageInfo](#classes-ctakedamageinfo) | `██████████` 100% | 0 | ✅ |
| [File](#classes-file) | `██████████` 100% | 0 | ✅ |
| [Angle](#classes-angle) | `██████████` 100% | 0 | ✅ |
| [CRecipientFilter](#classes-crecipientfilter) | `██████████` 100% | 0 | ✅ |
| [ConVar](#classes-convar) | `██████████` 100% | 0 | ✅ |
| [Stack](#classes-stack) | `██████████` 100% | 0 | ✅ |
| [Vector](#classes-vector) | `█████████░` 94% | 2 | 🔵 Very Easy |
| [CUserCmd](#classes-cusercmd) | `███████░░░` 67% | 9 | 🟢 Easy |
| [Color](#classes-color) | `██░░░░░░░░` 21% | 22 | 🔵 Very Easy |
| [Entity](#classes-entity-2) | `█░░░░░░░░░` 13% | 452 | 🔴 Hard |
| [Player](#classes-player) | `█░░░░░░░░░` 2% | 254 | 🔴 Hard |
| [NPC](#classes-npc) | `░░░░░░░░░░` 0% | 187 | 🔴 Hard |
| [CNavArea](#classes-cnavarea) | `░░░░░░░░░░` 0% | 78 | 🔴 Hard |
| [CMoveData](#classes-cmovedata) | `░░░░░░░░░░` 0% | 48 | 🔴 Hard |
| [Vehicle](#classes-vehicle) | `░░░░░░░░░░` 0% | 48 | 🟡 Medium |
| [CLuaLocomotion](#classes-clualocomotion) | `░░░░░░░░░░` 0% | 40 | 🟡 Medium |
| [VMatrix](#classes-vmatrix) | `░░░░░░░░░░` 0% | 35 | 🟢 Easy |
| [Weapon](#classes-weapon) | `░░░░░░░░░░` 0% | 34 | 🟡 Medium |
| [CEffectData](#classes-ceffectdata) | `░░░░░░░░░░` 0% | 32 | 🟢 Easy |
| [Tool](#classes-tool) | `░░░░░░░░░░` 0% | 32 | 🟡 Medium |
| [PathFollower](#classes-pathfollower) | `░░░░░░░░░░` 0% | 31 | 🔴 Hard |
| [IMaterial](#classes-imaterial) | `░░░░░░░░░░` 0% | 25 | 🔵 Very Easy |
| [CNavLadder](#classes-cnavladder) | `░░░░░░░░░░` 0% | 22 | 🔴 Hard |
| [NextBot](#classes-nextbot) | `░░░░░░░░░░` 0% | 20 | 🔴 Hard |
| [CSoundPatch](#classes-csoundpatch) | `░░░░░░░░░░` 0% | 14 | 🟢 Easy |
| [ITexture](#classes-itexture) | `░░░░░░░░░░` 0% | 10 | 🟢 Easy |
| [IRestore](#classes-irestore) | `░░░░░░░░░░` 0% | 9 | ⛔ Impossible |
| [ISave](#classes-isave) | `░░░░░░░░░░` 0% | 9 | ⛔ Impossible |
| [Task](#classes-task) | `░░░░░░░░░░` 0% | 9 | 🔴 Hard |
| [Schedule](#classes-schedule) | `░░░░░░░░░░` 0% | 6 | 🔴 Hard |
| [SurfaceInfo](#classes-surfaceinfo) | `░░░░░░░░░░` 0% | 5 | 🟢 Easy |
| [WorkshopFileBase](#classes-workshopfilebase) | `░░░░░░░░░░` 0% | 5 | ⛔ Impossible |
| [ENTITY](#classes-entity) | `░░░░░░░░░░` 0% | 3 | 🟡 Medium |
| [PhysCollide](#classes-physcollide) | `░░░░░░░░░░` 0% | 3 | 🔴 Hard |

<details id="classes-physobj">
<summary><b>PhysObj</b> · 78/78 · 100% · ✅</summary>

- [x] [`PhysObj:AddAngleVelocity`](https://gmodwiki.com/PhysObj:AddAngleVelocity) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/AddAngleVelocity.lua)
- [x] [`PhysObj:AddGameFlag`](https://gmodwiki.com/PhysObj:AddGameFlag) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/AddGameFlag.lua)
- [x] [`PhysObj:AddVelocity`](https://gmodwiki.com/PhysObj:AddVelocity) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/AddVelocity.lua)
- [x] [`PhysObj:AlignAngles`](https://gmodwiki.com/PhysObj:AlignAngles) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/AlignAngles.lua)
- [x] [`PhysObj:ApplyForceCenter`](https://gmodwiki.com/PhysObj:ApplyForceCenter) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/ApplyForceCenter.lua)
- [x] [`PhysObj:ApplyForceOffset`](https://gmodwiki.com/PhysObj:ApplyForceOffset) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/ApplyForceOffset.lua)
- [x] [`PhysObj:ApplyTorqueCenter`](https://gmodwiki.com/PhysObj:ApplyTorqueCenter) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/ApplyTorqueCenter.lua)
- [x] [`PhysObj:CalculateForceOffset`](https://gmodwiki.com/PhysObj:CalculateForceOffset) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/CalculateForceOffset.lua)
- [x] [`PhysObj:CalculateVelocityOffset`](https://gmodwiki.com/PhysObj:CalculateVelocityOffset) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/CalculateVelocityOffset.lua)
- [x] [`PhysObj:ClearGameFlag`](https://gmodwiki.com/PhysObj:ClearGameFlag) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/ClearGameFlag.lua)
- [x] [`PhysObj:ComputeShadowControl`](https://gmodwiki.com/PhysObj:ComputeShadowControl) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/ComputeShadowControl.lua)
- [x] [`PhysObj:EnableCollisions`](https://gmodwiki.com/PhysObj:EnableCollisions) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/EnableCollisions.lua)
- [x] [`PhysObj:EnableDrag`](https://gmodwiki.com/PhysObj:EnableDrag) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/EnableDrag.lua)
- [x] [`PhysObj:EnableGravity`](https://gmodwiki.com/PhysObj:EnableGravity) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/EnableGravity.lua)
- [x] [`PhysObj:EnableMotion`](https://gmodwiki.com/PhysObj:EnableMotion) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/EnableMotion.lua)
- [x] [`PhysObj:GetAABB`](https://gmodwiki.com/PhysObj:GetAABB) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetAABB.lua)
- [x] [`PhysObj:GetAngles`](https://gmodwiki.com/PhysObj:GetAngles) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetAngles.lua)
- [x] [`PhysObj:GetAngleVelocity`](https://gmodwiki.com/PhysObj:GetAngleVelocity) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetAngleVelocity.lua)
- [x] [`PhysObj:GetBuoyancyRatio`](https://gmodwiki.com/PhysObj:GetBuoyancyRatio) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetBuoyancyRatio.lua)
- [x] [`PhysObj:GetContents`](https://gmodwiki.com/PhysObj:GetContents) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetContents.lua)
- [x] [`PhysObj:GetDamping`](https://gmodwiki.com/PhysObj:GetDamping) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetDamping.lua)
- [x] [`PhysObj:GetEnergy`](https://gmodwiki.com/PhysObj:GetEnergy) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetEnergy.lua)
- [x] [`PhysObj:GetEntity`](https://gmodwiki.com/PhysObj:GetEntity) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetEntity.lua)
- [x] [`PhysObj:GetFrictionSnapshot`](https://gmodwiki.com/PhysObj:GetFrictionSnapshot) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetFrictionSnapshot.lua)
- [x] [`PhysObj:GetIndex`](https://gmodwiki.com/PhysObj:GetIndex) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetIndex.lua)
- [x] [`PhysObj:GetInertia`](https://gmodwiki.com/PhysObj:GetInertia) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetInertia.lua)
- [x] [`PhysObj:GetInvInertia`](https://gmodwiki.com/PhysObj:GetInvInertia) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetInvInertia.lua)
- [x] [`PhysObj:GetInvMass`](https://gmodwiki.com/PhysObj:GetInvMass) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetInvMass.lua)
- [x] [`PhysObj:GetMass`](https://gmodwiki.com/PhysObj:GetMass) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetMass.lua)
- [x] [`PhysObj:GetMassCenter`](https://gmodwiki.com/PhysObj:GetMassCenter) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetMassCenter.lua)
- [x] [`PhysObj:GetMaterial`](https://gmodwiki.com/PhysObj:GetMaterial) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetMaterial.lua)
- [x] [`PhysObj:GetMesh`](https://gmodwiki.com/PhysObj:GetMesh) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetMesh.lua)
- [x] [`PhysObj:GetMeshConvexes`](https://gmodwiki.com/PhysObj:GetMeshConvexes) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetMeshConvexes.lua)
- [x] [`PhysObj:GetName`](https://gmodwiki.com/PhysObj:GetName) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetName.lua)
- [x] [`PhysObj:GetPos`](https://gmodwiki.com/PhysObj:GetPos) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetPos.lua)
- [x] [`PhysObj:GetPositionMatrix`](https://gmodwiki.com/PhysObj:GetPositionMatrix) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetPositionMatrix.lua)
- [x] [`PhysObj:GetRotDamping`](https://gmodwiki.com/PhysObj:GetRotDamping) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetRotDamping.lua)
- [x] [`PhysObj:GetShadowAngles`](https://gmodwiki.com/PhysObj:GetShadowAngles) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetShadowAngles.lua)
- [x] [`PhysObj:GetShadowPos`](https://gmodwiki.com/PhysObj:GetShadowPos) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetShadowPos.lua)
- [x] [`PhysObj:GetSpeedDamping`](https://gmodwiki.com/PhysObj:GetSpeedDamping) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetSpeedDamping.lua)
- [x] [`PhysObj:GetStress`](https://gmodwiki.com/PhysObj:GetStress) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetStress.lua)
- [x] [`PhysObj:GetSurfaceArea`](https://gmodwiki.com/PhysObj:GetSurfaceArea) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetSurfaceArea.lua)
- [x] [`PhysObj:GetVelocity`](https://gmodwiki.com/PhysObj:GetVelocity) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetVelocity.lua)
- [x] [`PhysObj:GetVelocityAtPoint`](https://gmodwiki.com/PhysObj:GetVelocityAtPoint) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetVelocityAtPoint.lua)
- [x] [`PhysObj:GetVolume`](https://gmodwiki.com/PhysObj:GetVolume) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/GetVolume.lua)
- [x] [`PhysObj:HasGameFlag`](https://gmodwiki.com/PhysObj:HasGameFlag) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/HasGameFlag.lua)
- [x] [`PhysObj:IsAsleep`](https://gmodwiki.com/PhysObj:IsAsleep) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/IsAsleep.lua)
- [x] [`PhysObj:IsCollisionEnabled`](https://gmodwiki.com/PhysObj:IsCollisionEnabled) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/IsCollisionEnabled.lua)
- [x] [`PhysObj:IsDragEnabled`](https://gmodwiki.com/PhysObj:IsDragEnabled) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/IsDragEnabled.lua)
- [x] [`PhysObj:IsGravityEnabled`](https://gmodwiki.com/PhysObj:IsGravityEnabled) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/IsGravityEnabled.lua)
- [x] [`PhysObj:IsMotionEnabled`](https://gmodwiki.com/PhysObj:IsMotionEnabled) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/IsMotionEnabled.lua)
- [x] [`PhysObj:IsMoveable`](https://gmodwiki.com/PhysObj:IsMoveable) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/IsMoveable.lua)
- [x] [`PhysObj:IsPenetrating`](https://gmodwiki.com/PhysObj:IsPenetrating) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/IsPenetrating.lua)
- [x] [`PhysObj:IsValid`](https://gmodwiki.com/PhysObj:IsValid) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/IsValid.lua)
- [x] [`PhysObj:LocalToWorld`](https://gmodwiki.com/PhysObj:LocalToWorld) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/LocalToWorld.lua)
- [x] [`PhysObj:LocalToWorldVector`](https://gmodwiki.com/PhysObj:LocalToWorldVector) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/LocalToWorldVector.lua)
- [x] [`PhysObj:OutputDebugInfo`](https://gmodwiki.com/PhysObj:OutputDebugInfo) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/OutputDebugInfo.lua)
- [x] [`PhysObj:RecheckCollisionFilter`](https://gmodwiki.com/PhysObj:RecheckCollisionFilter) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/RecheckCollisionFilter.lua)
- [x] [`PhysObj:RotateAroundAxis`](https://gmodwiki.com/PhysObj:RotateAroundAxis) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/RotateAroundAxis.lua)
- [x] [`PhysObj:SetAngleDragCoefficient`](https://gmodwiki.com/PhysObj:SetAngleDragCoefficient) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/SetAngleDragCoefficient.lua)
- [x] [`PhysObj:SetAngles`](https://gmodwiki.com/PhysObj:SetAngles) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/SetAngles.lua)
- [x] [`PhysObj:SetAngleVelocity`](https://gmodwiki.com/PhysObj:SetAngleVelocity) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/SetAngleVelocity.lua)
- [x] [`PhysObj:SetAngleVelocityInstantaneous`](https://gmodwiki.com/PhysObj:SetAngleVelocityInstantaneous) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/SetAngleVelocityInstantaneous.lua)
- [x] [`PhysObj:SetBuoyancyRatio`](https://gmodwiki.com/PhysObj:SetBuoyancyRatio) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/SetBuoyancyRatio.lua)
- [x] [`PhysObj:SetContents`](https://gmodwiki.com/PhysObj:SetContents) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/SetContents.lua)
- [x] [`PhysObj:SetDamping`](https://gmodwiki.com/PhysObj:SetDamping) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/SetDamping.lua)
- [x] [`PhysObj:SetDragCoefficient`](https://gmodwiki.com/PhysObj:SetDragCoefficient) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/SetDragCoefficient.lua)
- [x] [`PhysObj:SetInertia`](https://gmodwiki.com/PhysObj:SetInertia) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/SetInertia.lua)
- [x] [`PhysObj:SetMass`](https://gmodwiki.com/PhysObj:SetMass) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/SetMass.lua)
- [x] [`PhysObj:SetMaterial`](https://gmodwiki.com/PhysObj:SetMaterial) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/SetMaterial.lua)
- [x] [`PhysObj:SetPos`](https://gmodwiki.com/PhysObj:SetPos) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/SetPos.lua)
- [x] [`PhysObj:SetVelocity`](https://gmodwiki.com/PhysObj:SetVelocity) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/SetVelocity.lua)
- [x] [`PhysObj:SetVelocityInstantaneous`](https://gmodwiki.com/PhysObj:SetVelocityInstantaneous) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/SetVelocityInstantaneous.lua)
- [x] [`PhysObj:Sleep`](https://gmodwiki.com/PhysObj:Sleep) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/Sleep.lua)
- [x] [`PhysObj:UpdateShadow`](https://gmodwiki.com/PhysObj:UpdateShadow) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/UpdateShadow.lua)
- [x] [`PhysObj:Wake`](https://gmodwiki.com/PhysObj:Wake) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/Wake.lua)
- [x] [`PhysObj:WorldToLocal`](https://gmodwiki.com/PhysObj:WorldToLocal) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/WorldToLocal.lua)
- [x] [`PhysObj:WorldToLocalVector`](https://gmodwiki.com/PhysObj:WorldToLocalVector) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/physobj/WorldToLocalVector.lua)

</details>

<details id="classes-ctakedamageinfo">
<summary><b>CTakeDamageInfo</b> · 33/33 · 100% · ✅</summary>

- [x] [`CTakeDamageInfo:AddDamage`](https://gmodwiki.com/CTakeDamageInfo:AddDamage) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/AddDamage.lua)
- [x] [`CTakeDamageInfo:GetAmmoType`](https://gmodwiki.com/CTakeDamageInfo:GetAmmoType) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/GetAmmoType.lua)
- [x] [`CTakeDamageInfo:GetAttacker`](https://gmodwiki.com/CTakeDamageInfo:GetAttacker) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/GetAttacker.lua)
- [x] [`CTakeDamageInfo:GetBaseDamage`](https://gmodwiki.com/CTakeDamageInfo:GetBaseDamage) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/GetBaseDamage.lua)
- [x] [`CTakeDamageInfo:GetDamage`](https://gmodwiki.com/CTakeDamageInfo:GetDamage) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/GetDamage.lua)
- [x] [`CTakeDamageInfo:GetDamageBonus`](https://gmodwiki.com/CTakeDamageInfo:GetDamageBonus) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/GetDamageBonus.lua)
- [x] [`CTakeDamageInfo:GetDamageCustom`](https://gmodwiki.com/CTakeDamageInfo:GetDamageCustom) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/GetDamageCustom.lua)
- [x] [`CTakeDamageInfo:GetDamageForce`](https://gmodwiki.com/CTakeDamageInfo:GetDamageForce) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/GetDamageForce.lua)
- [x] [`CTakeDamageInfo:GetDamagePosition`](https://gmodwiki.com/CTakeDamageInfo:GetDamagePosition) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/GetDamagePosition.lua)
- [x] [`CTakeDamageInfo:GetDamageType`](https://gmodwiki.com/CTakeDamageInfo:GetDamageType) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/GetDamageType.lua)
- [x] [`CTakeDamageInfo:GetInflictor`](https://gmodwiki.com/CTakeDamageInfo:GetInflictor) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/GetInflictor.lua)
- [x] [`CTakeDamageInfo:GetMaxDamage`](https://gmodwiki.com/CTakeDamageInfo:GetMaxDamage) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/GetMaxDamage.lua)
- [x] [`CTakeDamageInfo:GetReportedPosition`](https://gmodwiki.com/CTakeDamageInfo:GetReportedPosition) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/GetReportedPosition.lua)
- [x] [`CTakeDamageInfo:GetWeapon`](https://gmodwiki.com/CTakeDamageInfo:GetWeapon) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/GetWeapon.lua)
- [x] [`CTakeDamageInfo:IsBulletDamage`](https://gmodwiki.com/CTakeDamageInfo:IsBulletDamage) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/IsBulletDamage.lua)
- [x] [`CTakeDamageInfo:IsDamageType`](https://gmodwiki.com/CTakeDamageInfo:IsDamageType) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/IsDamageType.lua)
- [x] [`CTakeDamageInfo:IsExplosionDamage`](https://gmodwiki.com/CTakeDamageInfo:IsExplosionDamage) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/IsExplosionDamage.lua)
- [x] [`CTakeDamageInfo:IsFallDamage`](https://gmodwiki.com/CTakeDamageInfo:IsFallDamage) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/IsFallDamage.lua)
- [x] [`CTakeDamageInfo:ScaleDamage`](https://gmodwiki.com/CTakeDamageInfo:ScaleDamage) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/ScaleDamage.lua)
- [x] [`CTakeDamageInfo:SetAmmoType`](https://gmodwiki.com/CTakeDamageInfo:SetAmmoType) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/SetAmmoType.lua)
- [x] [`CTakeDamageInfo:SetAttacker`](https://gmodwiki.com/CTakeDamageInfo:SetAttacker) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/SetAttacker.lua)
- [x] [`CTakeDamageInfo:SetBaseDamage`](https://gmodwiki.com/CTakeDamageInfo:SetBaseDamage) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/SetBaseDamage.lua)
- [x] [`CTakeDamageInfo:SetDamage`](https://gmodwiki.com/CTakeDamageInfo:SetDamage) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/SetDamage.lua)
- [x] [`CTakeDamageInfo:SetDamageBonus`](https://gmodwiki.com/CTakeDamageInfo:SetDamageBonus) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/SetDamageBonus.lua)
- [x] [`CTakeDamageInfo:SetDamageCustom`](https://gmodwiki.com/CTakeDamageInfo:SetDamageCustom) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/SetDamageCustom.lua)
- [x] [`CTakeDamageInfo:SetDamageForce`](https://gmodwiki.com/CTakeDamageInfo:SetDamageForce) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/SetDamageForce.lua)
- [x] [`CTakeDamageInfo:SetDamagePosition`](https://gmodwiki.com/CTakeDamageInfo:SetDamagePosition) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/SetDamagePosition.lua)
- [x] [`CTakeDamageInfo:SetDamageType`](https://gmodwiki.com/CTakeDamageInfo:SetDamageType) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/SetDamageType.lua)
- [x] [`CTakeDamageInfo:SetInflictor`](https://gmodwiki.com/CTakeDamageInfo:SetInflictor) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/SetInflictor.lua)
- [x] [`CTakeDamageInfo:SetMaxDamage`](https://gmodwiki.com/CTakeDamageInfo:SetMaxDamage) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/SetMaxDamage.lua)
- [x] [`CTakeDamageInfo:SetReportedPosition`](https://gmodwiki.com/CTakeDamageInfo:SetReportedPosition) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/SetReportedPosition.lua)
- [x] [`CTakeDamageInfo:SetWeapon`](https://gmodwiki.com/CTakeDamageInfo:SetWeapon) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/SetWeapon.lua)
- [x] [`CTakeDamageInfo:SubtractDamage`](https://gmodwiki.com/CTakeDamageInfo:SubtractDamage) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/ctakedamageinfo/SubtractDamage.lua)

</details>

<details id="classes-file">
<summary><b>File</b> · 28/28 · 100% · ✅</summary>

- [x] [`File:Close`](https://gmodwiki.com/File:Close) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/Close.lua)
- [x] [`File:EndOfFile`](https://gmodwiki.com/File:EndOfFile) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/EndOfFile.lua)
- [x] [`File:Flush`](https://gmodwiki.com/File:Flush) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/Flush.lua)
- [x] [`File:Read`](https://gmodwiki.com/File:Read) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/Read.lua)
- [x] [`File:ReadBool`](https://gmodwiki.com/File:ReadBool) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/ReadBool.lua)
- [x] [`File:ReadByte`](https://gmodwiki.com/File:ReadByte) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/ReadByte.lua)
- [x] [`File:ReadDouble`](https://gmodwiki.com/File:ReadDouble) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/ReadDouble.lua)
- [x] [`File:ReadFloat`](https://gmodwiki.com/File:ReadFloat) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/ReadFloat.lua)
- [x] [`File:ReadLine`](https://gmodwiki.com/File:ReadLine) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/ReadLine.lua)
- [x] [`File:ReadLong`](https://gmodwiki.com/File:ReadLong) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/ReadLong.lua)
- [x] [`File:ReadShort`](https://gmodwiki.com/File:ReadShort) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/ReadShort.lua)
- [x] [`File:ReadUInt64`](https://gmodwiki.com/File:ReadUInt64) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/ReadUInt64.lua)
- [x] [`File:ReadULong`](https://gmodwiki.com/File:ReadULong) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/ReadULong.lua)
- [x] [`File:ReadUShort`](https://gmodwiki.com/File:ReadUShort) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/ReadUShort.lua)
- [x] [`File:Seek`](https://gmodwiki.com/File:Seek) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/Seek.lua)
- [x] [`File:Size`](https://gmodwiki.com/File:Size) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/Size.lua)
- [x] [`File:Skip`](https://gmodwiki.com/File:Skip) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/Skip.lua)
- [x] [`File:Tell`](https://gmodwiki.com/File:Tell) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/Tell.lua)
- [x] [`File:Write`](https://gmodwiki.com/File:Write) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/Write.lua)
- [x] [`File:WriteBool`](https://gmodwiki.com/File:WriteBool) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/WriteBool.lua)
- [x] [`File:WriteByte`](https://gmodwiki.com/File:WriteByte) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/WriteByte.lua)
- [x] [`File:WriteDouble`](https://gmodwiki.com/File:WriteDouble) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/WriteDouble.lua)
- [x] [`File:WriteFloat`](https://gmodwiki.com/File:WriteFloat) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/WriteFloat.lua)
- [x] [`File:WriteLong`](https://gmodwiki.com/File:WriteLong) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/WriteLong.lua)
- [x] [`File:WriteShort`](https://gmodwiki.com/File:WriteShort) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/WriteShort.lua)
- [x] [`File:WriteUInt64`](https://gmodwiki.com/File:WriteUInt64) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/WriteUInt64.lua)
- [x] [`File:WriteULong`](https://gmodwiki.com/File:WriteULong) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/WriteULong.lua)
- [x] [`File:WriteUShort`](https://gmodwiki.com/File:WriteUShort) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/file/WriteUShort.lua)

</details>

<details id="classes-angle">
<summary><b>Angle</b> · 18/18 · 100% · ✅</summary>

- [x] [`Angle:Add`](https://gmodwiki.com/Angle:Add) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/angle/Add.lua)
- [x] [`Angle:Div`](https://gmodwiki.com/Angle:Div) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/angle/Div.lua)
- [x] [`Angle:Forward`](https://gmodwiki.com/Angle:Forward) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/angle/Forward.lua)
- [x] [`Angle:IsEqualTol`](https://gmodwiki.com/Angle:IsEqualTol) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/angle/IsEqualTo.lua)
- [x] [`Angle:IsZero`](https://gmodwiki.com/Angle:IsZero) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/angle/IsZero.lua)
- [x] [`Angle:Mul`](https://gmodwiki.com/Angle:Mul) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/angle/Mul.lua)
- [x] [`Angle:Normalize`](https://gmodwiki.com/Angle:Normalize) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/angle/Normalize.lua)
- [x] [`Angle:Random`](https://gmodwiki.com/Angle:Random) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/angle/Random.lua)
- [x] [`Angle:Right`](https://gmodwiki.com/Angle:Right) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/angle/Right.lua)
- [x] [`Angle:RotateAroundAxis`](https://gmodwiki.com/Angle:RotateAroundAxis) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/angle/RotateAroundAxis.lua)
- [x] [`Angle:Set`](https://gmodwiki.com/Angle:Set) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/angle/Set.lua)
- [x] [`Angle:SetUnpacked`](https://gmodwiki.com/Angle:SetUnpacked) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/angle/SetUnpacked.lua)
- [x] [`Angle:SnapTo`](https://gmodwiki.com/Angle:SnapTo) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/angle/SnapTo.lua)
- [x] [`Angle:Sub`](https://gmodwiki.com/Angle:Sub) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/angle/Sub.lua)
- [x] [`Angle:ToTable`](https://gmodwiki.com/Angle:ToTable) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/angle/ToTable.lua)
- [x] [`Angle:Unpack`](https://gmodwiki.com/Angle:Unpack) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/angle/Unpack.lua)
- [x] [`Angle:Up`](https://gmodwiki.com/Angle:Up) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/angle/Up.lua)
- [x] [`Angle:Zero`](https://gmodwiki.com/Angle:Zero) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/angle/Zero.lua)

</details>

<details id="classes-crecipientfilter">
<summary><b>CRecipientFilter</b> · 16/16 · 100% · ✅</summary>

- [x] [`CRecipientFilter:AddAllPlayers`](https://gmodwiki.com/CRecipientFilter:AddAllPlayers) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/crecipientfilter/AddAllPlayers.lua)
- [x] [`CRecipientFilter:AddPAS`](https://gmodwiki.com/CRecipientFilter:AddPAS) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/crecipientfilter/AddPAS.lua)
- [x] [`CRecipientFilter:AddPlayer`](https://gmodwiki.com/CRecipientFilter:AddPlayer) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/crecipientfilter/AddPlayer.lua)
- [x] [`CRecipientFilter:AddPlayers`](https://gmodwiki.com/CRecipientFilter:AddPlayers) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/crecipientfilter/AddPlayers.lua)
- [x] [`CRecipientFilter:AddPVS`](https://gmodwiki.com/CRecipientFilter:AddPVS) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/crecipientfilter/AddPVS.lua)
- [x] [`CRecipientFilter:AddRecipientsByTeam`](https://gmodwiki.com/CRecipientFilter:AddRecipientsByTeam) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/crecipientfilter/AddRecipientsByTeam.lua)
- [x] [`CRecipientFilter:GetCount`](https://gmodwiki.com/CRecipientFilter:GetCount) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/crecipientfilter/GetCount.lua)
- [x] [`CRecipientFilter:GetPlayers`](https://gmodwiki.com/CRecipientFilter:GetPlayers) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/crecipientfilter/GetPlayers.lua)
- [x] [`CRecipientFilter:RemoveAllPlayers`](https://gmodwiki.com/CRecipientFilter:RemoveAllPlayers) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/crecipientfilter/RemoveAllPlayers.lua)
- [x] [`CRecipientFilter:RemoveMismatchedPlayers`](https://gmodwiki.com/CRecipientFilter:RemoveMismatchedPlayers) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/crecipientfilter/RemoveMismatchedPlayers.lua)
- [x] [`CRecipientFilter:RemovePAS`](https://gmodwiki.com/CRecipientFilter:RemovePAS) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/crecipientfilter/RemovePAS.lua)
- [x] [`CRecipientFilter:RemovePlayer`](https://gmodwiki.com/CRecipientFilter:RemovePlayer) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/crecipientfilter/RemovePlayer.lua)
- [x] [`CRecipientFilter:RemovePlayers`](https://gmodwiki.com/CRecipientFilter:RemovePlayers) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/crecipientfilter/RemovePlayers.lua)
- [x] [`CRecipientFilter:RemovePVS`](https://gmodwiki.com/CRecipientFilter:RemovePVS) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/crecipientfilter/RemovePVS.lua)
- [x] [`CRecipientFilter:RemoveRecipientsByTeam`](https://gmodwiki.com/CRecipientFilter:RemoveRecipientsByTeam) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/crecipientfilter/RemoveRecipientsByTeam.lua)
- [x] [`CRecipientFilter:RemoveRecipientsNotOnTeam`](https://gmodwiki.com/CRecipientFilter:RemoveRecipientsNotOnTeam) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/crecipientfilter/RemoveRecipientsNotOnTeam.lua)

</details>

<details id="classes-convar">
<summary><b>ConVar</b> · 16/16 · 100% · ✅</summary>

- [x] [`ConVar:GetBool`](https://gmodwiki.com/ConVar:GetBool) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/convar/GetBool.lua)
- [x] [`ConVar:GetDefault`](https://gmodwiki.com/ConVar:GetDefault) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/convar/GetDefault.lua)
- [x] [`ConVar:GetFlags`](https://gmodwiki.com/ConVar:GetFlags) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/convar/GetFlags.lua)
- [x] [`ConVar:GetFloat`](https://gmodwiki.com/ConVar:GetFloat) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/convar/GetFloat.lua)
- [x] [`ConVar:GetHelpText`](https://gmodwiki.com/ConVar:GetHelpText) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/convar/GetHelpText.lua)
- [x] [`ConVar:GetInt`](https://gmodwiki.com/ConVar:GetInt) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/convar/GetInt.lua)
- [x] [`ConVar:GetMax`](https://gmodwiki.com/ConVar:GetMax) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/convar/GetMax.lua)
- [x] [`ConVar:GetMin`](https://gmodwiki.com/ConVar:GetMin) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/convar/GetMin.lua)
- [x] [`ConVar:GetName`](https://gmodwiki.com/ConVar:GetName) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/convar/GetName.lua)
- [x] [`ConVar:GetString`](https://gmodwiki.com/ConVar:GetString) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/convar/GetString.lua)
- [x] [`ConVar:IsFlagSet`](https://gmodwiki.com/ConVar:IsFlagSet) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/convar/IsFlagSet.lua)
- [x] [`ConVar:Revert`](https://gmodwiki.com/ConVar:Revert) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/convar/Revert.lua)
- [x] [`ConVar:SetBool`](https://gmodwiki.com/ConVar:SetBool) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/convar/SetBool.lua)
- [x] [`ConVar:SetFloat`](https://gmodwiki.com/ConVar:SetFloat) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/convar/SetFloat.lua)
- [x] [`ConVar:SetInt`](https://gmodwiki.com/ConVar:SetInt) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/convar/SetInt.lua)
- [x] [`ConVar:SetString`](https://gmodwiki.com/ConVar:SetString) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/convar/SetString.lua)

</details>

<details id="classes-stack">
<summary><b>Stack</b> · 5/5 · 100% · ✅</summary>

- [x] [`Stack:Pop`](https://gmodwiki.com/Stack:Pop) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/stack/Pop.lua)
- [x] [`Stack:PopMulti`](https://gmodwiki.com/Stack:PopMulti) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/stack/PopMulti.lua)
- [x] [`Stack:Push`](https://gmodwiki.com/Stack:Push) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/stack/Push.lua)
- [x] [`Stack:Size`](https://gmodwiki.com/Stack:Size) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/stack/Size.lua)
- [x] [`Stack:Top`](https://gmodwiki.com/Stack:Top) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/stack/Top.lua)

</details>

<details id="classes-vector">
<summary><b>Vector</b> · 31/33 · 94% · 🔵 Very Easy</summary>

- [ ] [`Vector:DotProduct`](https://gmodwiki.com/Vector:DotProduct) · ⚠️ deprecated
- [ ] [`Vector:ToColor`](https://gmodwiki.com/Vector:ToColor)

<details>
<summary>✅ 31 tested</summary>

- [x] [`Vector:Add`](https://gmodwiki.com/Vector:Add) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/Add.lua)
- [x] [`Vector:Angle`](https://gmodwiki.com/Vector:Angle) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/Angle.lua)
- [x] [`Vector:AngleEx`](https://gmodwiki.com/Vector:AngleEx) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/AngleEx.lua)
- [x] [`Vector:Cross`](https://gmodwiki.com/Vector:Cross) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/Cross.lua)
- [x] [`Vector:Distance`](https://gmodwiki.com/Vector:Distance) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/Distance.lua)
- [x] [`Vector:Distance2D`](https://gmodwiki.com/Vector:Distance2D) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/Distance2D.lua)
- [x] [`Vector:Distance2DSqr`](https://gmodwiki.com/Vector:Distance2DSqr) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/Distance2DSqr.lua)
- [x] [`Vector:DistToSqr`](https://gmodwiki.com/Vector:DistToSqr) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/DistToSqr.lua)
- [x] [`Vector:Div`](https://gmodwiki.com/Vector:Div) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/Div.lua)
- [x] [`Vector:Dot`](https://gmodwiki.com/Vector:Dot) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/Dot.lua)
- [x] [`Vector:GetNegated`](https://gmodwiki.com/Vector:GetNegated) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/GetNegated.lua)
- [x] [`Vector:GetNormal`](https://gmodwiki.com/Vector:GetNormal) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/GetNormal.lua) · ⚠️ deprecated
- [x] [`Vector:GetNormalized`](https://gmodwiki.com/Vector:GetNormalized) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/GetNormalized.lua)
- [x] [`Vector:IsEqualTol`](https://gmodwiki.com/Vector:IsEqualTol) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/IsEqualTol.lua)
- [x] [`Vector:IsZero`](https://gmodwiki.com/Vector:IsZero) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/IsZero.lua)
- [x] [`Vector:Length`](https://gmodwiki.com/Vector:Length) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/Length.lua)
- [x] [`Vector:Length2D`](https://gmodwiki.com/Vector:Length2D) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/Length2D.lua)
- [x] [`Vector:Length2DSqr`](https://gmodwiki.com/Vector:Length2DSqr) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/Length2DSqr.lua)
- [x] [`Vector:LengthSqr`](https://gmodwiki.com/Vector:LengthSqr) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/LengthSqr.lua)
- [x] [`Vector:Mul`](https://gmodwiki.com/Vector:Mul) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/Mul.lua)
- [x] [`Vector:Negate`](https://gmodwiki.com/Vector:Negate) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/Negate.lua)
- [x] [`Vector:Normalize`](https://gmodwiki.com/Vector:Normalize) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/Normalize.lua)
- [x] [`Vector:Random`](https://gmodwiki.com/Vector:Random) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/Random.lua)
- [x] [`Vector:Rotate`](https://gmodwiki.com/Vector:Rotate) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/Rotate.lua)
- [x] [`Vector:Set`](https://gmodwiki.com/Vector:Set) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/Set.lua)
- [x] [`Vector:SetUnpacked`](https://gmodwiki.com/Vector:SetUnpacked) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/SetUnpacked.lua)
- [x] [`Vector:Sub`](https://gmodwiki.com/Vector:Sub) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/Sub.lua)
- [x] [`Vector:ToTable`](https://gmodwiki.com/Vector:ToTable) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/ToTable.lua)
- [x] [`Vector:Unpack`](https://gmodwiki.com/Vector:Unpack) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/Unpack.lua)
- [x] [`Vector:WithinAABox`](https://gmodwiki.com/Vector:WithinAABox) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/WithinAABox.lua)
- [x] [`Vector:Zero`](https://gmodwiki.com/Vector:Zero) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/vector/Zero.lua)

</details>

</details>

<details id="classes-cusercmd">
<summary><b>CUserCmd</b> · 18/27 · 67% · 🟢 Easy</summary>

- [ ] [`CUserCmd:SetButtons`](https://gmodwiki.com/CUserCmd:SetButtons)
- [ ] [`CUserCmd:SetForwardMove`](https://gmodwiki.com/CUserCmd:SetForwardMove)
- [ ] [`CUserCmd:SetImpulse`](https://gmodwiki.com/CUserCmd:SetImpulse)
- [ ] [`CUserCmd:SetMouseWheel`](https://gmodwiki.com/CUserCmd:SetMouseWheel)
- [ ] [`CUserCmd:SetMouseX`](https://gmodwiki.com/CUserCmd:SetMouseX)
- [ ] [`CUserCmd:SetMouseY`](https://gmodwiki.com/CUserCmd:SetMouseY)
- [ ] [`CUserCmd:SetSideMove`](https://gmodwiki.com/CUserCmd:SetSideMove)
- [ ] [`CUserCmd:SetUpMove`](https://gmodwiki.com/CUserCmd:SetUpMove)
- [ ] [`CUserCmd:SetViewAngles`](https://gmodwiki.com/CUserCmd:SetViewAngles)

<details>
<summary>✅ 18 tested</summary>

- [x] [`CUserCmd:AddKey`](https://gmodwiki.com/CUserCmd:AddKey) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/cusercmd/AddKey.lua)
- [x] [`CUserCmd:ClearButtons`](https://gmodwiki.com/CUserCmd:ClearButtons) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/cusercmd/ClearButtons.lua)
- [x] [`CUserCmd:ClearMovement`](https://gmodwiki.com/CUserCmd:ClearMovement) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/cusercmd/ClearMovement.lua)
- [x] [`CUserCmd:CommandNumber`](https://gmodwiki.com/CUserCmd:CommandNumber) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/cusercmd/CommandNumber.lua)
- [x] [`CUserCmd:GetButtons`](https://gmodwiki.com/CUserCmd:GetButtons) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/cusercmd/GetButtons.lua)
- [x] [`CUserCmd:GetForwardMove`](https://gmodwiki.com/CUserCmd:GetForwardMove) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/cusercmd/GetForwardMove.lua)
- [x] [`CUserCmd:GetImpulse`](https://gmodwiki.com/CUserCmd:GetImpulse) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/cusercmd/GetImpulse.lua)
- [x] [`CUserCmd:GetMouseWheel`](https://gmodwiki.com/CUserCmd:GetMouseWheel) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/cusercmd/GetMouseWheel.lua)
- [x] [`CUserCmd:GetMouseX`](https://gmodwiki.com/CUserCmd:GetMouseX) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/cusercmd/GetMouseX.lua)
- [x] [`CUserCmd:GetMouseY`](https://gmodwiki.com/CUserCmd:GetMouseY) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/cusercmd/GetMouseY.lua)
- [x] [`CUserCmd:GetSideMove`](https://gmodwiki.com/CUserCmd:GetSideMove) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/cusercmd/GetSideMove.lua)
- [x] [`CUserCmd:GetUpMove`](https://gmodwiki.com/CUserCmd:GetUpMove) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/cusercmd/GetUpMove.lua)
- [x] [`CUserCmd:GetViewAngles`](https://gmodwiki.com/CUserCmd:GetViewAngles) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/cusercmd/GetViewAngles.lua)
- [x] [`CUserCmd:IsForced`](https://gmodwiki.com/CUserCmd:IsForced) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/cusercmd/IsForced.lua)
- [x] [`CUserCmd:KeyDown`](https://gmodwiki.com/CUserCmd:KeyDown) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/cusercmd/KeyDown.lua)
- [x] [`CUserCmd:RemoveKey`](https://gmodwiki.com/CUserCmd:RemoveKey) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/cusercmd/RemoveKey.lua)
- [x] [`CUserCmd:SelectWeapon`](https://gmodwiki.com/CUserCmd:SelectWeapon) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/cusercmd/SelectWeapon.lua)
- [x] [`CUserCmd:TickCount`](https://gmodwiki.com/CUserCmd:TickCount) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/cusercmd/TickCount.lua)

</details>

</details>

<details id="classes-color">
<summary><b>Color</b> · 6/28 · 21% · 🔵 Very Easy</summary>

- [ ] [`COLOR:AddBlackness`](https://gmodwiki.com/COLOR:AddBlackness)
- [ ] [`COLOR:AddBrightness`](https://gmodwiki.com/COLOR:AddBrightness)
- [ ] [`COLOR:AddHue`](https://gmodwiki.com/COLOR:AddHue)
- [ ] [`COLOR:AddLightness`](https://gmodwiki.com/COLOR:AddLightness)
- [ ] [`COLOR:AddSaturation`](https://gmodwiki.com/COLOR:AddSaturation)
- [ ] [`COLOR:AddWhiteness`](https://gmodwiki.com/COLOR:AddWhiteness)
- [ ] [`Color:Copy`](https://gmodwiki.com/Color:Copy)
- [ ] [`COLOR:GetBlackness`](https://gmodwiki.com/COLOR:GetBlackness)
- [ ] [`COLOR:GetBrightness`](https://gmodwiki.com/COLOR:GetBrightness)
- [ ] [`COLOR:GetHue`](https://gmodwiki.com/COLOR:GetHue)
- [ ] [`COLOR:GetLightness`](https://gmodwiki.com/COLOR:GetLightness)
- [ ] [`COLOR:GetSaturation`](https://gmodwiki.com/COLOR:GetSaturation)
- [ ] [`COLOR:GetWhiteness`](https://gmodwiki.com/COLOR:GetWhiteness)
- [ ] [`Color:Lerp`](https://gmodwiki.com/Color:Lerp)
- [ ] [`COLOR:SetBlackness`](https://gmodwiki.com/COLOR:SetBlackness)
- [ ] [`COLOR:SetBrightness`](https://gmodwiki.com/COLOR:SetBrightness)
- [ ] [`COLOR:SetHue`](https://gmodwiki.com/COLOR:SetHue)
- [ ] [`COLOR:SetLightness`](https://gmodwiki.com/COLOR:SetLightness)
- [ ] [`COLOR:SetSaturation`](https://gmodwiki.com/COLOR:SetSaturation)
- [ ] [`COLOR:SetWhiteness`](https://gmodwiki.com/COLOR:SetWhiteness)
- [ ] [`Color:ToHex`](https://gmodwiki.com/Color:ToHex)
- [ ] [`COLOR:ToHWB`](https://gmodwiki.com/COLOR:ToHWB)

<details>
<summary>✅ 6 tested</summary>

- [x] [`Color:SetUnpacked`](https://gmodwiki.com/Color:SetUnpacked) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/color/SetUnpacked.lua)
- [x] [`Color:ToHSL`](https://gmodwiki.com/Color:ToHSL) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/color/ToHSL.lua)
- [x] [`Color:ToHSV`](https://gmodwiki.com/Color:ToHSV) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/color/ToHSV.lua)
- [x] [`Color:ToTable`](https://gmodwiki.com/Color:ToTable) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/color/ToTable.lua)
- [x] [`Color:ToVector`](https://gmodwiki.com/Color:ToVector) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/color/ToVector.lua)
- [x] [`Color:Unpack`](https://gmodwiki.com/Color:Unpack) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/color/Unpack.lua)

</details>

</details>

<details id="classes-entity-2">
<summary><b>Entity</b> · 65/517 · 13% · 🔴 Hard</summary>

- [ ] [`Entity:AddCallback`](https://gmodwiki.com/Entity:AddCallback)
- [ ] [`Entity:AddGesture`](https://gmodwiki.com/Entity:AddGesture)
- [ ] [`Entity:AddGestureSequence`](https://gmodwiki.com/Entity:AddGestureSequence)
- [ ] [`Entity:AddLayeredSequence`](https://gmodwiki.com/Entity:AddLayeredSequence)
- [ ] [`Entity:AddSpawnFlags`](https://gmodwiki.com/Entity:AddSpawnFlags)
- [ ] [`Entity:AddToMotionController`](https://gmodwiki.com/Entity:AddToMotionController)
- [ ] [`Entity:Alive`](https://gmodwiki.com/Entity:Alive)
- [ ] [`Entity:BoundingRadius`](https://gmodwiki.com/Entity:BoundingRadius)
- [ ] [`Entity:CallDTVarProxies`](https://gmodwiki.com/Entity:CallDTVarProxies)
- [ ] [`Entity:CallOnRemove`](https://gmodwiki.com/Entity:CallOnRemove)
- [ ] [`Entity:ClearAllOutputs`](https://gmodwiki.com/Entity:ClearAllOutputs)
- [ ] [`Entity:ClearPoseParameters`](https://gmodwiki.com/Entity:ClearPoseParameters)
- [ ] [`Entity:CollisionRulesChanged`](https://gmodwiki.com/Entity:CollisionRulesChanged)
- [ ] [`Entity:CreatedByMap`](https://gmodwiki.com/Entity:CreatedByMap)
- [ ] [`Entity:DeleteOnRemove`](https://gmodwiki.com/Entity:DeleteOnRemove)
- [ ] [`Entity:Dissolve`](https://gmodwiki.com/Entity:Dissolve)
- [ ] [`Entity:DontDeleteOnRemove`](https://gmodwiki.com/Entity:DontDeleteOnRemove)
- [ ] [`Entity:DrawShadow`](https://gmodwiki.com/Entity:DrawShadow)
- [ ] [`Entity:DropToFloor`](https://gmodwiki.com/Entity:DropToFloor)
- [ ] [`Entity:DTVar`](https://gmodwiki.com/Entity:DTVar) · 🔒 internal
- [ ] [`Entity:EmitSound`](https://gmodwiki.com/Entity:EmitSound) · 🐛 known bug
- [ ] [`Entity:EmitStepSound`](https://gmodwiki.com/Entity:EmitStepSound)
- [ ] [`Entity:EnableConstraints`](https://gmodwiki.com/Entity:EnableConstraints)
- [ ] [`Entity:EnableCustomCollisions`](https://gmodwiki.com/Entity:EnableCustomCollisions)
- [ ] [`Entity:EntIndex`](https://gmodwiki.com/Entity:EntIndex)
- [ ] [`Entity:Extinguish`](https://gmodwiki.com/Entity:Extinguish)
- [ ] [`Entity:EyeAngles`](https://gmodwiki.com/Entity:EyeAngles) · 🐛 known bug
- [ ] [`Entity:EyePos`](https://gmodwiki.com/Entity:EyePos)
- [ ] [`Entity:FindBodygroupByName`](https://gmodwiki.com/Entity:FindBodygroupByName)
- [ ] [`Entity:FindGestureLayer`](https://gmodwiki.com/Entity:FindGestureLayer)
- [ ] [`Entity:FindGestureSequenceLayer`](https://gmodwiki.com/Entity:FindGestureSequenceLayer)
- [ ] [`Entity:FindTransitionSequence`](https://gmodwiki.com/Entity:FindTransitionSequence)
- [ ] [`Entity:Fire`](https://gmodwiki.com/Entity:Fire)
- [ ] [`Entity:FireBullets`](https://gmodwiki.com/Entity:FireBullets)
- [ ] [`Entity:ForcePlayerDrop`](https://gmodwiki.com/Entity:ForcePlayerDrop)
- [ ] [`Entity:FrameAdvance`](https://gmodwiki.com/Entity:FrameAdvance)
- [ ] [`Entity:GetAbsVelocity`](https://gmodwiki.com/Entity:GetAbsVelocity)
- [ ] [`Entity:GetAngles`](https://gmodwiki.com/Entity:GetAngles) · 🐛 known bug
- [ ] [`Entity:GetAnimCount`](https://gmodwiki.com/Entity:GetAnimCount)
- [ ] [`Entity:GetAnimInfo`](https://gmodwiki.com/Entity:GetAnimInfo)
- [ ] [`Entity:GetAnimTimeInterval`](https://gmodwiki.com/Entity:GetAnimTimeInterval)
- [ ] [`Entity:GetBaseVelocity`](https://gmodwiki.com/Entity:GetBaseVelocity)
- [ ] [`Entity:GetBloodColor`](https://gmodwiki.com/Entity:GetBloodColor)
- [ ] [`Entity:GetBodygroup`](https://gmodwiki.com/Entity:GetBodygroup)
- [ ] [`Entity:GetBodygroupCount`](https://gmodwiki.com/Entity:GetBodygroupCount)
- [ ] [`Entity:GetBodygroupName`](https://gmodwiki.com/Entity:GetBodygroupName)
- [ ] [`Entity:GetBodyGroups`](https://gmodwiki.com/Entity:GetBodyGroups)
- [ ] [`Entity:GetBrushPlane`](https://gmodwiki.com/Entity:GetBrushPlane)
- [ ] [`Entity:GetBrushPlaneCount`](https://gmodwiki.com/Entity:GetBrushPlaneCount)
- [ ] [`Entity:GetBrushSurfaces`](https://gmodwiki.com/Entity:GetBrushSurfaces)
- [ ] [`Entity:GetCallbacks`](https://gmodwiki.com/Entity:GetCallbacks)
- [ ] [`Entity:GetClass`](https://gmodwiki.com/Entity:GetClass)
- [ ] [`Entity:GetCollisionBounds`](https://gmodwiki.com/Entity:GetCollisionBounds)
- [ ] [`Entity:GetCollisionGroup`](https://gmodwiki.com/Entity:GetCollisionGroup)
- [ ] [`Entity:GetColor`](https://gmodwiki.com/Entity:GetColor)
- [ ] [`Entity:GetColor4Part`](https://gmodwiki.com/Entity:GetColor4Part) · 🔒 internal
- [ ] [`Entity:GetConstrainedEntities`](https://gmodwiki.com/Entity:GetConstrainedEntities)
- [ ] [`Entity:GetConstrainedPhysObjects`](https://gmodwiki.com/Entity:GetConstrainedPhysObjects)
- [ ] [`Entity:GetCreationID`](https://gmodwiki.com/Entity:GetCreationID) · 🐛 known bug
- [ ] [`Entity:GetCreationTime`](https://gmodwiki.com/Entity:GetCreationTime) · 🐛 known bug
- [ ] [`Entity:GetCreator`](https://gmodwiki.com/Entity:GetCreator)
- [ ] [`Entity:GetCustomCollisionCheck`](https://gmodwiki.com/Entity:GetCustomCollisionCheck)
- [ ] [`Entity:GetCycle`](https://gmodwiki.com/Entity:GetCycle)
- [ ] [`Entity:GetDTAngle`](https://gmodwiki.com/Entity:GetDTAngle) · 🔒 internal
- [ ] [`Entity:GetDTBool`](https://gmodwiki.com/Entity:GetDTBool) · 🔒 internal
- [ ] [`Entity:GetDTEntity`](https://gmodwiki.com/Entity:GetDTEntity) · 🔒 internal
- [ ] [`Entity:GetDTFloat`](https://gmodwiki.com/Entity:GetDTFloat) · 🔒 internal
- [ ] [`Entity:GetDTInt`](https://gmodwiki.com/Entity:GetDTInt) · 🔒 internal
- [ ] [`Entity:GetDTString`](https://gmodwiki.com/Entity:GetDTString) · 🔒 internal
- [ ] [`Entity:GetDTVector`](https://gmodwiki.com/Entity:GetDTVector) · 🔒 internal
- [ ] [`Entity:GetEditingData`](https://gmodwiki.com/Entity:GetEditingData)
- [ ] [`Entity:GetEffects`](https://gmodwiki.com/Entity:GetEffects)
- [ ] [`Entity:GetEFlags`](https://gmodwiki.com/Entity:GetEFlags)
- [ ] [`Entity:GetElasticity`](https://gmodwiki.com/Entity:GetElasticity)
- [ ] [`Entity:GetFlags`](https://gmodwiki.com/Entity:GetFlags)
- [ ] [`Entity:GetFlexBounds`](https://gmodwiki.com/Entity:GetFlexBounds)
- [ ] [`Entity:GetFlexIDByName`](https://gmodwiki.com/Entity:GetFlexIDByName)
- [ ] [`Entity:GetFlexName`](https://gmodwiki.com/Entity:GetFlexName)
- [ ] [`Entity:GetFlexNum`](https://gmodwiki.com/Entity:GetFlexNum)
- [ ] [`Entity:GetFlexScale`](https://gmodwiki.com/Entity:GetFlexScale)
- [ ] [`Entity:GetFlexType`](https://gmodwiki.com/Entity:GetFlexType)
- [ ] [`Entity:GetFlexWeight`](https://gmodwiki.com/Entity:GetFlexWeight)
- [ ] [`Entity:GetForward`](https://gmodwiki.com/Entity:GetForward)
- [ ] [`Entity:GetFriction`](https://gmodwiki.com/Entity:GetFriction)
- [ ] [`Entity:GetGravity`](https://gmodwiki.com/Entity:GetGravity)
- [ ] [`Entity:GetGroundEntity`](https://gmodwiki.com/Entity:GetGroundEntity)
- [ ] [`Entity:GetGroundSpeedVelocity`](https://gmodwiki.com/Entity:GetGroundSpeedVelocity)
- [ ] [`Entity:GetHitBoxBone`](https://gmodwiki.com/Entity:GetHitBoxBone)
- [ ] [`Entity:GetHitBoxBounds`](https://gmodwiki.com/Entity:GetHitBoxBounds)
- [ ] [`Entity:GetHitBoxCount`](https://gmodwiki.com/Entity:GetHitBoxCount)
- [ ] [`Entity:GetHitBoxGroupCount`](https://gmodwiki.com/Entity:GetHitBoxGroupCount) · ⚠️ deprecated
- [ ] [`Entity:GetHitBoxHitGroup`](https://gmodwiki.com/Entity:GetHitBoxHitGroup)
- [ ] [`Entity:GetHitboxSet`](https://gmodwiki.com/Entity:GetHitboxSet)
- [ ] [`Entity:GetHitboxSetCount`](https://gmodwiki.com/Entity:GetHitboxSetCount)
- [ ] [`Entity:GetInternalVariable`](https://gmodwiki.com/Entity:GetInternalVariable)
- [ ] [`Entity:GetKeyValues`](https://gmodwiki.com/Entity:GetKeyValues)
- [ ] [`Entity:GetLayerCycle`](https://gmodwiki.com/Entity:GetLayerCycle)
- [ ] [`Entity:GetLayerDuration`](https://gmodwiki.com/Entity:GetLayerDuration)
- [ ] [`Entity:GetLayerPlaybackRate`](https://gmodwiki.com/Entity:GetLayerPlaybackRate)
- [ ] [`Entity:GetLayerSequence`](https://gmodwiki.com/Entity:GetLayerSequence)
- [ ] [`Entity:GetLayerWeight`](https://gmodwiki.com/Entity:GetLayerWeight)
- [ ] [`Entity:GetLifeState`](https://gmodwiki.com/Entity:GetLifeState)
- [ ] [`Entity:GetLightingOriginEntity`](https://gmodwiki.com/Entity:GetLightingOriginEntity)
- [ ] [`Entity:GetLocalAngularVelocity`](https://gmodwiki.com/Entity:GetLocalAngularVelocity)
- [ ] [`Entity:GetMaterial`](https://gmodwiki.com/Entity:GetMaterial) · 🐛 known bug
- [ ] [`Entity:GetMaterials`](https://gmodwiki.com/Entity:GetMaterials) · 🐛 known bug
- [ ] [`Entity:GetMaterialType`](https://gmodwiki.com/Entity:GetMaterialType)
- [ ] [`Entity:GetMaxHealth`](https://gmodwiki.com/Entity:GetMaxHealth)
- [ ] [`Entity:GetModel`](https://gmodwiki.com/Entity:GetModel) · 🐛 known bug
- [ ] [`Entity:GetModelBounds`](https://gmodwiki.com/Entity:GetModelBounds)
- [ ] [`Entity:GetModelContents`](https://gmodwiki.com/Entity:GetModelContents)
- [ ] [`Entity:GetModelRadius`](https://gmodwiki.com/Entity:GetModelRadius)
- [ ] [`Entity:GetModelRenderBounds`](https://gmodwiki.com/Entity:GetModelRenderBounds)
- [ ] [`Entity:GetModelScale`](https://gmodwiki.com/Entity:GetModelScale)
- [ ] [`Entity:GetMomentaryRotButtonPos`](https://gmodwiki.com/Entity:GetMomentaryRotButtonPos)
- [ ] [`Entity:GetMoveCollide`](https://gmodwiki.com/Entity:GetMoveCollide)
- [ ] [`Entity:GetMoveType`](https://gmodwiki.com/Entity:GetMoveType)
- [ ] [`Entity:GetName`](https://gmodwiki.com/Entity:GetName)
- [ ] [`Entity:GetNetworked2Angle`](https://gmodwiki.com/Entity:GetNetworked2Angle) · ⚠️ deprecated
- [ ] [`Entity:GetNetworked2Bool`](https://gmodwiki.com/Entity:GetNetworked2Bool) · ⚠️ deprecated
- [ ] [`Entity:GetNetworked2Entity`](https://gmodwiki.com/Entity:GetNetworked2Entity) · ⚠️ deprecated
- [ ] [`Entity:GetNetworked2Float`](https://gmodwiki.com/Entity:GetNetworked2Float) · ⚠️ deprecated
- [ ] [`Entity:GetNetworked2Int`](https://gmodwiki.com/Entity:GetNetworked2Int) · ⚠️ deprecated
- [ ] [`Entity:GetNetworked2String`](https://gmodwiki.com/Entity:GetNetworked2String) · ⚠️ deprecated
- [ ] [`Entity:GetNetworked2Var`](https://gmodwiki.com/Entity:GetNetworked2Var) · ⚠️ deprecated
- [ ] [`Entity:GetNetworked2VarProxy`](https://gmodwiki.com/Entity:GetNetworked2VarProxy) · ⚠️ deprecated
- [ ] [`Entity:GetNetworked2VarTable`](https://gmodwiki.com/Entity:GetNetworked2VarTable) · ⚠️ deprecated
- [ ] [`Entity:GetNetworked2Vector`](https://gmodwiki.com/Entity:GetNetworked2Vector) · ⚠️ deprecated
- [ ] [`Entity:GetNetworkedAngle`](https://gmodwiki.com/Entity:GetNetworkedAngle) · ⚠️ deprecated
- [ ] [`Entity:GetNetworkedBool`](https://gmodwiki.com/Entity:GetNetworkedBool) · ⚠️ deprecated
- [ ] [`Entity:GetNetworkedEntity`](https://gmodwiki.com/Entity:GetNetworkedEntity) · ⚠️ deprecated
- [ ] [`Entity:GetNetworkedFloat`](https://gmodwiki.com/Entity:GetNetworkedFloat) · ⚠️ deprecated
- [ ] [`Entity:GetNetworkedInt`](https://gmodwiki.com/Entity:GetNetworkedInt) · ⚠️ deprecated
- [ ] [`Entity:GetNetworkedString`](https://gmodwiki.com/Entity:GetNetworkedString) · ⚠️ deprecated
- [ ] [`Entity:GetNetworkedVar`](https://gmodwiki.com/Entity:GetNetworkedVar) · ⚠️ deprecated
- [ ] [`Entity:GetNetworkedVarProxy`](https://gmodwiki.com/Entity:GetNetworkedVarProxy) · 🪦 removed
- [ ] [`Entity:GetNetworkedVarTable`](https://gmodwiki.com/Entity:GetNetworkedVarTable) · ⚠️ deprecated
- [ ] [`Entity:GetNetworkedVector`](https://gmodwiki.com/Entity:GetNetworkedVector) · ⚠️ deprecated
- [ ] [`Entity:GetNetworkOrigin`](https://gmodwiki.com/Entity:GetNetworkOrigin)
- [ ] [`Entity:GetNetworkVars`](https://gmodwiki.com/Entity:GetNetworkVars)
- [ ] [`Entity:GetNoDraw`](https://gmodwiki.com/Entity:GetNoDraw)
- [ ] [`Entity:GetNumBodyGroups`](https://gmodwiki.com/Entity:GetNumBodyGroups)
- [ ] [`Entity:GetNumPoseParameters`](https://gmodwiki.com/Entity:GetNumPoseParameters)
- [ ] [`Entity:GetNW2Angle`](https://gmodwiki.com/Entity:GetNW2Angle)
- [ ] [`Entity:GetNW2Bool`](https://gmodwiki.com/Entity:GetNW2Bool)
- [ ] [`Entity:GetNW2Entity`](https://gmodwiki.com/Entity:GetNW2Entity)
- [ ] [`Entity:GetNW2Float`](https://gmodwiki.com/Entity:GetNW2Float)
- [ ] [`Entity:GetNW2Int`](https://gmodwiki.com/Entity:GetNW2Int)
- [ ] [`Entity:GetNW2String`](https://gmodwiki.com/Entity:GetNW2String)
- [ ] [`Entity:GetNW2Var`](https://gmodwiki.com/Entity:GetNW2Var)
- [ ] [`Entity:GetNW2VarProxy`](https://gmodwiki.com/Entity:GetNW2VarProxy)
- [ ] [`Entity:GetNW2VarTable`](https://gmodwiki.com/Entity:GetNW2VarTable) · 🐛 known bug
- [ ] [`Entity:GetNW2Vector`](https://gmodwiki.com/Entity:GetNW2Vector)
- [ ] [`Entity:GetNWAngle`](https://gmodwiki.com/Entity:GetNWAngle)
- [ ] [`Entity:GetNWBool`](https://gmodwiki.com/Entity:GetNWBool)
- [ ] [`Entity:GetNWEntity`](https://gmodwiki.com/Entity:GetNWEntity)
- [ ] [`Entity:GetNWFloat`](https://gmodwiki.com/Entity:GetNWFloat)
- [ ] [`Entity:GetNWInt`](https://gmodwiki.com/Entity:GetNWInt) · 🐛 known bug
- [ ] [`Entity:GetNWString`](https://gmodwiki.com/Entity:GetNWString)
- [ ] [`Entity:GetNWVarProxy`](https://gmodwiki.com/Entity:GetNWVarProxy) · 🪦 removed
- [ ] [`Entity:GetNWVarTable`](https://gmodwiki.com/Entity:GetNWVarTable)
- [ ] [`Entity:GetNWVector`](https://gmodwiki.com/Entity:GetNWVector)
- [ ] [`Entity:GetOwner`](https://gmodwiki.com/Entity:GetOwner)
- [ ] [`Entity:GetPersistent`](https://gmodwiki.com/Entity:GetPersistent)
- [ ] [`Entity:GetPhysicsAttacker`](https://gmodwiki.com/Entity:GetPhysicsAttacker)
- [ ] [`Entity:GetPhysicsObject`](https://gmodwiki.com/Entity:GetPhysicsObject)
- [ ] [`Entity:GetPhysicsObjectCount`](https://gmodwiki.com/Entity:GetPhysicsObjectCount)
- [ ] [`Entity:GetPhysicsObjectNum`](https://gmodwiki.com/Entity:GetPhysicsObjectNum)
- [ ] [`Entity:GetPlaybackRate`](https://gmodwiki.com/Entity:GetPlaybackRate)
- [ ] [`Entity:GetPos`](https://gmodwiki.com/Entity:GetPos)
- [ ] [`Entity:GetPoseParameter`](https://gmodwiki.com/Entity:GetPoseParameter)
- [ ] [`Entity:GetPoseParameterName`](https://gmodwiki.com/Entity:GetPoseParameterName)
- [ ] [`Entity:GetPoseParameterRange`](https://gmodwiki.com/Entity:GetPoseParameterRange)
- [ ] [`ENTITY:GetPreferredCarryAngles`](https://gmodwiki.com/ENTITY:GetPreferredCarryAngles)
- [ ] [`Entity:GetRagdollOwner`](https://gmodwiki.com/Entity:GetRagdollOwner)
- [ ] [`Entity:GetRenderFX`](https://gmodwiki.com/Entity:GetRenderFX)
- [ ] [`Entity:GetRenderMode`](https://gmodwiki.com/Entity:GetRenderMode)
- [ ] [`Entity:GetRight`](https://gmodwiki.com/Entity:GetRight)
- [ ] [`Entity:GetRotatedAABB`](https://gmodwiki.com/Entity:GetRotatedAABB)
- [ ] [`Entity:GetSaveTable`](https://gmodwiki.com/Entity:GetSaveTable)
- [ ] [`Entity:GetSequence`](https://gmodwiki.com/Entity:GetSequence)
- [ ] [`Entity:GetSequenceActivity`](https://gmodwiki.com/Entity:GetSequenceActivity)
- [ ] [`Entity:GetSequenceActivityName`](https://gmodwiki.com/Entity:GetSequenceActivityName)
- [ ] [`Entity:GetSequenceCount`](https://gmodwiki.com/Entity:GetSequenceCount)
- [ ] [`Entity:GetSequenceGroundSpeed`](https://gmodwiki.com/Entity:GetSequenceGroundSpeed)
- [ ] [`Entity:GetSequenceInfo`](https://gmodwiki.com/Entity:GetSequenceInfo)
- [ ] [`Entity:GetSequenceList`](https://gmodwiki.com/Entity:GetSequenceList)
- [ ] [`Entity:GetSequenceMoveDist`](https://gmodwiki.com/Entity:GetSequenceMoveDist)
- [ ] [`Entity:GetSequenceMovement`](https://gmodwiki.com/Entity:GetSequenceMovement)
- [ ] [`Entity:GetSequenceMoveYaw`](https://gmodwiki.com/Entity:GetSequenceMoveYaw)
- [ ] [`Entity:GetSequenceName`](https://gmodwiki.com/Entity:GetSequenceName)
- [ ] [`Entity:GetSequenceVelocity`](https://gmodwiki.com/Entity:GetSequenceVelocity)
- [ ] [`Entity:GetShouldPlayPickupSound`](https://gmodwiki.com/Entity:GetShouldPlayPickupSound)
- [ ] [`Entity:GetShouldServerRagdoll`](https://gmodwiki.com/Entity:GetShouldServerRagdoll)
- [ ] [`Entity:GetSkin`](https://gmodwiki.com/Entity:GetSkin)
- [ ] [`Entity:GetSolid`](https://gmodwiki.com/Entity:GetSolid)
- [ ] [`Entity:GetSolidFlags`](https://gmodwiki.com/Entity:GetSolidFlags)
- [ ] [`Entity:GetSpawnEffect`](https://gmodwiki.com/Entity:GetSpawnEffect)
- [ ] [`Entity:GetSpawnFlags`](https://gmodwiki.com/Entity:GetSpawnFlags)
- [ ] [`Entity:GetSubMaterial`](https://gmodwiki.com/Entity:GetSubMaterial) · 🐛 known bug
- [ ] [`Entity:GetSubModels`](https://gmodwiki.com/Entity:GetSubModels)
- [ ] [`Entity:GetSurroundingBounds`](https://gmodwiki.com/Entity:GetSurroundingBounds)
- [ ] [`Entity:GetTable`](https://gmodwiki.com/Entity:GetTable)
- [ ] [`Entity:GetTouchTrace`](https://gmodwiki.com/Entity:GetTouchTrace)
- [ ] [`Entity:GetUnFreezable`](https://gmodwiki.com/Entity:GetUnFreezable)
- [ ] [`Entity:GetUp`](https://gmodwiki.com/Entity:GetUp)
- [ ] [`Entity:GetVar`](https://gmodwiki.com/Entity:GetVar)
- [ ] [`Entity:GetVelocity`](https://gmodwiki.com/Entity:GetVelocity) · 🐛 known bug
- [ ] [`Entity:GetWorkshopID`](https://gmodwiki.com/Entity:GetWorkshopID) · ⚠️ deprecated
- [ ] [`Entity:GibBreakClient`](https://gmodwiki.com/Entity:GibBreakClient)
- [ ] [`Entity:GibBreakServer`](https://gmodwiki.com/Entity:GibBreakServer)
- [ ] [`Entity:HasFlexManipulatior`](https://gmodwiki.com/Entity:HasFlexManipulatior)
- [ ] [`Entity:HasSpawnFlags`](https://gmodwiki.com/Entity:HasSpawnFlags)
- [ ] [`Entity:HeadTarget`](https://gmodwiki.com/Entity:HeadTarget)
- [ ] [`Entity:Health`](https://gmodwiki.com/Entity:Health)
- [ ] [`Entity:Ignite`](https://gmodwiki.com/Entity:Ignite)
- [ ] [`Entity:Input`](https://gmodwiki.com/Entity:Input)
- [ ] [`Entity:InstallDataTable`](https://gmodwiki.com/Entity:InstallDataTable) · 🔒 internal
- [ ] [`Entity:IsConstrained`](https://gmodwiki.com/Entity:IsConstrained) · 🐛 known bug
- [ ] [`Entity:IsConstraint`](https://gmodwiki.com/Entity:IsConstraint)
- [ ] [`Entity:IsDormant`](https://gmodwiki.com/Entity:IsDormant)
- [ ] [`Entity:IsEffectActive`](https://gmodwiki.com/Entity:IsEffectActive)
- [ ] [`Entity:IsEFlagSet`](https://gmodwiki.com/Entity:IsEFlagSet)
- [ ] [`Entity:IsFlagSet`](https://gmodwiki.com/Entity:IsFlagSet)
- [ ] [`Entity:IsInWorld`](https://gmodwiki.com/Entity:IsInWorld)
- [ ] [`Entity:IsLagCompensated`](https://gmodwiki.com/Entity:IsLagCompensated)
- [ ] [`Entity:IsLineOfSightClear`](https://gmodwiki.com/Entity:IsLineOfSightClear)
- [ ] [`Entity:IsMarkedForDeletion`](https://gmodwiki.com/Entity:IsMarkedForDeletion)
- [ ] [`Entity:IsNextBot`](https://gmodwiki.com/Entity:IsNextBot)
- [ ] [`Entity:IsNPC`](https://gmodwiki.com/Entity:IsNPC)
- [ ] [`Entity:IsOnFire`](https://gmodwiki.com/Entity:IsOnFire)
- [ ] [`Entity:IsOnGround`](https://gmodwiki.com/Entity:IsOnGround)
- [ ] [`Entity:IsPlayer`](https://gmodwiki.com/Entity:IsPlayer)
- [ ] [`Entity:IsPlayerHolding`](https://gmodwiki.com/Entity:IsPlayerHolding) · 🐛 known bug
- [ ] [`Entity:IsPlayingGesture`](https://gmodwiki.com/Entity:IsPlayingGesture)
- [ ] [`Entity:IsPointInBounds`](https://gmodwiki.com/Entity:IsPointInBounds)
- [ ] [`Entity:IsRagdoll`](https://gmodwiki.com/Entity:IsRagdoll)
- [ ] [`Entity:IsScripted`](https://gmodwiki.com/Entity:IsScripted)
- [ ] [`Entity:IsSequenceFinished`](https://gmodwiki.com/Entity:IsSequenceFinished)
- [ ] [`Entity:IsSolid`](https://gmodwiki.com/Entity:IsSolid)
- [ ] [`Entity:IsValid`](https://gmodwiki.com/Entity:IsValid)
- [ ] [`Entity:IsValidLayer`](https://gmodwiki.com/Entity:IsValidLayer)
- [ ] [`Entity:IsVehicle`](https://gmodwiki.com/Entity:IsVehicle)
- [ ] [`Entity:IsWeapon`](https://gmodwiki.com/Entity:IsWeapon)
- [ ] [`Entity:IsWidget`](https://gmodwiki.com/Entity:IsWidget)
- [ ] [`Entity:IsWorld`](https://gmodwiki.com/Entity:IsWorld)
- [ ] [`Entity:LocalToWorld`](https://gmodwiki.com/Entity:LocalToWorld)
- [ ] [`Entity:LocalToWorldAngles`](https://gmodwiki.com/Entity:LocalToWorldAngles)
- [ ] [`Entity:LookupPoseParameter`](https://gmodwiki.com/Entity:LookupPoseParameter)
- [ ] [`Entity:LookupSequence`](https://gmodwiki.com/Entity:LookupSequence)
- [ ] [`Entity:MakePhysicsObjectAShadow`](https://gmodwiki.com/Entity:MakePhysicsObjectAShadow)
- [ ] [`Entity:MapCreationID`](https://gmodwiki.com/Entity:MapCreationID)
- [ ] [`Entity:MuzzleFlash`](https://gmodwiki.com/Entity:MuzzleFlash)
- [ ] [`Entity:NearestPoint`](https://gmodwiki.com/Entity:NearestPoint)
- [ ] [`Entity:NetworkVar`](https://gmodwiki.com/Entity:NetworkVar)
- [ ] [`Entity:NetworkVarElement`](https://gmodwiki.com/Entity:NetworkVarElement)
- [ ] [`Entity:NetworkVarNotify`](https://gmodwiki.com/Entity:NetworkVarNotify) · 🐛 known bug
- [ ] [`Entity:NextThink`](https://gmodwiki.com/Entity:NextThink) · 🐛 known bug
- [ ] [`Entity:OBBCenter`](https://gmodwiki.com/Entity:OBBCenter)
- [ ] [`Entity:OBBMaxs`](https://gmodwiki.com/Entity:OBBMaxs)
- [ ] [`Entity:OBBMins`](https://gmodwiki.com/Entity:OBBMins)
- [ ] [`Entity:ObjectCaps`](https://gmodwiki.com/Entity:ObjectCaps)
- [ ] [`Entity:OnGround`](https://gmodwiki.com/Entity:OnGround)
- [ ] [`Entity:PassesFilter`](https://gmodwiki.com/Entity:PassesFilter)
- [ ] [`Entity:PhysicsDestroy`](https://gmodwiki.com/Entity:PhysicsDestroy)
- [ ] [`Entity:PhysicsFromMesh`](https://gmodwiki.com/Entity:PhysicsFromMesh)
- [ ] [`Entity:PhysicsInit`](https://gmodwiki.com/Entity:PhysicsInit) · 🐛 known bug
- [ ] [`Entity:PhysicsInitBox`](https://gmodwiki.com/Entity:PhysicsInitBox) · 🐛 known bug
- [ ] [`Entity:PhysicsInitConvex`](https://gmodwiki.com/Entity:PhysicsInitConvex) · 🐛 known bug
- [ ] [`Entity:PhysicsInitMultiConvex`](https://gmodwiki.com/Entity:PhysicsInitMultiConvex) · 🐛 known bug
- [ ] [`Entity:PhysicsInitShadow`](https://gmodwiki.com/Entity:PhysicsInitShadow) · 🐛 known bug
- [ ] [`Entity:PhysicsInitSphere`](https://gmodwiki.com/Entity:PhysicsInitSphere) · 🐛 known bug
- [ ] [`Entity:PhysicsInitStatic`](https://gmodwiki.com/Entity:PhysicsInitStatic) · 🐛 known bug
- [ ] [`Entity:PhysWake`](https://gmodwiki.com/Entity:PhysWake)
- [ ] [`Entity:PlayScene`](https://gmodwiki.com/Entity:PlayScene)
- [ ] [`Entity:PointAtEntity`](https://gmodwiki.com/Entity:PointAtEntity)
- [ ] [`Entity:PrecacheGibs`](https://gmodwiki.com/Entity:PrecacheGibs)
- [ ] [`Entity:RagdollSolve`](https://gmodwiki.com/Entity:RagdollSolve)
- [ ] [`Entity:RagdollStopControlling`](https://gmodwiki.com/Entity:RagdollStopControlling)
- [ ] [`Entity:RagdollUpdatePhysics`](https://gmodwiki.com/Entity:RagdollUpdatePhysics)
- [ ] [`Entity:Remove`](https://gmodwiki.com/Entity:Remove)
- [ ] [`Entity:RemoveAllDecals`](https://gmodwiki.com/Entity:RemoveAllDecals)
- [ ] [`Entity:RemoveAllGestures`](https://gmodwiki.com/Entity:RemoveAllGestures)
- [ ] [`Entity:RemoveCallback`](https://gmodwiki.com/Entity:RemoveCallback)
- [ ] [`Entity:RemoveCallOnRemove`](https://gmodwiki.com/Entity:RemoveCallOnRemove)
- [ ] [`Entity:RemoveEffects`](https://gmodwiki.com/Entity:RemoveEffects)
- [ ] [`Entity:RemoveEFlags`](https://gmodwiki.com/Entity:RemoveEFlags)
- [ ] [`Entity:RemoveFlags`](https://gmodwiki.com/Entity:RemoveFlags)
- [ ] [`Entity:RemoveFromMotionController`](https://gmodwiki.com/Entity:RemoveFromMotionController)
- [ ] [`Entity:RemoveGesture`](https://gmodwiki.com/Entity:RemoveGesture)
- [ ] [`Entity:RemoveInternalConstraint`](https://gmodwiki.com/Entity:RemoveInternalConstraint)
- [ ] [`Entity:RemoveLayer`](https://gmodwiki.com/Entity:RemoveLayer)
- [ ] [`Entity:RemoveSolidFlags`](https://gmodwiki.com/Entity:RemoveSolidFlags)
- [ ] [`Entity:RemoveSpawnFlags`](https://gmodwiki.com/Entity:RemoveSpawnFlags)
- [ ] [`Entity:ResetSequence`](https://gmodwiki.com/Entity:ResetSequence)
- [ ] [`Entity:ResetSequenceInfo`](https://gmodwiki.com/Entity:ResetSequenceInfo)
- [ ] [`Entity:Respawn`](https://gmodwiki.com/Entity:Respawn)
- [ ] [`Entity:RestartGesture`](https://gmodwiki.com/Entity:RestartGesture)
- [ ] [`Entity:RestoreNetworkVars`](https://gmodwiki.com/Entity:RestoreNetworkVars) · 🔒 internal
- [ ] [`Entity:SelectWeightedSequence`](https://gmodwiki.com/Entity:SelectWeightedSequence)
- [ ] [`Entity:SelectWeightedSequenceFromModifiers`](https://gmodwiki.com/Entity:SelectWeightedSequenceFromModifiers)
- [ ] [`Entity:SelectWeightedSequenceSeeded`](https://gmodwiki.com/Entity:SelectWeightedSequenceSeeded)
- [ ] [`Entity:SendViewModelMatchingSequence`](https://gmodwiki.com/Entity:SendViewModelMatchingSequence)
- [ ] [`Entity:SequenceDuration`](https://gmodwiki.com/Entity:SequenceDuration) · 🐛 known bug
- [ ] [`Entity:SetAbsVelocity`](https://gmodwiki.com/Entity:SetAbsVelocity)
- [ ] [`Entity:SetAnimation`](https://gmodwiki.com/Entity:SetAnimation) · ⚠️ deprecated
- [ ] [`Entity:SetBloodColor`](https://gmodwiki.com/Entity:SetBloodColor)
- [ ] [`Entity:SetBodygroup`](https://gmodwiki.com/Entity:SetBodygroup)
- [ ] [`Entity:SetBodyGroups`](https://gmodwiki.com/Entity:SetBodyGroups)
- [ ] [`Entity:SetCollisionBounds`](https://gmodwiki.com/Entity:SetCollisionBounds)
- [ ] [`Entity:SetCollisionBoundsWS`](https://gmodwiki.com/Entity:SetCollisionBoundsWS)
- [ ] [`Entity:SetCollisionGroup`](https://gmodwiki.com/Entity:SetCollisionGroup)
- [ ] [`Entity:SetColor`](https://gmodwiki.com/Entity:SetColor)
- [ ] [`Entity:SetColor4Part`](https://gmodwiki.com/Entity:SetColor4Part) · 🔒 internal
- [ ] [`Entity:SetCreator`](https://gmodwiki.com/Entity:SetCreator)
- [ ] [`Entity:SetCustomCollisionCheck`](https://gmodwiki.com/Entity:SetCustomCollisionCheck)
- [ ] [`Entity:SetCycle`](https://gmodwiki.com/Entity:SetCycle) · 🐛 known bug
- [ ] [`Entity:SetDTAngle`](https://gmodwiki.com/Entity:SetDTAngle) · 🔒 internal
- [ ] [`Entity:SetDTBool`](https://gmodwiki.com/Entity:SetDTBool) · 🔒 internal
- [ ] [`Entity:SetDTEntity`](https://gmodwiki.com/Entity:SetDTEntity) · 🔒 internal
- [ ] [`Entity:SetDTFloat`](https://gmodwiki.com/Entity:SetDTFloat) · 🔒 internal
- [ ] [`Entity:SetDTInt`](https://gmodwiki.com/Entity:SetDTInt) · 🔒 internal
- [ ] [`Entity:SetDTString`](https://gmodwiki.com/Entity:SetDTString) · 🔒 internal
- [ ] [`Entity:SetDTVector`](https://gmodwiki.com/Entity:SetDTVector) · 🔒 internal
- [ ] [`Entity:SetElasticity`](https://gmodwiki.com/Entity:SetElasticity)
- [ ] [`Entity:SetEntity`](https://gmodwiki.com/Entity:SetEntity)
- [ ] [`Entity:SetEyeTarget`](https://gmodwiki.com/Entity:SetEyeTarget)
- [ ] [`Entity:SetFlexScale`](https://gmodwiki.com/Entity:SetFlexScale)
- [ ] [`Entity:SetFlexWeight`](https://gmodwiki.com/Entity:SetFlexWeight)
- [ ] [`Entity:SetFriction`](https://gmodwiki.com/Entity:SetFriction)
- [ ] [`Entity:SetGravity`](https://gmodwiki.com/Entity:SetGravity)
- [ ] [`Entity:SetGroundEntity`](https://gmodwiki.com/Entity:SetGroundEntity)
- [ ] [`Entity:SetHealth`](https://gmodwiki.com/Entity:SetHealth)
- [ ] [`Entity:SetHitboxSet`](https://gmodwiki.com/Entity:SetHitboxSet)
- [ ] [`Entity:SetIK`](https://gmodwiki.com/Entity:SetIK)
- [ ] [`Entity:SetKeyValue`](https://gmodwiki.com/Entity:SetKeyValue)
- [ ] [`Entity:SetLagCompensated`](https://gmodwiki.com/Entity:SetLagCompensated)
- [ ] [`Entity:SetLayerAutokill`](https://gmodwiki.com/Entity:SetLayerAutokill)
- [ ] [`Entity:SetLayerBlendIn`](https://gmodwiki.com/Entity:SetLayerBlendIn) · 🐛 known bug
- [ ] [`Entity:SetLayerBlendOut`](https://gmodwiki.com/Entity:SetLayerBlendOut) · 🐛 known bug
- [ ] [`Entity:SetLayerCycle`](https://gmodwiki.com/Entity:SetLayerCycle)
- [ ] [`Entity:SetLayerDuration`](https://gmodwiki.com/Entity:SetLayerDuration) · 🐛 known bug
- [ ] [`Entity:SetLayerLooping`](https://gmodwiki.com/Entity:SetLayerLooping)
- [ ] [`Entity:SetLayerPlaybackRate`](https://gmodwiki.com/Entity:SetLayerPlaybackRate)
- [ ] [`Entity:SetLayerPriority`](https://gmodwiki.com/Entity:SetLayerPriority)
- [ ] [`Entity:SetLayerSequence`](https://gmodwiki.com/Entity:SetLayerSequence)
- [ ] [`Entity:SetLayerWeight`](https://gmodwiki.com/Entity:SetLayerWeight)
- [ ] [`Entity:SetLightingOriginEntity`](https://gmodwiki.com/Entity:SetLightingOriginEntity)
- [ ] [`Entity:SetLocalAngularVelocity`](https://gmodwiki.com/Entity:SetLocalAngularVelocity)
- [ ] [`Entity:SetLocalVelocity`](https://gmodwiki.com/Entity:SetLocalVelocity)
- [ ] [`Entity:SetMaterial`](https://gmodwiki.com/Entity:SetMaterial) · 🐛 known bug
- [ ] [`Entity:SetMaxHealth`](https://gmodwiki.com/Entity:SetMaxHealth)
- [ ] [`Entity:SetModel`](https://gmodwiki.com/Entity:SetModel)
- [ ] [`Entity:SetModelName`](https://gmodwiki.com/Entity:SetModelName)
- [ ] [`Entity:SetModelScale`](https://gmodwiki.com/Entity:SetModelScale) · 🐛 known bug
- [ ] [`Entity:SetMoveCollide`](https://gmodwiki.com/Entity:SetMoveCollide)
- [ ] [`Entity:SetMoveType`](https://gmodwiki.com/Entity:SetMoveType)
- [ ] [`Entity:SetName`](https://gmodwiki.com/Entity:SetName)
- [ ] [`Entity:SetNetworked2Angle`](https://gmodwiki.com/Entity:SetNetworked2Angle) · ⚠️ deprecated
- [ ] [`Entity:SetNetworked2Bool`](https://gmodwiki.com/Entity:SetNetworked2Bool) · ⚠️ deprecated
- [ ] [`Entity:SetNetworked2Entity`](https://gmodwiki.com/Entity:SetNetworked2Entity) · ⚠️ deprecated
- [ ] [`Entity:SetNetworked2Float`](https://gmodwiki.com/Entity:SetNetworked2Float)
- [ ] [`Entity:SetNetworked2Int`](https://gmodwiki.com/Entity:SetNetworked2Int) · ⚠️ deprecated
- [ ] [`Entity:SetNetworked2String`](https://gmodwiki.com/Entity:SetNetworked2String) · ⚠️ deprecated
- [ ] [`Entity:SetNetworked2Var`](https://gmodwiki.com/Entity:SetNetworked2Var) · ⚠️ deprecated
- [ ] [`Entity:SetNetworked2VarProxy`](https://gmodwiki.com/Entity:SetNetworked2VarProxy)
- [ ] [`Entity:SetNetworked2Vector`](https://gmodwiki.com/Entity:SetNetworked2Vector) · ⚠️ deprecated
- [ ] [`Entity:SetNetworkedAngle`](https://gmodwiki.com/Entity:SetNetworkedAngle) · ⚠️ deprecated
- [ ] [`Entity:SetNetworkedBool`](https://gmodwiki.com/Entity:SetNetworkedBool) · ⚠️ deprecated
- [ ] [`Entity:SetNetworkedEntity`](https://gmodwiki.com/Entity:SetNetworkedEntity) · ⚠️ deprecated
- [ ] [`Entity:SetNetworkedFloat`](https://gmodwiki.com/Entity:SetNetworkedFloat) · ⚠️ deprecated
- [ ] [`Entity:SetNetworkedInt`](https://gmodwiki.com/Entity:SetNetworkedInt) · ⚠️ deprecated
- [ ] [`Entity:SetNetworkedNumber`](https://gmodwiki.com/Entity:SetNetworkedNumber) · ⚠️ deprecated
- [ ] [`Entity:SetNetworkedString`](https://gmodwiki.com/Entity:SetNetworkedString) · ⚠️ deprecated
- [ ] [`Entity:SetNetworkedVar`](https://gmodwiki.com/Entity:SetNetworkedVar) · ⚠️ deprecated
- [ ] [`Entity:SetNetworkedVarProxy`](https://gmodwiki.com/Entity:SetNetworkedVarProxy) · ⚠️ deprecated
- [ ] [`Entity:SetNetworkedVector`](https://gmodwiki.com/Entity:SetNetworkedVector) · ⚠️ deprecated
- [ ] [`Entity:SetNetworkKeyValue`](https://gmodwiki.com/Entity:SetNetworkKeyValue)
- [ ] [`Entity:SetNetworkOrigin`](https://gmodwiki.com/Entity:SetNetworkOrigin)
- [ ] [`Entity:SetNetworkVarsFromMapInput`](https://gmodwiki.com/Entity:SetNetworkVarsFromMapInput)
- [ ] [`Entity:SetNoDraw`](https://gmodwiki.com/Entity:SetNoDraw)
- [ ] [`Entity:SetNotSolid`](https://gmodwiki.com/Entity:SetNotSolid)
- [ ] [`Entity:SetNW2Angle`](https://gmodwiki.com/Entity:SetNW2Angle)
- [ ] [`Entity:SetNW2Bool`](https://gmodwiki.com/Entity:SetNW2Bool) · 🐛 known bug
- [ ] [`Entity:SetNW2Entity`](https://gmodwiki.com/Entity:SetNW2Entity) · 🐛 known bug
- [ ] [`Entity:SetNW2Float`](https://gmodwiki.com/Entity:SetNW2Float) · 🐛 known bug
- [ ] [`Entity:SetNW2Int`](https://gmodwiki.com/Entity:SetNW2Int) · 🐛 known bug
- [ ] [`Entity:SetNW2String`](https://gmodwiki.com/Entity:SetNW2String) · 🐛 known bug
- [ ] [`Entity:SetNW2Var`](https://gmodwiki.com/Entity:SetNW2Var) · 🐛 known bug
- [ ] [`Entity:SetNW2VarProxy`](https://gmodwiki.com/Entity:SetNW2VarProxy) · 🐛 known bug
- [ ] [`Entity:SetNW2Vector`](https://gmodwiki.com/Entity:SetNW2Vector) · 🐛 known bug
- [ ] [`Entity:SetNWAngle`](https://gmodwiki.com/Entity:SetNWAngle)
- [ ] [`Entity:SetNWBool`](https://gmodwiki.com/Entity:SetNWBool)
- [ ] [`Entity:SetNWEntity`](https://gmodwiki.com/Entity:SetNWEntity)
- [ ] [`Entity:SetNWFloat`](https://gmodwiki.com/Entity:SetNWFloat)
- [ ] [`Entity:SetNWInt`](https://gmodwiki.com/Entity:SetNWInt) · 🐛 known bug
- [ ] [`Entity:SetNWString`](https://gmodwiki.com/Entity:SetNWString)
- [ ] [`Entity:SetNWVarProxy`](https://gmodwiki.com/Entity:SetNWVarProxy)
- [ ] [`Entity:SetNWVector`](https://gmodwiki.com/Entity:SetNWVector)
- [ ] [`Entity:SetOwner`](https://gmodwiki.com/Entity:SetOwner)
- [ ] [`Entity:SetPersistent`](https://gmodwiki.com/Entity:SetPersistent)
- [ ] [`Entity:SetPhysConstraintObjects`](https://gmodwiki.com/Entity:SetPhysConstraintObjects)
- [ ] [`Entity:SetPhysicsAttacker`](https://gmodwiki.com/Entity:SetPhysicsAttacker)
- [ ] [`Entity:SetPlaybackRate`](https://gmodwiki.com/Entity:SetPlaybackRate)
- [ ] [`Entity:SetPos`](https://gmodwiki.com/Entity:SetPos) · 🐛 known bug
- [ ] [`Entity:SetPoseParameter`](https://gmodwiki.com/Entity:SetPoseParameter)
- [ ] [`Entity:SetPreventTransmit`](https://gmodwiki.com/Entity:SetPreventTransmit)
- [ ] [`Entity:SetRagdollAng`](https://gmodwiki.com/Entity:SetRagdollAng)
- [ ] [`Entity:SetRagdollBuildFunction`](https://gmodwiki.com/Entity:SetRagdollBuildFunction)
- [ ] [`Entity:SetRagdollPos`](https://gmodwiki.com/Entity:SetRagdollPos)
- [ ] [`Entity:SetRenderFX`](https://gmodwiki.com/Entity:SetRenderFX)
- [ ] [`Entity:SetRenderMode`](https://gmodwiki.com/Entity:SetRenderMode)
- [ ] [`Entity:SetSaveValue`](https://gmodwiki.com/Entity:SetSaveValue)
- [ ] [`Entity:SetSequence`](https://gmodwiki.com/Entity:SetSequence)
- [ ] [`Entity:SetShouldPlayPickupSound`](https://gmodwiki.com/Entity:SetShouldPlayPickupSound)
- [ ] [`Entity:SetShouldServerRagdoll`](https://gmodwiki.com/Entity:SetShouldServerRagdoll)
- [ ] [`Entity:SetSkin`](https://gmodwiki.com/Entity:SetSkin)
- [ ] [`Entity:SetSolid`](https://gmodwiki.com/Entity:SetSolid)
- [ ] [`Entity:SetSolidFlags`](https://gmodwiki.com/Entity:SetSolidFlags)
- [ ] [`Entity:SetSpawnEffect`](https://gmodwiki.com/Entity:SetSpawnEffect)
- [ ] [`Entity:SetSpawnFlags`](https://gmodwiki.com/Entity:SetSpawnFlags)
- [ ] [`Entity:SetSubMaterial`](https://gmodwiki.com/Entity:SetSubMaterial) · 🐛 known bug
- [ ] [`Entity:SetSurroundingBounds`](https://gmodwiki.com/Entity:SetSurroundingBounds)
- [ ] [`Entity:SetSurroundingBoundsType`](https://gmodwiki.com/Entity:SetSurroundingBoundsType)
- [ ] [`Entity:SetTable`](https://gmodwiki.com/Entity:SetTable) · 🔒 internal
- [ ] [`Entity:SetTrigger`](https://gmodwiki.com/Entity:SetTrigger)
- [ ] [`Entity:SetUnFreezable`](https://gmodwiki.com/Entity:SetUnFreezable)
- [ ] [`Entity:SetUseType`](https://gmodwiki.com/Entity:SetUseType)
- [ ] [`Entity:SetVar`](https://gmodwiki.com/Entity:SetVar)
- [ ] [`Entity:SetWeaponModel`](https://gmodwiki.com/Entity:SetWeaponModel)
- [ ] [`Entity:SkinCount`](https://gmodwiki.com/Entity:SkinCount)
- [ ] [`Entity:Spawn`](https://gmodwiki.com/Entity:Spawn)
- [ ] [`Entity:StartLoopingSound`](https://gmodwiki.com/Entity:StartLoopingSound)
- [ ] [`Entity:StartMotionController`](https://gmodwiki.com/Entity:StartMotionController)
- [ ] [`Entity:StopLoopingSound`](https://gmodwiki.com/Entity:StopLoopingSound)
- [ ] [`Entity:StopMotionController`](https://gmodwiki.com/Entity:StopMotionController)
- [ ] [`Entity:StopParticles`](https://gmodwiki.com/Entity:StopParticles)
- [ ] [`Entity:StopSound`](https://gmodwiki.com/Entity:StopSound)
- [ ] [`Entity:TestPVS`](https://gmodwiki.com/Entity:TestPVS)
- [ ] [`Entity:Use(function)`](https://gmodwiki.com/Entity:Use%28function%29)
- [ ] [`Entity:UseClientSideAnimation`](https://gmodwiki.com/Entity:UseClientSideAnimation)
- [ ] [`Entity:UseTriggerBounds`](https://gmodwiki.com/Entity:UseTriggerBounds)
- [ ] [`Entity:ViewModelIndex`](https://gmodwiki.com/Entity:ViewModelIndex)
- [ ] [`Entity:Visible`](https://gmodwiki.com/Entity:Visible)
- [ ] [`Entity:VisibleVec`](https://gmodwiki.com/Entity:VisibleVec)
- [ ] [`Entity:WaterLevel`](https://gmodwiki.com/Entity:WaterLevel)
- [ ] [`Entity:Weapon_SetActivity`](https://gmodwiki.com/Entity:Weapon_SetActivity)
- [ ] [`Entity:Weapon_TranslateActivity`](https://gmodwiki.com/Entity:Weapon_TranslateActivity)
- [ ] [`Entity:WorldSpaceAABB`](https://gmodwiki.com/Entity:WorldSpaceAABB)
- [ ] [`Entity:WorldSpaceCenter`](https://gmodwiki.com/Entity:WorldSpaceCenter)
- [ ] [`Entity:WorldToLocal`](https://gmodwiki.com/Entity:WorldToLocal)
- [ ] [`Entity:WorldToLocalAngles`](https://gmodwiki.com/Entity:WorldToLocalAngles)

<details>
<summary>✅ 65 tested</summary>

- [x] [`Entity:Activate`](https://gmodwiki.com/Entity:Activate) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/Activate.lua)
- [x] [`Entity:AddEffects`](https://gmodwiki.com/Entity:AddEffects) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/AddEffects.lua)
- [x] [`Entity:AddEFlags`](https://gmodwiki.com/Entity:AddEFlags) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/AddEFlags.lua)
- [x] [`Entity:AddFlags`](https://gmodwiki.com/Entity:AddFlags) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/AddFlags.lua)
- [x] [`Entity:AddSolidFlags`](https://gmodwiki.com/Entity:AddSolidFlags) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/AddSolidFlags.lua)
- [x] [`Entity:AlignAngles`](https://gmodwiki.com/Entity:AlignAngles) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/AlignAngles.lua)
- [x] [`Entity:Blocked`](https://gmodwiki.com/Entity:Blocked) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/Blocked.lua) · 🔒 internal
- [x] [`Entity:BodyTarget`](https://gmodwiki.com/Entity:BodyTarget) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/BodyTarget.lua)
- [x] [`Entity:BoneHasFlag`](https://gmodwiki.com/Entity:BoneHasFlag) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/BoneHasFlag.lua)
- [x] [`Entity:BoneLength`](https://gmodwiki.com/Entity:BoneLength) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/BoneLength.lua)
- [x] [`Entity:CopyBoneMatrix`](https://gmodwiki.com/Entity:CopyBoneMatrix) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/CopyBoneMatrix.lua)
- [x] [`Entity:CreateBoneFollowers`](https://gmodwiki.com/Entity:CreateBoneFollowers) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/CreateBoneFollowers.lua)
- [x] [`Entity:DestroyBoneFollowers`](https://gmodwiki.com/Entity:DestroyBoneFollowers) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/DestroyBoneFollowers.lua)
- [x] [`Entity:DispatchTraceAttack`](https://gmodwiki.com/Entity:DispatchTraceAttack) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/DispatchTraceAttack.lua)
- [x] [`Entity:FollowBone`](https://gmodwiki.com/Entity:FollowBone) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/FollowBone.lua)
- [x] [`Entity:GetAttachment`](https://gmodwiki.com/Entity:GetAttachment) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetAttachment.lua) · 🐛 known bug
- [x] [`Entity:GetAttachments`](https://gmodwiki.com/Entity:GetAttachments) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetAttachments.lua) · 🐛 known bug
- [x] [`Entity:GetBoneContents`](https://gmodwiki.com/Entity:GetBoneContents) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetBoneContents.lua)
- [x] [`Entity:GetBoneController`](https://gmodwiki.com/Entity:GetBoneController) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetBoneController.lua)
- [x] [`Entity:GetBoneCount`](https://gmodwiki.com/Entity:GetBoneCount) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetBoneCount.lua)
- [x] [`Entity:GetBoneMatrix`](https://gmodwiki.com/Entity:GetBoneMatrix) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetBoneMatrix.lua) · 🐛 known bug
- [x] [`Entity:GetBoneName`](https://gmodwiki.com/Entity:GetBoneName) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetBoneName.lua)
- [x] [`Entity:GetBoneParent`](https://gmodwiki.com/Entity:GetBoneParent) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetBoneParent.lua)
- [x] [`Entity:GetBonePosition`](https://gmodwiki.com/Entity:GetBonePosition) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetBonePosition.lua) · 🐛 known bug
- [x] [`Entity:GetBoneSurfaceProp`](https://gmodwiki.com/Entity:GetBoneSurfaceProp) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetBoneSurfaceProp.lua)
- [x] [`Entity:GetChildBones`](https://gmodwiki.com/Entity:GetChildBones) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetChildBones.lua)
- [x] [`Entity:GetChildren`](https://gmodwiki.com/Entity:GetChildren) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetChildren.lua)
- [x] [`Entity:GetLocalAngles`](https://gmodwiki.com/Entity:GetLocalAngles) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetLocalAngles.lua)
- [x] [`Entity:GetLocalPos`](https://gmodwiki.com/Entity:GetLocalPos) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetLocalPos.lua)
- [x] [`Entity:GetManipulateBoneAngles`](https://gmodwiki.com/Entity:GetManipulateBoneAngles) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetManipulateBoneAngles.lua)
- [x] [`Entity:GetManipulateBoneJiggle`](https://gmodwiki.com/Entity:GetManipulateBoneJiggle) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetManipulateBoneJiggle.lua)
- [x] [`Entity:GetManipulateBonePosition`](https://gmodwiki.com/Entity:GetManipulateBonePosition) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetManipulateBonePosition.lua)
- [x] [`Entity:GetManipulateBoneScale`](https://gmodwiki.com/Entity:GetManipulateBoneScale) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetManipulateBoneScale.lua)
- [x] [`Entity:GetMoveParent`](https://gmodwiki.com/Entity:GetMoveParent) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetMoveParent.lua)
- [x] [`Entity:GetParent`](https://gmodwiki.com/Entity:GetParent) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetParent.lua)
- [x] [`Entity:GetParentAttachment`](https://gmodwiki.com/Entity:GetParentAttachment) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetParentAttachment.lua)
- [x] [`Entity:GetParentPhysNum`](https://gmodwiki.com/Entity:GetParentPhysNum) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetParentPhysNum.lua)
- [x] [`Entity:GetParentWorldTransformMatrix`](https://gmodwiki.com/Entity:GetParentWorldTransformMatrix) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetParentWorldTransformMatrix.lua)
- [x] [`Entity:GetTransmitWithParent`](https://gmodwiki.com/Entity:GetTransmitWithParent) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetTransmitWithParent.lua)
- [x] [`Entity:GetWorldTransformMatrix`](https://gmodwiki.com/Entity:GetWorldTransformMatrix) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/GetWorldTransformMatrix.lua) · 🐛 known bug
- [x] [`Entity:HasBoneManipulations`](https://gmodwiki.com/Entity:HasBoneManipulations) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/HasBoneManipulations.lua) · 🐛 known bug
- [x] [`Entity:LookupAttachment`](https://gmodwiki.com/Entity:LookupAttachment) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/LookupAttachment.lua)
- [x] [`Entity:LookupBone`](https://gmodwiki.com/Entity:LookupBone) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/LookupBone.lua)
- [x] [`Entity:ManipulateBoneAngles`](https://gmodwiki.com/Entity:ManipulateBoneAngles) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/ManipulateBoneAngles.lua) · 🐛 known bug
- [x] [`Entity:ManipulateBoneJiggle`](https://gmodwiki.com/Entity:ManipulateBoneJiggle) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/ManipulateBoneJiggle.lua)
- [x] [`Entity:ManipulateBonePosition`](https://gmodwiki.com/Entity:ManipulateBonePosition) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/ManipulateBonePosition.lua)
- [x] [`Entity:ManipulateBoneScale`](https://gmodwiki.com/Entity:ManipulateBoneScale) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/ManipulateBoneScale.lua)
- [x] [`Entity:PassesDamageFilter`](https://gmodwiki.com/Entity:PassesDamageFilter) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/PassesDamageFilter.lua)
- [x] [`Entity:SetAngles`](https://gmodwiki.com/Entity:SetAngles) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/SetAngles.lua)
- [x] [`Entity:SetAttachment`](https://gmodwiki.com/Entity:SetAttachment) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/SetAttachment.lua) · ⚠️ deprecated
- [x] [`Entity:SetBoneController`](https://gmodwiki.com/Entity:SetBoneController) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/SetBoneController.lua)
- [x] [`Entity:SetBoneMatrix`](https://gmodwiki.com/Entity:SetBoneMatrix) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/SetBoneMatrix.lua)
- [x] [`Entity:SetLocalAngles`](https://gmodwiki.com/Entity:SetLocalAngles) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/SetLocalAngles.lua)
- [x] [`Entity:SetLocalPos`](https://gmodwiki.com/Entity:SetLocalPos) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/SetLocalPos.lua)
- [x] [`Entity:SetMoveParent`](https://gmodwiki.com/Entity:SetMoveParent) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/SetMoveParent.lua)
- [x] [`Entity:SetParent`](https://gmodwiki.com/Entity:SetParent) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/SetParent.lua)
- [x] [`Entity:SetParentPhysNum`](https://gmodwiki.com/Entity:SetParentPhysNum) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/SetParentPhysNum.lua)
- [x] [`Entity:SetTransmitWithParent`](https://gmodwiki.com/Entity:SetTransmitWithParent) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/SetTransmitWithParent.lua)
- [x] [`Entity:SetVelocity`](https://gmodwiki.com/Entity:SetVelocity) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/SetVelocity.lua)
- [x] [`Entity:TakeDamage`](https://gmodwiki.com/Entity:TakeDamage) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/TakeDamage.lua)
- [x] [`Entity:TakeDamageInfo`](https://gmodwiki.com/Entity:TakeDamageInfo) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/TakeDamageInfo.lua)
- [x] [`Entity:TakePhysicsDamage`](https://gmodwiki.com/Entity:TakePhysicsDamage) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/TakePhysicsDamage.lua)
- [x] [`Entity:TranslateBoneToPhysBone`](https://gmodwiki.com/Entity:TranslateBoneToPhysBone) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/TranslateBoneToPhysBone.lua)
- [x] [`Entity:TranslatePhysBoneToBone`](https://gmodwiki.com/Entity:TranslatePhysBoneToBone) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/TranslatePhysBoneToBone.lua)
- [x] [`Entity:UpdateBoneFollowers`](https://gmodwiki.com/Entity:UpdateBoneFollowers) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/entity/UpdateBoneFollowers.lua)

</details>

</details>

<details id="classes-player">
<summary><b>Player</b> · 5/259 · 2% · 🔴 Hard</summary>

- [ ] [`Player:AccountID`](https://gmodwiki.com/Player:AccountID)
- [ ] [`Player:AddCleanup`](https://gmodwiki.com/Player:AddCleanup)
- [ ] [`Player:AddCount`](https://gmodwiki.com/Player:AddCount)
- [ ] [`Player:AddDeaths`](https://gmodwiki.com/Player:AddDeaths)
- [ ] [`Player:AddFrags`](https://gmodwiki.com/Player:AddFrags)
- [ ] [`Player:AddFrozenPhysicsObject`](https://gmodwiki.com/Player:AddFrozenPhysicsObject)
- [ ] [`Player:AddVCDSequenceToGestureSlot`](https://gmodwiki.com/Player:AddVCDSequenceToGestureSlot)
- [ ] [`Player:Alive`](https://gmodwiki.com/Player:Alive)
- [ ] [`Player:AllowFlashlight`](https://gmodwiki.com/Player:AllowFlashlight)
- [ ] [`Player:AllowImmediateDecalPainting`](https://gmodwiki.com/Player:AllowImmediateDecalPainting)
- [ ] [`Player:AnimResetGestureSlot`](https://gmodwiki.com/Player:AnimResetGestureSlot)
- [ ] [`Player:AnimRestartGesture`](https://gmodwiki.com/Player:AnimRestartGesture)
- [ ] [`Player:AnimRestartMainSequence`](https://gmodwiki.com/Player:AnimRestartMainSequence)
- [ ] [`Player:AnimSetGestureSequence`](https://gmodwiki.com/Player:AnimSetGestureSequence)
- [ ] [`Player:AnimSetGestureWeight`](https://gmodwiki.com/Player:AnimSetGestureWeight)
- [ ] [`Player:Armor`](https://gmodwiki.com/Player:Armor)
- [ ] [`Player:Ban`](https://gmodwiki.com/Player:Ban)
- [ ] [`Player:CanUseFlashlight`](https://gmodwiki.com/Player:CanUseFlashlight)
- [ ] [`Player:ChatPrint`](https://gmodwiki.com/Player:ChatPrint)
- [ ] [`Player:CheckLimit`](https://gmodwiki.com/Player:CheckLimit)
- [ ] [`Player:ConCommand`](https://gmodwiki.com/Player:ConCommand)
- [ ] [`Player:CreateRagdoll`](https://gmodwiki.com/Player:CreateRagdoll)
- [ ] [`Player:CrosshairDisable`](https://gmodwiki.com/Player:CrosshairDisable)
- [ ] [`Player:CrosshairEnable`](https://gmodwiki.com/Player:CrosshairEnable)
- [ ] [`Player:Crouching`](https://gmodwiki.com/Player:Crouching)
- [ ] [`Player:Deaths`](https://gmodwiki.com/Player:Deaths)
- [ ] [`Player:DebugInfo`](https://gmodwiki.com/Player:DebugInfo)
- [ ] [`Player:DetonateTripmines`](https://gmodwiki.com/Player:DetonateTripmines)
- [ ] [`Player:DisableWorldClicking`](https://gmodwiki.com/Player:DisableWorldClicking)
- [ ] [`Player:DoAnimationEvent`](https://gmodwiki.com/Player:DoAnimationEvent)
- [ ] [`Player:DoAttackEvent`](https://gmodwiki.com/Player:DoAttackEvent)
- [ ] [`Player:DoCustomAnimEvent`](https://gmodwiki.com/Player:DoCustomAnimEvent)
- [ ] [`Player:DoReloadEvent`](https://gmodwiki.com/Player:DoReloadEvent)
- [ ] [`Player:DoSecondaryAttack`](https://gmodwiki.com/Player:DoSecondaryAttack)
- [ ] [`Player:DrawViewModel`](https://gmodwiki.com/Player:DrawViewModel)
- [ ] [`Player:DrawWorldModel`](https://gmodwiki.com/Player:DrawWorldModel)
- [ ] [`Player:DropNamedWeapon`](https://gmodwiki.com/Player:DropNamedWeapon)
- [ ] [`Player:DropObject`](https://gmodwiki.com/Player:DropObject)
- [ ] [`Player:DropWeapon`](https://gmodwiki.com/Player:DropWeapon)
- [ ] [`Player:EnterVehicle`](https://gmodwiki.com/Player:EnterVehicle)
- [ ] [`Player:EquipSuit`](https://gmodwiki.com/Player:EquipSuit)
- [ ] [`Player:ExitLadder`](https://gmodwiki.com/Player:ExitLadder)
- [ ] [`Player:ExitVehicle`](https://gmodwiki.com/Player:ExitVehicle)
- [ ] [`Player:Flashlight`](https://gmodwiki.com/Player:Flashlight)
- [ ] [`Player:FlashlightIsOn`](https://gmodwiki.com/Player:FlashlightIsOn)
- [ ] [`Player:Frags`](https://gmodwiki.com/Player:Frags)
- [ ] [`Player:Freeze`](https://gmodwiki.com/Player:Freeze)
- [ ] [`Player:GetActiveWeapon`](https://gmodwiki.com/Player:GetActiveWeapon)
- [ ] [`Player:GetActivity`](https://gmodwiki.com/Player:GetActivity)
- [ ] [`Player:GetAimVector`](https://gmodwiki.com/Player:GetAimVector)
- [ ] [`Player:GetAllowFullRotation`](https://gmodwiki.com/Player:GetAllowFullRotation)
- [ ] [`Player:GetAllowWeaponsInVehicle`](https://gmodwiki.com/Player:GetAllowWeaponsInVehicle)
- [ ] [`Player:GetAmmo`](https://gmodwiki.com/Player:GetAmmo)
- [ ] [`Player:GetAmmoCount`](https://gmodwiki.com/Player:GetAmmoCount)
- [ ] [`Player:GetAvoidPlayers`](https://gmodwiki.com/Player:GetAvoidPlayers)
- [ ] [`Player:GetCanWalk`](https://gmodwiki.com/Player:GetCanWalk)
- [ ] [`Player:GetCanZoom`](https://gmodwiki.com/Player:GetCanZoom)
- [ ] [`Player:GetClassID`](https://gmodwiki.com/Player:GetClassID)
- [ ] [`Player:GetCount`](https://gmodwiki.com/Player:GetCount)
- [ ] [`Player:GetCrouchedWalkSpeed`](https://gmodwiki.com/Player:GetCrouchedWalkSpeed)
- [ ] [`Player:GetCurrentCommand`](https://gmodwiki.com/Player:GetCurrentCommand) · 🐛 known bug
- [ ] [`Player:GetCurrentViewOffset`](https://gmodwiki.com/Player:GetCurrentViewOffset)
- [ ] [`Player:GetDrivingEntity`](https://gmodwiki.com/Player:GetDrivingEntity)
- [ ] [`Player:GetDrivingMode`](https://gmodwiki.com/Player:GetDrivingMode)
- [ ] [`Player:GetDuckSpeed`](https://gmodwiki.com/Player:GetDuckSpeed)
- [ ] [`Player:GetEntityInUse`](https://gmodwiki.com/Player:GetEntityInUse)
- [ ] [`Player:GetEyeTrace`](https://gmodwiki.com/Player:GetEyeTrace)
- [ ] [`Player:GetEyeTraceNoCursor`](https://gmodwiki.com/Player:GetEyeTraceNoCursor)
- [ ] [`Player:GetFOV`](https://gmodwiki.com/Player:GetFOV)
- [ ] [`Player:GetHands`](https://gmodwiki.com/Player:GetHands)
- [ ] [`Player:GetHoveredWidget`](https://gmodwiki.com/Player:GetHoveredWidget)
- [ ] [`Player:GetHull`](https://gmodwiki.com/Player:GetHull)
- [ ] [`Player:GetHullDuck`](https://gmodwiki.com/Player:GetHullDuck)
- [ ] [`Player:GetInfo`](https://gmodwiki.com/Player:GetInfo)
- [ ] [`Player:GetInfoNum`](https://gmodwiki.com/Player:GetInfoNum)
- [ ] [`Player:GetJumpPower`](https://gmodwiki.com/Player:GetJumpPower)
- [ ] [`Player:GetLadderClimbSpeed`](https://gmodwiki.com/Player:GetLadderClimbSpeed)
- [ ] [`Player:GetLaggedMovementValue`](https://gmodwiki.com/Player:GetLaggedMovementValue)
- [ ] [`Player:GetMaxArmor`](https://gmodwiki.com/Player:GetMaxArmor)
- [ ] [`Player:GetMaxSpeed`](https://gmodwiki.com/Player:GetMaxSpeed)
- [ ] [`Player:GetName`](https://gmodwiki.com/Player:GetName) · ⚠️ deprecated
- [ ] [`Player:GetNoCollideWithTeammates`](https://gmodwiki.com/Player:GetNoCollideWithTeammates)
- [ ] [`Player:GetObserverMode`](https://gmodwiki.com/Player:GetObserverMode)
- [ ] [`Player:GetObserverTarget`](https://gmodwiki.com/Player:GetObserverTarget)
- [ ] [`Player:GetPData`](https://gmodwiki.com/Player:GetPData)
- [ ] [`Player:GetPlayerColor`](https://gmodwiki.com/Player:GetPlayerColor)
- [ ] [`Player:GetPlayerInfo`](https://gmodwiki.com/Player:GetPlayerInfo)
- [ ] [`Player:GetPreferredCarryAngles`](https://gmodwiki.com/Player:GetPreferredCarryAngles)
- [ ] [`Player:GetPressedWidget`](https://gmodwiki.com/Player:GetPressedWidget)
- [ ] [`Player:GetPreviousWeapon`](https://gmodwiki.com/Player:GetPreviousWeapon)
- [ ] [`Player:GetPunchAngle`](https://gmodwiki.com/Player:GetPunchAngle) · ⚠️ deprecated
- [ ] [`Player:GetRagdollEntity`](https://gmodwiki.com/Player:GetRagdollEntity)
- [ ] [`Player:GetRenderAngles`](https://gmodwiki.com/Player:GetRenderAngles)
- [ ] [`Player:GetRunSpeed`](https://gmodwiki.com/Player:GetRunSpeed)
- [ ] [`Player:GetShootPos`](https://gmodwiki.com/Player:GetShootPos)
- [ ] [`Player:GetSlowWalkSpeed`](https://gmodwiki.com/Player:GetSlowWalkSpeed)
- [ ] [`Player:GetStepSize`](https://gmodwiki.com/Player:GetStepSize)
- [ ] [`Player:GetSuitPower`](https://gmodwiki.com/Player:GetSuitPower) · 🐛 known bug
- [ ] [`Player:GetTimeoutSeconds`](https://gmodwiki.com/Player:GetTimeoutSeconds)
- [ ] [`Player:GetTool`](https://gmodwiki.com/Player:GetTool)
- [ ] [`Player:GetUnDuckSpeed`](https://gmodwiki.com/Player:GetUnDuckSpeed)
- [ ] [`Player:GetUseEntity`](https://gmodwiki.com/Player:GetUseEntity)
- [ ] [`Player:GetUserGroup`](https://gmodwiki.com/Player:GetUserGroup)
- [ ] [`Player:GetVehicle`](https://gmodwiki.com/Player:GetVehicle)
- [ ] [`Player:GetViewEntity`](https://gmodwiki.com/Player:GetViewEntity)
- [ ] [`Player:GetViewModel`](https://gmodwiki.com/Player:GetViewModel)
- [ ] [`Player:GetViewOffset`](https://gmodwiki.com/Player:GetViewOffset)
- [ ] [`Player:GetViewOffsetDucked`](https://gmodwiki.com/Player:GetViewOffsetDucked)
- [ ] [`Player:GetViewPunchAngles`](https://gmodwiki.com/Player:GetViewPunchAngles)
- [ ] [`Player:GetViewPunchVelocity`](https://gmodwiki.com/Player:GetViewPunchVelocity)
- [ ] [`Player:GetWalkSpeed`](https://gmodwiki.com/Player:GetWalkSpeed)
- [ ] [`Player:GetWeapon`](https://gmodwiki.com/Player:GetWeapon)
- [ ] [`Player:GetWeaponColor`](https://gmodwiki.com/Player:GetWeaponColor)
- [ ] [`Player:GetWeapons`](https://gmodwiki.com/Player:GetWeapons)
- [ ] [`Player:Give`](https://gmodwiki.com/Player:Give)
- [ ] [`Player:GiveAmmo`](https://gmodwiki.com/Player:GiveAmmo)
- [ ] [`Player:HasWeapon`](https://gmodwiki.com/Player:HasWeapon)
- [ ] [`Player:InVehicle`](https://gmodwiki.com/Player:InVehicle)
- [ ] [`Player:IPAddress`](https://gmodwiki.com/Player:IPAddress)
- [ ] [`Player:IsAdmin`](https://gmodwiki.com/Player:IsAdmin)
- [ ] [`Player:IsBot`](https://gmodwiki.com/Player:IsBot)
- [ ] [`Player:IsConnected`](https://gmodwiki.com/Player:IsConnected)
- [ ] [`Player:IsDrivingEntity`](https://gmodwiki.com/Player:IsDrivingEntity)
- [ ] [`Player:IsFrozen`](https://gmodwiki.com/Player:IsFrozen)
- [ ] [`Player:IsFullyAuthenticated`](https://gmodwiki.com/Player:IsFullyAuthenticated)
- [ ] [`Player:IsListenServerHost`](https://gmodwiki.com/Player:IsListenServerHost)
- [ ] [`Player:IsPlayingTaunt`](https://gmodwiki.com/Player:IsPlayingTaunt)
- [ ] [`Player:IsSpeaking`](https://gmodwiki.com/Player:IsSpeaking)
- [ ] [`Player:IsSprinting`](https://gmodwiki.com/Player:IsSprinting)
- [ ] [`Player:IsSuitEquipped`](https://gmodwiki.com/Player:IsSuitEquipped) · 🐛 known bug
- [ ] [`Player:IsSuperAdmin`](https://gmodwiki.com/Player:IsSuperAdmin)
- [ ] [`Player:IsTimingOut`](https://gmodwiki.com/Player:IsTimingOut)
- [ ] [`Player:IsTyping`](https://gmodwiki.com/Player:IsTyping)
- [ ] [`Player:IsUserGroup`](https://gmodwiki.com/Player:IsUserGroup)
- [ ] [`Player:IsWalking`](https://gmodwiki.com/Player:IsWalking)
- [ ] [`Player:IsWorldClicking`](https://gmodwiki.com/Player:IsWorldClicking)
- [ ] [`Player:IsWorldClickingDisabled`](https://gmodwiki.com/Player:IsWorldClickingDisabled)
- [ ] [`Player:KeyDown`](https://gmodwiki.com/Player:KeyDown)
- [ ] [`Player:KeyDownLast`](https://gmodwiki.com/Player:KeyDownLast)
- [ ] [`Player:KeyPressed`](https://gmodwiki.com/Player:KeyPressed)
- [ ] [`Player:KeyReleased`](https://gmodwiki.com/Player:KeyReleased)
- [ ] [`Player:Kick`](https://gmodwiki.com/Player:Kick)
- [ ] [`Player:LagCompensation`](https://gmodwiki.com/Player:LagCompensation) · 🐛 known bug
- [ ] [`Player:LastHitGroup`](https://gmodwiki.com/Player:LastHitGroup)
- [ ] [`Player:LimitHit`](https://gmodwiki.com/Player:LimitHit)
- [ ] [`Player:LocalEyeAngles`](https://gmodwiki.com/Player:LocalEyeAngles) · 🐛 known bug
- [ ] [`Player:Lock`](https://gmodwiki.com/Player:Lock)
- [ ] [`Player:MotionSensorPos`](https://gmodwiki.com/Player:MotionSensorPos)
- [ ] [`Player:Name`](https://gmodwiki.com/Player:Name) · ⚠️ deprecated
- [ ] [`Player:Nick`](https://gmodwiki.com/Player:Nick)
- [ ] [`Player:OwnerSteamID64`](https://gmodwiki.com/Player:OwnerSteamID64)
- [ ] [`Player:PacketLoss`](https://gmodwiki.com/Player:PacketLoss)
- [ ] [`Player:PhysgunUnfreeze`](https://gmodwiki.com/Player:PhysgunUnfreeze)
- [ ] [`Player:PickupObject`](https://gmodwiki.com/Player:PickupObject)
- [ ] [`Player:PickupWeapon`](https://gmodwiki.com/Player:PickupWeapon)
- [ ] [`Player:Ping`](https://gmodwiki.com/Player:Ping)
- [ ] [`Player:PlayStepSound`](https://gmodwiki.com/Player:PlayStepSound)
- [ ] [`Player:PrintMessage`](https://gmodwiki.com/Player:PrintMessage)
- [ ] [`Player:RemoveAllAmmo`](https://gmodwiki.com/Player:RemoveAllAmmo)
- [ ] [`Player:RemoveAllItems`](https://gmodwiki.com/Player:RemoveAllItems)
- [ ] [`Player:RemoveAmmo`](https://gmodwiki.com/Player:RemoveAmmo)
- [ ] [`Player:RemovePData`](https://gmodwiki.com/Player:RemovePData)
- [ ] [`Player:RemoveSuit`](https://gmodwiki.com/Player:RemoveSuit)
- [ ] [`Player:ResetHull`](https://gmodwiki.com/Player:ResetHull)
- [ ] [`Player:RunConsoleCommand`](https://gmodwiki.com/Player:RunConsoleCommand)
- [ ] [`Player:Say`](https://gmodwiki.com/Player:Say)
- [ ] [`Player:ScreenFade`](https://gmodwiki.com/Player:ScreenFade)
- [ ] [`Player:SelectWeapon`](https://gmodwiki.com/Player:SelectWeapon)
- [ ] [`Player:SendHint`](https://gmodwiki.com/Player:SendHint)
- [ ] [`Player:SendLua`](https://gmodwiki.com/Player:SendLua)
- [ ] [`Player:SetActiveWeapon`](https://gmodwiki.com/Player:SetActiveWeapon)
- [ ] [`Player:SetActivity`](https://gmodwiki.com/Player:SetActivity)
- [ ] [`Player:SetAllowFullRotation`](https://gmodwiki.com/Player:SetAllowFullRotation)
- [ ] [`Player:SetAllowWeaponsInVehicle`](https://gmodwiki.com/Player:SetAllowWeaponsInVehicle) · 🐛 known bug
- [ ] [`Player:SetAmmo`](https://gmodwiki.com/Player:SetAmmo)
- [ ] [`Player:SetArmor`](https://gmodwiki.com/Player:SetArmor)
- [ ] [`Player:SetAvoidPlayers`](https://gmodwiki.com/Player:SetAvoidPlayers)
- [ ] [`Player:SetCanWalk`](https://gmodwiki.com/Player:SetCanWalk)
- [ ] [`Player:SetCanZoom`](https://gmodwiki.com/Player:SetCanZoom)
- [ ] [`Player:SetClassID`](https://gmodwiki.com/Player:SetClassID) · 🔒 internal
- [ ] [`Player:SetCrouchedWalkSpeed`](https://gmodwiki.com/Player:SetCrouchedWalkSpeed)
- [ ] [`Player:SetCurrentViewOffset`](https://gmodwiki.com/Player:SetCurrentViewOffset)
- [ ] [`Player:SetDeaths`](https://gmodwiki.com/Player:SetDeaths)
- [ ] [`Player:SetDrivingEntity`](https://gmodwiki.com/Player:SetDrivingEntity) · 🔒 internal
- [ ] [`Player:SetDSP`](https://gmodwiki.com/Player:SetDSP)
- [ ] [`Player:SetDuckSpeed`](https://gmodwiki.com/Player:SetDuckSpeed) · 🐛 known bug
- [ ] [`Player:SetEyeAngles`](https://gmodwiki.com/Player:SetEyeAngles)
- [ ] [`Player:SetFOV`](https://gmodwiki.com/Player:SetFOV)
- [ ] [`Player:SetFrags`](https://gmodwiki.com/Player:SetFrags)
- [ ] [`Player:SetHands`](https://gmodwiki.com/Player:SetHands)
- [ ] [`Player:SetHoveredWidget`](https://gmodwiki.com/Player:SetHoveredWidget)
- [ ] [`Player:SetHull`](https://gmodwiki.com/Player:SetHull)
- [ ] [`Player:SetHullDuck`](https://gmodwiki.com/Player:SetHullDuck)
- [ ] [`Player:SetJumpPower`](https://gmodwiki.com/Player:SetJumpPower)
- [ ] [`Player:SetLadderClimbSpeed`](https://gmodwiki.com/Player:SetLadderClimbSpeed)
- [ ] [`Player:SetLaggedMovementValue`](https://gmodwiki.com/Player:SetLaggedMovementValue)
- [ ] [`Player:SetLastHitGroup`](https://gmodwiki.com/Player:SetLastHitGroup)
- [ ] [`Player:SetMaxArmor`](https://gmodwiki.com/Player:SetMaxArmor)
- [ ] [`Player:SetMaxSpeed`](https://gmodwiki.com/Player:SetMaxSpeed)
- [ ] [`Player:SetNoCollideWithTeammates`](https://gmodwiki.com/Player:SetNoCollideWithTeammates)
- [ ] [`Player:SetNoTarget`](https://gmodwiki.com/Player:SetNoTarget)
- [ ] [`Player:SetObserverMode`](https://gmodwiki.com/Player:SetObserverMode)
- [ ] [`Player:SetPData`](https://gmodwiki.com/Player:SetPData)
- [ ] [`Player:SetPlayerColor`](https://gmodwiki.com/Player:SetPlayerColor)
- [ ] [`Player:SetPressedWidget`](https://gmodwiki.com/Player:SetPressedWidget)
- [ ] [`Player:SetRenderAngles`](https://gmodwiki.com/Player:SetRenderAngles)
- [ ] [`Player:SetRunSpeed`](https://gmodwiki.com/Player:SetRunSpeed)
- [ ] [`Player:SetSlowWalkSpeed`](https://gmodwiki.com/Player:SetSlowWalkSpeed)
- [ ] [`Player:SetStepSize`](https://gmodwiki.com/Player:SetStepSize)
- [ ] [`Player:SetSuitPower`](https://gmodwiki.com/Player:SetSuitPower) · 🐛 known bug
- [ ] [`Player:SetSuppressPickupNotices`](https://gmodwiki.com/Player:SetSuppressPickupNotices)
- [ ] [`Player:SetTeam`](https://gmodwiki.com/Player:SetTeam)
- [ ] [`Player:SetUnDuckSpeed`](https://gmodwiki.com/Player:SetUnDuckSpeed)
- [ ] [`Player:SetupHands`](https://gmodwiki.com/Player:SetupHands)
- [ ] [`Player:SetUserGroup`](https://gmodwiki.com/Player:SetUserGroup)
- [ ] [`Player:SetViewEntity`](https://gmodwiki.com/Player:SetViewEntity)
- [ ] [`Player:SetViewOffset`](https://gmodwiki.com/Player:SetViewOffset)
- [ ] [`Player:SetViewOffsetDucked`](https://gmodwiki.com/Player:SetViewOffsetDucked)
- [ ] [`Player:SetViewPunchAngles`](https://gmodwiki.com/Player:SetViewPunchAngles)
- [ ] [`Player:SetViewPunchVelocity`](https://gmodwiki.com/Player:SetViewPunchVelocity)
- [ ] [`Player:SetWalkSpeed`](https://gmodwiki.com/Player:SetWalkSpeed) · 🐛 known bug
- [ ] [`Player:SetWeaponColor`](https://gmodwiki.com/Player:SetWeaponColor)
- [ ] [`Player:ShouldDropWeapon`](https://gmodwiki.com/Player:ShouldDropWeapon)
- [ ] [`Player:SimulateGravGunDrop`](https://gmodwiki.com/Player:SimulateGravGunDrop)
- [ ] [`Player:SimulateGravGunPickup`](https://gmodwiki.com/Player:SimulateGravGunPickup)
- [ ] [`Player:Spectate`](https://gmodwiki.com/Player:Spectate) · 🐛 known bug
- [ ] [`Player:SpectateEntity`](https://gmodwiki.com/Player:SpectateEntity)
- [ ] [`Player:SprayDecal`](https://gmodwiki.com/Player:SprayDecal)
- [ ] [`Player:SprintDisable`](https://gmodwiki.com/Player:SprintDisable)
- [ ] [`Player:SprintEnable`](https://gmodwiki.com/Player:SprintEnable)
- [ ] [`Player:StartSprinting`](https://gmodwiki.com/Player:StartSprinting) · ⚠️ deprecated
- [ ] [`Player:StartWalking`](https://gmodwiki.com/Player:StartWalking) · ⚠️ deprecated
- [ ] [`Player:SteamID`](https://gmodwiki.com/Player:SteamID)
- [ ] [`Player:SteamID64`](https://gmodwiki.com/Player:SteamID64)
- [ ] [`Player:StopSprinting`](https://gmodwiki.com/Player:StopSprinting) · ⚠️ deprecated
- [ ] [`Player:StopWalking`](https://gmodwiki.com/Player:StopWalking) · ⚠️ deprecated
- [ ] [`Player:StopZooming`](https://gmodwiki.com/Player:StopZooming)
- [ ] [`Player:StripAmmo`](https://gmodwiki.com/Player:StripAmmo) · ⚠️ deprecated
- [ ] [`Player:StripWeapon`](https://gmodwiki.com/Player:StripWeapon)
- [ ] [`Player:StripWeapons`](https://gmodwiki.com/Player:StripWeapons)
- [ ] [`Player:SuppressHint`](https://gmodwiki.com/Player:SuppressHint)
- [ ] [`Player:SwitchToDefaultWeapon`](https://gmodwiki.com/Player:SwitchToDefaultWeapon)
- [ ] [`Player:Team`](https://gmodwiki.com/Player:Team)
- [ ] [`Player:TimeConnected`](https://gmodwiki.com/Player:TimeConnected)
- [ ] [`Player:TraceHullAttack`](https://gmodwiki.com/Player:TraceHullAttack)
- [ ] [`Player:TranslateWeaponActivity`](https://gmodwiki.com/Player:TranslateWeaponActivity)
- [ ] [`Player:UnfreezePhysicsObjects`](https://gmodwiki.com/Player:UnfreezePhysicsObjects)
- [ ] [`Player:UniqueID`](https://gmodwiki.com/Player:UniqueID) · ⚠️ deprecated · 🐛 known bug
- [ ] [`Player:UniqueIDTable`](https://gmodwiki.com/Player:UniqueIDTable)
- [ ] [`Player:UnLock`](https://gmodwiki.com/Player:UnLock)
- [ ] [`Player:UnSpectate`](https://gmodwiki.com/Player:UnSpectate) · 🐛 known bug
- [ ] [`Player:UserID`](https://gmodwiki.com/Player:UserID)
- [ ] [`Player:ViewPunch`](https://gmodwiki.com/Player:ViewPunch)
- [ ] [`Player:ViewPunchReset`](https://gmodwiki.com/Player:ViewPunchReset)

<details>
<summary>✅ 5 tested</summary>

- [x] [`Player:GodDisable`](https://gmodwiki.com/Player:GodDisable) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/player/GodDisable.lua)
- [x] [`Player:GodEnable`](https://gmodwiki.com/Player:GodEnable) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/player/GodEnable.lua)
- [x] [`Player:HasGodMode`](https://gmodwiki.com/Player:HasGodMode) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/player/HasGodMode.lua)
- [x] [`Player:Kill`](https://gmodwiki.com/Player:Kill) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/player/Kill.lua)
- [x] [`Player:KillSilent`](https://gmodwiki.com/Player:KillSilent) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/classes/player/KillSilent.lua)

</details>

</details>

<details id="classes-npc">
<summary><b>NPC</b> · 0/187 · 0% · 🔴 Hard</summary>

- [ ] [`NPC:AddEntityRelationship`](https://gmodwiki.com/NPC:AddEntityRelationship)
- [ ] [`NPC:AddRelationship`](https://gmodwiki.com/NPC:AddRelationship)
- [ ] [`NPC:AdvancePath`](https://gmodwiki.com/NPC:AdvancePath)
- [ ] [`NPC:AlertSound`](https://gmodwiki.com/NPC:AlertSound)
- [ ] [`NPC:AutoMovement`](https://gmodwiki.com/NPC:AutoMovement)
- [ ] [`NPC:BecomeRagdoll`](https://gmodwiki.com/NPC:BecomeRagdoll)
- [ ] [`NPC:CanBuildRoute`](https://gmodwiki.com/NPC:CanBuildRoute)
- [ ] [`NPC:CapabilitiesAdd`](https://gmodwiki.com/NPC:CapabilitiesAdd)
- [ ] [`NPC:CapabilitiesClear`](https://gmodwiki.com/NPC:CapabilitiesClear)
- [ ] [`NPC:CapabilitiesGet`](https://gmodwiki.com/NPC:CapabilitiesGet)
- [ ] [`NPC:CapabilitiesHas`](https://gmodwiki.com/NPC:CapabilitiesHas)
- [ ] [`NPC:CapabilitiesRemove`](https://gmodwiki.com/NPC:CapabilitiesRemove)
- [ ] [`NPC:Classify`](https://gmodwiki.com/NPC:Classify)
- [ ] [`NPC:ClearBlockingEntity`](https://gmodwiki.com/NPC:ClearBlockingEntity)
- [ ] [`NPC:ClearCondition`](https://gmodwiki.com/NPC:ClearCondition)
- [ ] [`NPC:ClearEnemyMemory`](https://gmodwiki.com/NPC:ClearEnemyMemory)
- [ ] [`NPC:ClearExpression`](https://gmodwiki.com/NPC:ClearExpression)
- [ ] [`NPC:ClearGoal`](https://gmodwiki.com/NPC:ClearGoal)
- [ ] [`NPC:ClearSchedule`](https://gmodwiki.com/NPC:ClearSchedule)
- [ ] [`NPC:ConditionID`](https://gmodwiki.com/NPC:ConditionID)
- [ ] [`NPC:ConditionName`](https://gmodwiki.com/NPC:ConditionName)
- [ ] [`NPC:Disposition`](https://gmodwiki.com/NPC:Disposition)
- [ ] [`NPC:DropWeapon`](https://gmodwiki.com/NPC:DropWeapon)
- [ ] [`NPC:ExitScriptedSequence`](https://gmodwiki.com/NPC:ExitScriptedSequence)
- [ ] [`NPC:FearSound`](https://gmodwiki.com/NPC:FearSound)
- [ ] [`NPC:ForgetUnreachable`](https://gmodwiki.com/NPC:ForgetUnreachable)
- [ ] [`NPC:FoundEnemySound`](https://gmodwiki.com/NPC:FoundEnemySound)
- [ ] [`NPC:GetActiveWeapon`](https://gmodwiki.com/NPC:GetActiveWeapon)
- [ ] [`NPC:GetActivity`](https://gmodwiki.com/NPC:GetActivity)
- [ ] [`NPC:GetAimVector`](https://gmodwiki.com/NPC:GetAimVector)
- [ ] [`NPC:GetArrivalActivity`](https://gmodwiki.com/NPC:GetArrivalActivity)
- [ ] [`NPC:GetArrivalDirection`](https://gmodwiki.com/NPC:GetArrivalDirection)
- [ ] [`NPC:GetArrivalDistance`](https://gmodwiki.com/NPC:GetArrivalDistance)
- [ ] [`NPC:GetArrivalSequence`](https://gmodwiki.com/NPC:GetArrivalSequence)
- [ ] [`NPC:GetArrivalSpeed`](https://gmodwiki.com/NPC:GetArrivalSpeed)
- [ ] [`NPC:GetBestSoundHint`](https://gmodwiki.com/NPC:GetBestSoundHint)
- [ ] [`NPC:GetBlockingEntity`](https://gmodwiki.com/NPC:GetBlockingEntity)
- [ ] [`NPC:GetCurGoalType`](https://gmodwiki.com/NPC:GetCurGoalType)
- [ ] [`NPC:GetCurrentSchedule`](https://gmodwiki.com/NPC:GetCurrentSchedule)
- [ ] [`NPC:GetCurrentWeaponProficiency`](https://gmodwiki.com/NPC:GetCurrentWeaponProficiency)
- [ ] [`NPC:GetCurWaypointPos`](https://gmodwiki.com/NPC:GetCurWaypointPos)
- [ ] [`NPC:GetEnemy`](https://gmodwiki.com/NPC:GetEnemy) · 🐛 known bug
- [ ] [`NPC:GetEnemyFirstTimeSeen`](https://gmodwiki.com/NPC:GetEnemyFirstTimeSeen)
- [ ] [`NPC:GetEnemyLastKnownPos`](https://gmodwiki.com/NPC:GetEnemyLastKnownPos)
- [ ] [`NPC:GetEnemyLastSeenPos`](https://gmodwiki.com/NPC:GetEnemyLastSeenPos)
- [ ] [`NPC:GetEnemyLastTimeSeen`](https://gmodwiki.com/NPC:GetEnemyLastTimeSeen)
- [ ] [`NPC:GetExpression`](https://gmodwiki.com/NPC:GetExpression)
- [ ] [`NPC:GetEyeDirection`](https://gmodwiki.com/NPC:GetEyeDirection)
- [ ] [`NPC:GetFOV`](https://gmodwiki.com/NPC:GetFOV)
- [ ] [`NPC:GetGoalPos`](https://gmodwiki.com/NPC:GetGoalPos)
- [ ] [`NPC:GetGoalTarget`](https://gmodwiki.com/NPC:GetGoalTarget)
- [ ] [`NPC:GetGoalTolerance`](https://gmodwiki.com/NPC:GetGoalTolerance)
- [ ] [`NPC:GetHeadDirection`](https://gmodwiki.com/NPC:GetHeadDirection)
- [ ] [`NPC:GetHullType`](https://gmodwiki.com/NPC:GetHullType)
- [ ] [`NPC:GetIdealActivity`](https://gmodwiki.com/NPC:GetIdealActivity)
- [ ] [`NPC:GetIdealMoveAcceleration`](https://gmodwiki.com/NPC:GetIdealMoveAcceleration)
- [ ] [`NPC:GetIdealMoveSpeed`](https://gmodwiki.com/NPC:GetIdealMoveSpeed)
- [ ] [`NPC:GetIdealSequence`](https://gmodwiki.com/NPC:GetIdealSequence)
- [ ] [`NPC:GetIdealYaw`](https://gmodwiki.com/NPC:GetIdealYaw)
- [ ] [`NPC:GetKnownEnemies`](https://gmodwiki.com/NPC:GetKnownEnemies)
- [ ] [`NPC:GetKnownEnemyCount`](https://gmodwiki.com/NPC:GetKnownEnemyCount)
- [ ] [`NPC:GetLastDamageTime`](https://gmodwiki.com/NPC:GetLastDamageTime)
- [ ] [`NPC:GetLastPosition`](https://gmodwiki.com/NPC:GetLastPosition)
- [ ] [`NPC:GetLastTimeTookDamageFromEnemy`](https://gmodwiki.com/NPC:GetLastTimeTookDamageFromEnemy)
- [ ] [`NPC:GetMaxLookDistance`](https://gmodwiki.com/NPC:GetMaxLookDistance)
- [ ] [`NPC:GetMinMoveCheckDist`](https://gmodwiki.com/NPC:GetMinMoveCheckDist)
- [ ] [`NPC:GetMinMoveStopDist`](https://gmodwiki.com/NPC:GetMinMoveStopDist)
- [ ] [`NPC:GetMoveDelay`](https://gmodwiki.com/NPC:GetMoveDelay)
- [ ] [`NPC:GetMoveInterval`](https://gmodwiki.com/NPC:GetMoveInterval)
- [ ] [`NPC:GetMovementActivity`](https://gmodwiki.com/NPC:GetMovementActivity)
- [ ] [`NPC:GetMovementSequence`](https://gmodwiki.com/NPC:GetMovementSequence)
- [ ] [`NPC:GetMoveVelocity`](https://gmodwiki.com/NPC:GetMoveVelocity)
- [ ] [`NPC:GetNavType`](https://gmodwiki.com/NPC:GetNavType)
- [ ] [`NPC:GetNearestSquadMember`](https://gmodwiki.com/NPC:GetNearestSquadMember)
- [ ] [`NPC:GetNextWaypointPos`](https://gmodwiki.com/NPC:GetNextWaypointPos)
- [ ] [`NPC:GetNPCState`](https://gmodwiki.com/NPC:GetNPCState)
- [ ] [`NPC:GetPathDistanceToGoal`](https://gmodwiki.com/NPC:GetPathDistanceToGoal)
- [ ] [`NPC:GetPathTimeToGoal`](https://gmodwiki.com/NPC:GetPathTimeToGoal)
- [ ] [`NPC:GetShootPos`](https://gmodwiki.com/NPC:GetShootPos)
- [ ] [`NPC:GetSquad`](https://gmodwiki.com/NPC:GetSquad)
- [ ] [`NPC:GetStepHeight`](https://gmodwiki.com/NPC:GetStepHeight)
- [ ] [`NPC:GetTarget`](https://gmodwiki.com/NPC:GetTarget) · 🐛 known bug
- [ ] [`NPC:GetTaskStatus`](https://gmodwiki.com/NPC:GetTaskStatus)
- [ ] [`NPC:GetTimeEnemyLastReacquired`](https://gmodwiki.com/NPC:GetTimeEnemyLastReacquired)
- [ ] [`NPC:GetViewOffset`](https://gmodwiki.com/NPC:GetViewOffset)
- [ ] [`NPC:GetWeapon`](https://gmodwiki.com/NPC:GetWeapon)
- [ ] [`NPC:GetWeapons`](https://gmodwiki.com/NPC:GetWeapons)
- [ ] [`NPC:Give`](https://gmodwiki.com/NPC:Give)
- [ ] [`NPC:HasCondition`](https://gmodwiki.com/NPC:HasCondition)
- [ ] [`NPC:HasEnemyEluded`](https://gmodwiki.com/NPC:HasEnemyEluded)
- [ ] [`NPC:HasEnemyMemory`](https://gmodwiki.com/NPC:HasEnemyMemory)
- [ ] [`NPC:HasObstacles`](https://gmodwiki.com/NPC:HasObstacles)
- [ ] [`NPC:IdleSound`](https://gmodwiki.com/NPC:IdleSound)
- [ ] [`NPC:IgnoreEnemyUntil`](https://gmodwiki.com/NPC:IgnoreEnemyUntil)
- [ ] [`NPC:IsCrouching`](https://gmodwiki.com/NPC:IsCrouching)
- [ ] [`NPC:IsCurrentSchedule`](https://gmodwiki.com/NPC:IsCurrentSchedule)
- [ ] [`NPC:IsCurWaypointGoal`](https://gmodwiki.com/NPC:IsCurWaypointGoal)
- [ ] [`NPC:IsFacingIdealYaw`](https://gmodwiki.com/NPC:IsFacingIdealYaw)
- [ ] [`NPC:IsGoalActive`](https://gmodwiki.com/NPC:IsGoalActive)
- [ ] [`NPC:IsInViewCone`](https://gmodwiki.com/NPC:IsInViewCone)
- [ ] [`NPC:IsMoveYawLocked`](https://gmodwiki.com/NPC:IsMoveYawLocked)
- [ ] [`NPC:IsMoving`](https://gmodwiki.com/NPC:IsMoving)
- [ ] [`NPC:IsRunningBehavior`](https://gmodwiki.com/NPC:IsRunningBehavior)
- [ ] [`NPC:IsSquadLeader`](https://gmodwiki.com/NPC:IsSquadLeader)
- [ ] [`NPC:IsUnforgettable`](https://gmodwiki.com/NPC:IsUnforgettable)
- [ ] [`NPC:IsUnreachable`](https://gmodwiki.com/NPC:IsUnreachable)
- [ ] [`NPC:LostEnemySound`](https://gmodwiki.com/NPC:LostEnemySound)
- [ ] [`NPC:MaintainActivity`](https://gmodwiki.com/NPC:MaintainActivity)
- [ ] [`NPC:MarkEnemyAsEluded`](https://gmodwiki.com/NPC:MarkEnemyAsEluded)
- [ ] [`NPC:MarkTookDamageFromEnemy`](https://gmodwiki.com/NPC:MarkTookDamageFromEnemy)
- [ ] [`NPC:MoveClimbExec`](https://gmodwiki.com/NPC:MoveClimbExec)
- [ ] [`NPC:MoveClimbStart`](https://gmodwiki.com/NPC:MoveClimbStart)
- [ ] [`NPC:MoveClimbStop`](https://gmodwiki.com/NPC:MoveClimbStop)
- [ ] [`NPC:MoveGroundStep`](https://gmodwiki.com/NPC:MoveGroundStep)
- [ ] [`NPC:MoveJumpExec`](https://gmodwiki.com/NPC:MoveJumpExec)
- [ ] [`NPC:MoveJumpStart`](https://gmodwiki.com/NPC:MoveJumpStart)
- [ ] [`NPC:MoveJumpStop`](https://gmodwiki.com/NPC:MoveJumpStop)
- [ ] [`NPC:MoveOrder`](https://gmodwiki.com/NPC:MoveOrder)
- [ ] [`NPC:MovePause`](https://gmodwiki.com/NPC:MovePause)
- [ ] [`NPC:MoveStart`](https://gmodwiki.com/NPC:MoveStart)
- [ ] [`NPC:MoveStop`](https://gmodwiki.com/NPC:MoveStop)
- [ ] [`NPC:NavSetGoal`](https://gmodwiki.com/NPC:NavSetGoal)
- [ ] [`NPC:NavSetGoalPos`](https://gmodwiki.com/NPC:NavSetGoalPos)
- [ ] [`NPC:NavSetGoalTarget`](https://gmodwiki.com/NPC:NavSetGoalTarget)
- [ ] [`NPC:NavSetRandomGoal`](https://gmodwiki.com/NPC:NavSetRandomGoal)
- [ ] [`NPC:NavSetWanderGoal`](https://gmodwiki.com/NPC:NavSetWanderGoal)
- [ ] [`NPC:PickupWeapon`](https://gmodwiki.com/NPC:PickupWeapon)
- [ ] [`NPC:PlaySentence`](https://gmodwiki.com/NPC:PlaySentence)
- [ ] [`NPC:RememberUnreachable`](https://gmodwiki.com/NPC:RememberUnreachable)
- [ ] [`NPC:RemoveIgnoreConditions`](https://gmodwiki.com/NPC:RemoveIgnoreConditions)
- [ ] [`NPC:ResetIdealActivity`](https://gmodwiki.com/NPC:ResetIdealActivity)
- [ ] [`NPC:ResetMoveCalc`](https://gmodwiki.com/NPC:ResetMoveCalc)
- [ ] [`NPC:RunEngineTask`](https://gmodwiki.com/NPC:RunEngineTask)
- [ ] [`NPC:SelectWeapon`](https://gmodwiki.com/NPC:SelectWeapon)
- [ ] [`NPC:SentenceStop`](https://gmodwiki.com/NPC:SentenceStop)
- [ ] [`NPC:SetActivity`](https://gmodwiki.com/NPC:SetActivity)
- [ ] [`NPC:SetArrivalActivity`](https://gmodwiki.com/NPC:SetArrivalActivity)
- [ ] [`NPC:SetArrivalDirection`](https://gmodwiki.com/NPC:SetArrivalDirection)
- [ ] [`NPC:SetArrivalDistance`](https://gmodwiki.com/NPC:SetArrivalDistance)
- [ ] [`NPC:SetArrivalSequence`](https://gmodwiki.com/NPC:SetArrivalSequence)
- [ ] [`NPC:SetArrivalSpeed`](https://gmodwiki.com/NPC:SetArrivalSpeed)
- [ ] [`NPC:SetCondition`](https://gmodwiki.com/NPC:SetCondition)
- [ ] [`NPC:SetCurrentWeaponProficiency`](https://gmodwiki.com/NPC:SetCurrentWeaponProficiency)
- [ ] [`NPC:SetEnemy`](https://gmodwiki.com/NPC:SetEnemy)
- [ ] [`NPC:SetExpression`](https://gmodwiki.com/NPC:SetExpression)
- [ ] [`NPC:SetForceCrouch`](https://gmodwiki.com/NPC:SetForceCrouch)
- [ ] [`NPC:SetFOV`](https://gmodwiki.com/NPC:SetFOV)
- [ ] [`NPC:SetGoalTolerance`](https://gmodwiki.com/NPC:SetGoalTolerance)
- [ ] [`NPC:SetHullSizeNormal`](https://gmodwiki.com/NPC:SetHullSizeNormal)
- [ ] [`NPC:SetHullType`](https://gmodwiki.com/NPC:SetHullType)
- [ ] [`NPC:SetIdealActivity`](https://gmodwiki.com/NPC:SetIdealActivity)
- [ ] [`NPC:SetIdealSequence`](https://gmodwiki.com/NPC:SetIdealSequence)
- [ ] [`NPC:SetIdealYaw`](https://gmodwiki.com/NPC:SetIdealYaw)
- [ ] [`NPC:SetIdealYawAndUpdate`](https://gmodwiki.com/NPC:SetIdealYawAndUpdate)
- [ ] [`NPC:SetIgnoreConditions`](https://gmodwiki.com/NPC:SetIgnoreConditions)
- [ ] [`NPC:SetLastPosition`](https://gmodwiki.com/NPC:SetLastPosition)
- [ ] [`NPC:SetMaxLookDistance`](https://gmodwiki.com/NPC:SetMaxLookDistance)
- [ ] [`NPC:SetMaxRouteRebuildTime`](https://gmodwiki.com/NPC:SetMaxRouteRebuildTime)
- [ ] [`NPC:SetMoveDelay`](https://gmodwiki.com/NPC:SetMoveDelay)
- [ ] [`NPC:SetMoveInterval`](https://gmodwiki.com/NPC:SetMoveInterval)
- [ ] [`NPC:SetMovementActivity`](https://gmodwiki.com/NPC:SetMovementActivity)
- [ ] [`NPC:SetMovementSequence`](https://gmodwiki.com/NPC:SetMovementSequence)
- [ ] [`NPC:SetMoveVelocity`](https://gmodwiki.com/NPC:SetMoveVelocity)
- [ ] [`NPC:SetMoveYawLocked`](https://gmodwiki.com/NPC:SetMoveYawLocked)
- [ ] [`NPC:SetNavType`](https://gmodwiki.com/NPC:SetNavType)
- [ ] [`NPC:SetNPCState`](https://gmodwiki.com/NPC:SetNPCState)
- [ ] [`NPC:SetSchedule`](https://gmodwiki.com/NPC:SetSchedule)
- [ ] [`NPC:SetSquad`](https://gmodwiki.com/NPC:SetSquad)
- [ ] [`NPC:SetStepHeight`](https://gmodwiki.com/NPC:SetStepHeight)
- [ ] [`NPC:SetTarget`](https://gmodwiki.com/NPC:SetTarget)
- [ ] [`NPC:SetTaskStatus`](https://gmodwiki.com/NPC:SetTaskStatus)
- [ ] [`NPC:SetUnforgettable`](https://gmodwiki.com/NPC:SetUnforgettable)
- [ ] [`NPC:SetViewOffset`](https://gmodwiki.com/NPC:SetViewOffset)
- [ ] [`NPC:StartEngineTask`](https://gmodwiki.com/NPC:StartEngineTask)
- [ ] [`NPC:StopMoving`](https://gmodwiki.com/NPC:StopMoving)
- [ ] [`NPC:TargetOrder`](https://gmodwiki.com/NPC:TargetOrder)
- [ ] [`NPC:TaskComplete`](https://gmodwiki.com/NPC:TaskComplete)
- [ ] [`NPC:TaskFail`](https://gmodwiki.com/NPC:TaskFail)
- [ ] [`NPC:UpdateEnemyMemory`](https://gmodwiki.com/NPC:UpdateEnemyMemory)
- [ ] [`NPC:UpdateTurnActivity`](https://gmodwiki.com/NPC:UpdateTurnActivity)
- [ ] [`NPC:UpdateYaw`](https://gmodwiki.com/NPC:UpdateYaw)
- [ ] [`NPC:UseActBusyBehavior`](https://gmodwiki.com/NPC:UseActBusyBehavior)
- [ ] [`NPC:UseAssaultBehavior`](https://gmodwiki.com/NPC:UseAssaultBehavior)
- [ ] [`NPC:UseFollowBehavior`](https://gmodwiki.com/NPC:UseFollowBehavior)
- [ ] [`NPC:UseFuncTankBehavior`](https://gmodwiki.com/NPC:UseFuncTankBehavior)
- [ ] [`NPC:UseLeadBehavior`](https://gmodwiki.com/NPC:UseLeadBehavior)
- [ ] [`NPC:UseNoBehavior`](https://gmodwiki.com/NPC:UseNoBehavior)

</details>

<details id="classes-cnavarea">
<summary><b>CNavArea</b> · 0/78 · 0% · 🔴 Hard</summary>

- [ ] [`CNavArea:AddAttributes`](https://gmodwiki.com/CNavArea:AddAttributes)
- [ ] [`CNavArea:AddHidingSpot`](https://gmodwiki.com/CNavArea:AddHidingSpot)
- [ ] [`CNavArea:AddToClosedList`](https://gmodwiki.com/CNavArea:AddToClosedList)
- [ ] [`CNavArea:AddToOpenList`](https://gmodwiki.com/CNavArea:AddToOpenList)
- [ ] [`CNavArea:ClearSearchLists`](https://gmodwiki.com/CNavArea:ClearSearchLists)
- [ ] [`CNavArea:ComputeAdjacentConnectionHeightChange`](https://gmodwiki.com/CNavArea:ComputeAdjacentConnectionHeightChange)
- [ ] [`CNavArea:ComputeDirection`](https://gmodwiki.com/CNavArea:ComputeDirection)
- [ ] [`CNavArea:ComputeGroundHeightChange`](https://gmodwiki.com/CNavArea:ComputeGroundHeightChange)
- [ ] [`CNavArea:ConnectTo`](https://gmodwiki.com/CNavArea:ConnectTo)
- [ ] [`CNavArea:Contains`](https://gmodwiki.com/CNavArea:Contains)
- [ ] [`CNavArea:Disconnect`](https://gmodwiki.com/CNavArea:Disconnect)
- [ ] [`CNavArea:Draw`](https://gmodwiki.com/CNavArea:Draw)
- [ ] [`CNavArea:DrawSpots`](https://gmodwiki.com/CNavArea:DrawSpots)
- [ ] [`CNavArea:GetAdjacentAreaDistances`](https://gmodwiki.com/CNavArea:GetAdjacentAreaDistances)
- [ ] [`CNavArea:GetAdjacentAreas`](https://gmodwiki.com/CNavArea:GetAdjacentAreas)
- [ ] [`CNavArea:GetAdjacentAreasAtSide`](https://gmodwiki.com/CNavArea:GetAdjacentAreasAtSide)
- [ ] [`CNavArea:GetAdjacentCount`](https://gmodwiki.com/CNavArea:GetAdjacentCount)
- [ ] [`CNavArea:GetAdjacentCountAtSide`](https://gmodwiki.com/CNavArea:GetAdjacentCountAtSide)
- [ ] [`CNavArea:GetAttributes`](https://gmodwiki.com/CNavArea:GetAttributes)
- [ ] [`CNavArea:GetCenter`](https://gmodwiki.com/CNavArea:GetCenter)
- [ ] [`CNavArea:GetClosestPointOnArea`](https://gmodwiki.com/CNavArea:GetClosestPointOnArea)
- [ ] [`CNavArea:GetCorner`](https://gmodwiki.com/CNavArea:GetCorner)
- [ ] [`CNavArea:GetCostSoFar`](https://gmodwiki.com/CNavArea:GetCostSoFar)
- [ ] [`CNavArea:GetExposedSpots`](https://gmodwiki.com/CNavArea:GetExposedSpots)
- [ ] [`CNavArea:GetExtentInfo`](https://gmodwiki.com/CNavArea:GetExtentInfo)
- [ ] [`CNavArea:GetHidingSpots`](https://gmodwiki.com/CNavArea:GetHidingSpots)
- [ ] [`CNavArea:GetID`](https://gmodwiki.com/CNavArea:GetID)
- [ ] [`CNavArea:GetIncomingConnectionDistances`](https://gmodwiki.com/CNavArea:GetIncomingConnectionDistances)
- [ ] [`CNavArea:GetIncomingConnections`](https://gmodwiki.com/CNavArea:GetIncomingConnections)
- [ ] [`CNavArea:GetIncomingConnectionsAtSide`](https://gmodwiki.com/CNavArea:GetIncomingConnectionsAtSide)
- [ ] [`CNavArea:GetLadders`](https://gmodwiki.com/CNavArea:GetLadders)
- [ ] [`CNavArea:GetLaddersAtSide`](https://gmodwiki.com/CNavArea:GetLaddersAtSide)
- [ ] [`CNavArea:GetLightIntensity`](https://gmodwiki.com/CNavArea:GetLightIntensity)
- [ ] [`CNavArea:GetParent`](https://gmodwiki.com/CNavArea:GetParent)
- [ ] [`CNavArea:GetParentHow`](https://gmodwiki.com/CNavArea:GetParentHow)
- [ ] [`CNavArea:GetPlace`](https://gmodwiki.com/CNavArea:GetPlace)
- [ ] [`CNavArea:GetRandomAdjacentAreaAtSide`](https://gmodwiki.com/CNavArea:GetRandomAdjacentAreaAtSide)
- [ ] [`CNavArea:GetRandomPoint`](https://gmodwiki.com/CNavArea:GetRandomPoint)
- [ ] [`CNavArea:GetSizeX`](https://gmodwiki.com/CNavArea:GetSizeX)
- [ ] [`CNavArea:GetSizeY`](https://gmodwiki.com/CNavArea:GetSizeY)
- [ ] [`CNavArea:GetSpotEncounters`](https://gmodwiki.com/CNavArea:GetSpotEncounters)
- [ ] [`CNavArea:GetTotalCost`](https://gmodwiki.com/CNavArea:GetTotalCost)
- [ ] [`CNavArea:GetVisibleAreas`](https://gmodwiki.com/CNavArea:GetVisibleAreas)
- [ ] [`CNavArea:GetZ`](https://gmodwiki.com/CNavArea:GetZ)
- [ ] [`CNavArea:HasAttributes`](https://gmodwiki.com/CNavArea:HasAttributes)
- [ ] [`CNavArea:IsBlocked`](https://gmodwiki.com/CNavArea:IsBlocked)
- [ ] [`CNavArea:IsClosed`](https://gmodwiki.com/CNavArea:IsClosed)
- [ ] [`CNavArea:IsCompletelyVisible`](https://gmodwiki.com/CNavArea:IsCompletelyVisible)
- [ ] [`CNavArea:IsConnected`](https://gmodwiki.com/CNavArea:IsConnected)
- [ ] [`CNavArea:IsConnectedAtSide`](https://gmodwiki.com/CNavArea:IsConnectedAtSide)
- [ ] [`CNavArea:IsCoplanar`](https://gmodwiki.com/CNavArea:IsCoplanar)
- [ ] [`CNavArea:IsDamaging`](https://gmodwiki.com/CNavArea:IsDamaging)
- [ ] [`CNavArea:IsFlat`](https://gmodwiki.com/CNavArea:IsFlat)
- [ ] [`CNavArea:IsOpen`](https://gmodwiki.com/CNavArea:IsOpen)
- [ ] [`CNavArea:IsOpenListEmpty`](https://gmodwiki.com/CNavArea:IsOpenListEmpty)
- [ ] [`CNavArea:IsOverlapping`](https://gmodwiki.com/CNavArea:IsOverlapping)
- [ ] [`CNavArea:IsOverlappingArea`](https://gmodwiki.com/CNavArea:IsOverlappingArea)
- [ ] [`CNavArea:IsPartiallyVisible`](https://gmodwiki.com/CNavArea:IsPartiallyVisible)
- [ ] [`CNavArea:IsPotentiallyVisible`](https://gmodwiki.com/CNavArea:IsPotentiallyVisible)
- [ ] [`CNavArea:IsRoughlySquare`](https://gmodwiki.com/CNavArea:IsRoughlySquare)
- [ ] [`CNavArea:IsUnderwater`](https://gmodwiki.com/CNavArea:IsUnderwater)
- [ ] [`CNavArea:IsValid`](https://gmodwiki.com/CNavArea:IsValid)
- [ ] [`CNavArea:IsVisible`](https://gmodwiki.com/CNavArea:IsVisible)
- [ ] [`CNavArea:MarkAsBlocked`](https://gmodwiki.com/CNavArea:MarkAsBlocked)
- [ ] [`CNavArea:MarkAsDamaging`](https://gmodwiki.com/CNavArea:MarkAsDamaging)
- [ ] [`CNavArea:MarkAsUnblocked`](https://gmodwiki.com/CNavArea:MarkAsUnblocked)
- [ ] [`CNavArea:PlaceOnGround`](https://gmodwiki.com/CNavArea:PlaceOnGround)
- [ ] [`CNavArea:PopOpenList`](https://gmodwiki.com/CNavArea:PopOpenList)
- [ ] [`CNavArea:Remove`](https://gmodwiki.com/CNavArea:Remove)
- [ ] [`CNavArea:RemoveAttributes`](https://gmodwiki.com/CNavArea:RemoveAttributes)
- [ ] [`CNavArea:RemoveFromClosedList`](https://gmodwiki.com/CNavArea:RemoveFromClosedList) · ⚠️ deprecated
- [ ] [`CNavArea:SetAttributes`](https://gmodwiki.com/CNavArea:SetAttributes)
- [ ] [`CNavArea:SetCorner`](https://gmodwiki.com/CNavArea:SetCorner)
- [ ] [`CNavArea:SetCostSoFar`](https://gmodwiki.com/CNavArea:SetCostSoFar)
- [ ] [`CNavArea:SetParent`](https://gmodwiki.com/CNavArea:SetParent)
- [ ] [`CNavArea:SetPlace`](https://gmodwiki.com/CNavArea:SetPlace)
- [ ] [`CNavArea:SetTotalCost`](https://gmodwiki.com/CNavArea:SetTotalCost)
- [ ] [`CNavArea:UpdateOnOpenList`](https://gmodwiki.com/CNavArea:UpdateOnOpenList)

</details>

<details id="classes-cmovedata">
<summary><b>CMoveData</b> · 0/48 · 0% · 🔴 Hard</summary>

- [ ] [`CMoveData:AddKey`](https://gmodwiki.com/CMoveData:AddKey)
- [ ] [`CMoveData:GetAbsMoveAngles`](https://gmodwiki.com/CMoveData:GetAbsMoveAngles)
- [ ] [`CMoveData:GetAngles`](https://gmodwiki.com/CMoveData:GetAngles)
- [ ] [`CMoveData:GetButtons`](https://gmodwiki.com/CMoveData:GetButtons)
- [ ] [`CMoveData:GetConstraintCenter`](https://gmodwiki.com/CMoveData:GetConstraintCenter)
- [ ] [`CMoveData:GetConstraintRadius`](https://gmodwiki.com/CMoveData:GetConstraintRadius)
- [ ] [`CMoveData:GetConstraintSpeedScale`](https://gmodwiki.com/CMoveData:GetConstraintSpeedScale)
- [ ] [`CMoveData:GetConstraintWidth`](https://gmodwiki.com/CMoveData:GetConstraintWidth)
- [ ] [`CMoveData:GetFinalIdealVelocity`](https://gmodwiki.com/CMoveData:GetFinalIdealVelocity)
- [ ] [`CMoveData:GetFinalJumpVelocity`](https://gmodwiki.com/CMoveData:GetFinalJumpVelocity)
- [ ] [`CMoveData:GetFinalStepHeight`](https://gmodwiki.com/CMoveData:GetFinalStepHeight)
- [ ] [`CMoveData:GetForwardSpeed`](https://gmodwiki.com/CMoveData:GetForwardSpeed)
- [ ] [`CMoveData:GetImpulseCommand`](https://gmodwiki.com/CMoveData:GetImpulseCommand)
- [ ] [`CMoveData:GetMaxClientSpeed`](https://gmodwiki.com/CMoveData:GetMaxClientSpeed)
- [ ] [`CMoveData:GetMaxSpeed`](https://gmodwiki.com/CMoveData:GetMaxSpeed)
- [ ] [`CMoveData:GetMoveAngles`](https://gmodwiki.com/CMoveData:GetMoveAngles)
- [ ] [`CMoveData:GetOldAngles`](https://gmodwiki.com/CMoveData:GetOldAngles)
- [ ] [`CMoveData:GetOldButtons`](https://gmodwiki.com/CMoveData:GetOldButtons)
- [ ] [`CMoveData:GetOrigin`](https://gmodwiki.com/CMoveData:GetOrigin)
- [ ] [`CMoveData:GetSideSpeed`](https://gmodwiki.com/CMoveData:GetSideSpeed)
- [ ] [`CMoveData:GetUpSpeed`](https://gmodwiki.com/CMoveData:GetUpSpeed)
- [ ] [`CMoveData:GetVelocity`](https://gmodwiki.com/CMoveData:GetVelocity) · 🐛 known bug
- [ ] [`CMoveData:KeyDown`](https://gmodwiki.com/CMoveData:KeyDown)
- [ ] [`CMoveData:KeyPressed`](https://gmodwiki.com/CMoveData:KeyPressed)
- [ ] [`CMoveData:KeyReleased`](https://gmodwiki.com/CMoveData:KeyReleased)
- [ ] [`CMoveData:KeyWasDown`](https://gmodwiki.com/CMoveData:KeyWasDown)
- [ ] [`CMoveData:RemoveKey`](https://gmodwiki.com/CMoveData:RemoveKey)
- [ ] [`CMoveData:SetAbsMoveAngles`](https://gmodwiki.com/CMoveData:SetAbsMoveAngles)
- [ ] [`CMoveData:SetAngles`](https://gmodwiki.com/CMoveData:SetAngles) · 🐛 known bug
- [ ] [`CMoveData:SetButtons`](https://gmodwiki.com/CMoveData:SetButtons)
- [ ] [`CMoveData:SetConstraintCenter`](https://gmodwiki.com/CMoveData:SetConstraintCenter)
- [ ] [`CMoveData:SetConstraintRadius`](https://gmodwiki.com/CMoveData:SetConstraintRadius)
- [ ] [`CMoveData:SetConstraintSpeedScale`](https://gmodwiki.com/CMoveData:SetConstraintSpeedScale)
- [ ] [`CMoveData:SetConstraintWidth`](https://gmodwiki.com/CMoveData:SetConstraintWidth)
- [ ] [`CMoveData:SetFinalIdealVelocity`](https://gmodwiki.com/CMoveData:SetFinalIdealVelocity)
- [ ] [`CMoveData:SetFinalJumpVelocity`](https://gmodwiki.com/CMoveData:SetFinalJumpVelocity)
- [ ] [`CMoveData:SetFinalStepHeight`](https://gmodwiki.com/CMoveData:SetFinalStepHeight)
- [ ] [`CMoveData:SetForwardSpeed`](https://gmodwiki.com/CMoveData:SetForwardSpeed)
- [ ] [`CMoveData:SetImpulseCommand`](https://gmodwiki.com/CMoveData:SetImpulseCommand)
- [ ] [`CMoveData:SetMaxClientSpeed`](https://gmodwiki.com/CMoveData:SetMaxClientSpeed)
- [ ] [`CMoveData:SetMaxSpeed`](https://gmodwiki.com/CMoveData:SetMaxSpeed)
- [ ] [`CMoveData:SetMoveAngles`](https://gmodwiki.com/CMoveData:SetMoveAngles)
- [ ] [`CMoveData:SetOldAngles`](https://gmodwiki.com/CMoveData:SetOldAngles)
- [ ] [`CMoveData:SetOldButtons`](https://gmodwiki.com/CMoveData:SetOldButtons)
- [ ] [`CMoveData:SetOrigin`](https://gmodwiki.com/CMoveData:SetOrigin)
- [ ] [`CMoveData:SetSideSpeed`](https://gmodwiki.com/CMoveData:SetSideSpeed)
- [ ] [`CMoveData:SetUpSpeed`](https://gmodwiki.com/CMoveData:SetUpSpeed)
- [ ] [`CMoveData:SetVelocity`](https://gmodwiki.com/CMoveData:SetVelocity)

</details>

<details id="classes-vehicle">
<summary><b>Vehicle</b> · 0/48 · 0% · 🟡 Medium</summary>

- [ ] [`Vehicle:BoostTimeLeft`](https://gmodwiki.com/Vehicle:BoostTimeLeft)
- [ ] [`Vehicle:CheckExitPoint`](https://gmodwiki.com/Vehicle:CheckExitPoint)
- [ ] [`Vehicle:EnableEngine`](https://gmodwiki.com/Vehicle:EnableEngine)
- [ ] [`Vehicle:GetCameraDistance`](https://gmodwiki.com/Vehicle:GetCameraDistance)
- [ ] [`Vehicle:GetDriver`](https://gmodwiki.com/Vehicle:GetDriver)
- [ ] [`Vehicle:GetHLSpeed`](https://gmodwiki.com/Vehicle:GetHLSpeed)
- [ ] [`Vehicle:GetMaxSpeed`](https://gmodwiki.com/Vehicle:GetMaxSpeed)
- [ ] [`Vehicle:GetOperatingParams`](https://gmodwiki.com/Vehicle:GetOperatingParams)
- [ ] [`Vehicle:GetPassenger`](https://gmodwiki.com/Vehicle:GetPassenger)
- [ ] [`Vehicle:GetPassengerSeatPoint`](https://gmodwiki.com/Vehicle:GetPassengerSeatPoint)
- [ ] [`Vehicle:GetRPM`](https://gmodwiki.com/Vehicle:GetRPM)
- [ ] [`Vehicle:GetSpeed`](https://gmodwiki.com/Vehicle:GetSpeed)
- [ ] [`Vehicle:GetSteering`](https://gmodwiki.com/Vehicle:GetSteering)
- [ ] [`Vehicle:GetSteeringDegrees`](https://gmodwiki.com/Vehicle:GetSteeringDegrees)
- [ ] [`Vehicle:GetThirdPersonMode`](https://gmodwiki.com/Vehicle:GetThirdPersonMode)
- [ ] [`Vehicle:GetThrottle`](https://gmodwiki.com/Vehicle:GetThrottle)
- [ ] [`Vehicle:GetVehicleClass`](https://gmodwiki.com/Vehicle:GetVehicleClass)
- [ ] [`Vehicle:GetVehicleParams`](https://gmodwiki.com/Vehicle:GetVehicleParams)
- [ ] [`Vehicle:GetVehicleViewPosition`](https://gmodwiki.com/Vehicle:GetVehicleViewPosition)
- [ ] [`Vehicle:GetWheel`](https://gmodwiki.com/Vehicle:GetWheel)
- [ ] [`Vehicle:GetWheelBaseHeight`](https://gmodwiki.com/Vehicle:GetWheelBaseHeight)
- [ ] [`Vehicle:GetWheelContactPoint`](https://gmodwiki.com/Vehicle:GetWheelContactPoint)
- [ ] [`Vehicle:GetWheelCount`](https://gmodwiki.com/Vehicle:GetWheelCount)
- [ ] [`Vehicle:GetWheelTotalHeight`](https://gmodwiki.com/Vehicle:GetWheelTotalHeight)
- [ ] [`Vehicle:HasBoost`](https://gmodwiki.com/Vehicle:HasBoost)
- [ ] [`Vehicle:HasBrakePedal`](https://gmodwiki.com/Vehicle:HasBrakePedal)
- [ ] [`Vehicle:IsBoosting`](https://gmodwiki.com/Vehicle:IsBoosting)
- [ ] [`Vehicle:IsEngineEnabled`](https://gmodwiki.com/Vehicle:IsEngineEnabled)
- [ ] [`Vehicle:IsEngineStarted`](https://gmodwiki.com/Vehicle:IsEngineStarted)
- [ ] [`Vehicle:IsValidVehicle`](https://gmodwiki.com/Vehicle:IsValidVehicle)
- [ ] [`Vehicle:IsVehicleBodyInWater`](https://gmodwiki.com/Vehicle:IsVehicleBodyInWater)
- [ ] [`Vehicle:ReleaseHandbrake`](https://gmodwiki.com/Vehicle:ReleaseHandbrake)
- [ ] [`Vehicle:SetBoost`](https://gmodwiki.com/Vehicle:SetBoost)
- [ ] [`Vehicle:SetCameraDistance`](https://gmodwiki.com/Vehicle:SetCameraDistance)
- [ ] [`Vehicle:SetHandbrake`](https://gmodwiki.com/Vehicle:SetHandbrake)
- [ ] [`Vehicle:SetHasBrakePedal`](https://gmodwiki.com/Vehicle:SetHasBrakePedal)
- [ ] [`Vehicle:SetMaxReverseThrottle`](https://gmodwiki.com/Vehicle:SetMaxReverseThrottle)
- [ ] [`Vehicle:SetMaxThrottle`](https://gmodwiki.com/Vehicle:SetMaxThrottle)
- [ ] [`Vehicle:SetSpringLength`](https://gmodwiki.com/Vehicle:SetSpringLength)
- [ ] [`Vehicle:SetSteering`](https://gmodwiki.com/Vehicle:SetSteering)
- [ ] [`Vehicle:SetSteeringDegrees`](https://gmodwiki.com/Vehicle:SetSteeringDegrees)
- [ ] [`Vehicle:SetThirdPersonMode`](https://gmodwiki.com/Vehicle:SetThirdPersonMode)
- [ ] [`Vehicle:SetThrottle`](https://gmodwiki.com/Vehicle:SetThrottle)
- [ ] [`Vehicle:SetVehicleClass`](https://gmodwiki.com/Vehicle:SetVehicleClass) · 🔒 internal
- [ ] [`Vehicle:SetVehicleEntryAnim`](https://gmodwiki.com/Vehicle:SetVehicleEntryAnim)
- [ ] [`Vehicle:SetVehicleParams`](https://gmodwiki.com/Vehicle:SetVehicleParams)
- [ ] [`Vehicle:SetWheelFriction`](https://gmodwiki.com/Vehicle:SetWheelFriction)
- [ ] [`Vehicle:StartEngine`](https://gmodwiki.com/Vehicle:StartEngine)

</details>

<details id="classes-clualocomotion">
<summary><b>CLuaLocomotion</b> · 0/40 · 0% · 🟡 Medium</summary>

- [ ] [`CLuaLocomotion:Approach`](https://gmodwiki.com/CLuaLocomotion:Approach)
- [ ] [`CLuaLocomotion:ClearStuck`](https://gmodwiki.com/CLuaLocomotion:ClearStuck)
- [ ] [`CLuaLocomotion:FaceTowards`](https://gmodwiki.com/CLuaLocomotion:FaceTowards)
- [ ] [`CLuaLocomotion:GetAcceleration`](https://gmodwiki.com/CLuaLocomotion:GetAcceleration)
- [ ] [`CLuaLocomotion:GetAvoidAllowed`](https://gmodwiki.com/CLuaLocomotion:GetAvoidAllowed)
- [ ] [`CLuaLocomotion:GetClimbAllowed`](https://gmodwiki.com/CLuaLocomotion:GetClimbAllowed)
- [ ] [`CLuaLocomotion:GetCurrentAcceleration`](https://gmodwiki.com/CLuaLocomotion:GetCurrentAcceleration)
- [ ] [`CLuaLocomotion:GetDeathDropHeight`](https://gmodwiki.com/CLuaLocomotion:GetDeathDropHeight)
- [ ] [`CLuaLocomotion:GetDeceleration`](https://gmodwiki.com/CLuaLocomotion:GetDeceleration)
- [ ] [`CLuaLocomotion:GetDesiredSpeed`](https://gmodwiki.com/CLuaLocomotion:GetDesiredSpeed)
- [ ] [`CLuaLocomotion:GetGravity`](https://gmodwiki.com/CLuaLocomotion:GetGravity)
- [ ] [`CLuaLocomotion:GetGroundMotionVector`](https://gmodwiki.com/CLuaLocomotion:GetGroundMotionVector)
- [ ] [`CLuaLocomotion:GetGroundNormal`](https://gmodwiki.com/CLuaLocomotion:GetGroundNormal)
- [ ] [`CLuaLocomotion:GetJumpGapsAllowed`](https://gmodwiki.com/CLuaLocomotion:GetJumpGapsAllowed)
- [ ] [`CLuaLocomotion:GetJumpHeight`](https://gmodwiki.com/CLuaLocomotion:GetJumpHeight)
- [ ] [`CLuaLocomotion:GetMaxJumpHeight`](https://gmodwiki.com/CLuaLocomotion:GetMaxJumpHeight)
- [ ] [`CLuaLocomotion:GetMaxYawRate`](https://gmodwiki.com/CLuaLocomotion:GetMaxYawRate)
- [ ] [`CLuaLocomotion:GetNextBot`](https://gmodwiki.com/CLuaLocomotion:GetNextBot)
- [ ] [`CLuaLocomotion:GetStepHeight`](https://gmodwiki.com/CLuaLocomotion:GetStepHeight)
- [ ] [`CLuaLocomotion:GetVelocity`](https://gmodwiki.com/CLuaLocomotion:GetVelocity)
- [ ] [`CLuaLocomotion:IsAreaTraversable`](https://gmodwiki.com/CLuaLocomotion:IsAreaTraversable)
- [ ] [`CLuaLocomotion:IsAttemptingToMove`](https://gmodwiki.com/CLuaLocomotion:IsAttemptingToMove)
- [ ] [`CLuaLocomotion:IsClimbingOrJumping`](https://gmodwiki.com/CLuaLocomotion:IsClimbingOrJumping)
- [ ] [`CLuaLocomotion:IsOnGround`](https://gmodwiki.com/CLuaLocomotion:IsOnGround)
- [ ] [`CLuaLocomotion:IsStuck`](https://gmodwiki.com/CLuaLocomotion:IsStuck)
- [ ] [`CLuaLocomotion:IsUsingLadder`](https://gmodwiki.com/CLuaLocomotion:IsUsingLadder)
- [ ] [`CLuaLocomotion:Jump`](https://gmodwiki.com/CLuaLocomotion:Jump)
- [ ] [`CLuaLocomotion:JumpAcrossGap`](https://gmodwiki.com/CLuaLocomotion:JumpAcrossGap)
- [ ] [`CLuaLocomotion:SetAcceleration`](https://gmodwiki.com/CLuaLocomotion:SetAcceleration)
- [ ] [`CLuaLocomotion:SetAvoidAllowed`](https://gmodwiki.com/CLuaLocomotion:SetAvoidAllowed)
- [ ] [`CLuaLocomotion:SetClimbAllowed`](https://gmodwiki.com/CLuaLocomotion:SetClimbAllowed)
- [ ] [`CLuaLocomotion:SetDeathDropHeight`](https://gmodwiki.com/CLuaLocomotion:SetDeathDropHeight)
- [ ] [`CLuaLocomotion:SetDeceleration`](https://gmodwiki.com/CLuaLocomotion:SetDeceleration)
- [ ] [`CLuaLocomotion:SetDesiredSpeed`](https://gmodwiki.com/CLuaLocomotion:SetDesiredSpeed)
- [ ] [`CLuaLocomotion:SetGravity`](https://gmodwiki.com/CLuaLocomotion:SetGravity)
- [ ] [`CLuaLocomotion:SetJumpGapsAllowed`](https://gmodwiki.com/CLuaLocomotion:SetJumpGapsAllowed)
- [ ] [`CLuaLocomotion:SetJumpHeight`](https://gmodwiki.com/CLuaLocomotion:SetJumpHeight)
- [ ] [`CLuaLocomotion:SetMaxYawRate`](https://gmodwiki.com/CLuaLocomotion:SetMaxYawRate)
- [ ] [`CLuaLocomotion:SetStepHeight`](https://gmodwiki.com/CLuaLocomotion:SetStepHeight)
- [ ] [`CLuaLocomotion:SetVelocity`](https://gmodwiki.com/CLuaLocomotion:SetVelocity)

</details>

<details id="classes-vmatrix">
<summary><b>VMatrix</b> · 0/35 · 0% · 🟢 Easy</summary>

- [ ] [`VMatrix:Add`](https://gmodwiki.com/VMatrix:Add)
- [ ] [`VMatrix:GetAngles`](https://gmodwiki.com/VMatrix:GetAngles)
- [ ] [`VMatrix:GetField`](https://gmodwiki.com/VMatrix:GetField)
- [ ] [`VMatrix:GetForward`](https://gmodwiki.com/VMatrix:GetForward)
- [ ] [`VMatrix:GetInverse`](https://gmodwiki.com/VMatrix:GetInverse)
- [ ] [`VMatrix:GetInverseTR`](https://gmodwiki.com/VMatrix:GetInverseTR)
- [ ] [`VMatrix:GetRight`](https://gmodwiki.com/VMatrix:GetRight)
- [ ] [`VMatrix:GetScale`](https://gmodwiki.com/VMatrix:GetScale)
- [ ] [`VMatrix:GetTranslation`](https://gmodwiki.com/VMatrix:GetTranslation)
- [ ] [`VMatrix:GetTransposed`](https://gmodwiki.com/VMatrix:GetTransposed)
- [ ] [`VMatrix:GetUp`](https://gmodwiki.com/VMatrix:GetUp)
- [ ] [`VMatrix:Identity`](https://gmodwiki.com/VMatrix:Identity)
- [ ] [`VMatrix:Invert`](https://gmodwiki.com/VMatrix:Invert)
- [ ] [`VMatrix:InvertTR`](https://gmodwiki.com/VMatrix:InvertTR)
- [ ] [`VMatrix:IsIdentity`](https://gmodwiki.com/VMatrix:IsIdentity)
- [ ] [`VMatrix:IsRotationMatrix`](https://gmodwiki.com/VMatrix:IsRotationMatrix)
- [ ] [`VMatrix:IsZero`](https://gmodwiki.com/VMatrix:IsZero)
- [ ] [`VMatrix:Mul`](https://gmodwiki.com/VMatrix:Mul)
- [ ] [`VMatrix:Rotate`](https://gmodwiki.com/VMatrix:Rotate)
- [ ] [`VMatrix:Scale`](https://gmodwiki.com/VMatrix:Scale)
- [ ] [`VMatrix:ScaleTranslation`](https://gmodwiki.com/VMatrix:ScaleTranslation)
- [ ] [`VMatrix:Set`](https://gmodwiki.com/VMatrix:Set)
- [ ] [`VMatrix:SetAngles`](https://gmodwiki.com/VMatrix:SetAngles)
- [ ] [`VMatrix:SetField`](https://gmodwiki.com/VMatrix:SetField)
- [ ] [`VMatrix:SetForward`](https://gmodwiki.com/VMatrix:SetForward)
- [ ] [`VMatrix:SetRight`](https://gmodwiki.com/VMatrix:SetRight)
- [ ] [`VMatrix:SetScale`](https://gmodwiki.com/VMatrix:SetScale)
- [ ] [`VMatrix:SetTranslation`](https://gmodwiki.com/VMatrix:SetTranslation)
- [ ] [`VMatrix:SetUnpacked`](https://gmodwiki.com/VMatrix:SetUnpacked)
- [ ] [`VMatrix:SetUp`](https://gmodwiki.com/VMatrix:SetUp)
- [ ] [`VMatrix:Sub`](https://gmodwiki.com/VMatrix:Sub)
- [ ] [`VMatrix:ToTable`](https://gmodwiki.com/VMatrix:ToTable)
- [ ] [`VMatrix:Translate`](https://gmodwiki.com/VMatrix:Translate)
- [ ] [`VMatrix:Unpack`](https://gmodwiki.com/VMatrix:Unpack)
- [ ] [`VMatrix:Zero`](https://gmodwiki.com/VMatrix:Zero)

</details>

<details id="classes-weapon">
<summary><b>Weapon</b> · 0/34 · 0% · 🟡 Medium</summary>

- [ ] [`Weapon:AllowsAutoSwitchFrom`](https://gmodwiki.com/Weapon:AllowsAutoSwitchFrom)
- [ ] [`Weapon:AllowsAutoSwitchTo`](https://gmodwiki.com/Weapon:AllowsAutoSwitchTo)
- [ ] [`Weapon:CallOnClient`](https://gmodwiki.com/Weapon:CallOnClient)
- [ ] [`Weapon:Clip1`](https://gmodwiki.com/Weapon:Clip1)
- [ ] [`Weapon:Clip2`](https://gmodwiki.com/Weapon:Clip2)
- [ ] [`Weapon:DefaultReload`](https://gmodwiki.com/Weapon:DefaultReload)
- [ ] [`Weapon:GetActivity`](https://gmodwiki.com/Weapon:GetActivity) · 🐛 known bug
- [ ] [`Weapon:GetDeploySpeed`](https://gmodwiki.com/Weapon:GetDeploySpeed)
- [ ] [`Weapon:GetHoldType`](https://gmodwiki.com/Weapon:GetHoldType)
- [ ] [`Weapon:GetMaxClip1`](https://gmodwiki.com/Weapon:GetMaxClip1)
- [ ] [`Weapon:GetMaxClip2`](https://gmodwiki.com/Weapon:GetMaxClip2)
- [ ] [`Weapon:GetNextPrimaryFire`](https://gmodwiki.com/Weapon:GetNextPrimaryFire)
- [ ] [`Weapon:GetNextSecondaryFire`](https://gmodwiki.com/Weapon:GetNextSecondaryFire)
- [ ] [`Weapon:GetPrimaryAmmoType`](https://gmodwiki.com/Weapon:GetPrimaryAmmoType)
- [ ] [`Weapon:GetPrintName`](https://gmodwiki.com/Weapon:GetPrintName)
- [ ] [`Weapon:GetSecondaryAmmoType`](https://gmodwiki.com/Weapon:GetSecondaryAmmoType)
- [ ] [`Weapon:GetSlot`](https://gmodwiki.com/Weapon:GetSlot)
- [ ] [`Weapon:GetSlotPos`](https://gmodwiki.com/Weapon:GetSlotPos)
- [ ] [`Weapon:GetWeaponViewModel`](https://gmodwiki.com/Weapon:GetWeaponViewModel)
- [ ] [`Weapon:GetWeaponWorldModel`](https://gmodwiki.com/Weapon:GetWeaponWorldModel)
- [ ] [`Weapon:GetWeight`](https://gmodwiki.com/Weapon:GetWeight)
- [ ] [`Weapon:HasAmmo`](https://gmodwiki.com/Weapon:HasAmmo)
- [ ] [`Weapon:IsScripted`](https://gmodwiki.com/Weapon:IsScripted)
- [ ] [`Weapon:IsWeaponVisible`](https://gmodwiki.com/Weapon:IsWeaponVisible)
- [ ] [`Weapon:LastShootTime`](https://gmodwiki.com/Weapon:LastShootTime)
- [ ] [`Weapon:SendWeaponAnim`](https://gmodwiki.com/Weapon:SendWeaponAnim)
- [ ] [`Weapon:SetActivity`](https://gmodwiki.com/Weapon:SetActivity)
- [ ] [`Weapon:SetClip1`](https://gmodwiki.com/Weapon:SetClip1)
- [ ] [`Weapon:SetClip2`](https://gmodwiki.com/Weapon:SetClip2)
- [ ] [`WEAPON:SetDeploySpeed`](https://gmodwiki.com/WEAPON:SetDeploySpeed)
- [ ] [`Weapon:SetHoldType`](https://gmodwiki.com/Weapon:SetHoldType) · 🐛 known bug
- [ ] [`Weapon:SetLastShootTime`](https://gmodwiki.com/Weapon:SetLastShootTime)
- [ ] [`Weapon:SetNextPrimaryFire`](https://gmodwiki.com/Weapon:SetNextPrimaryFire) · 🐛 known bug
- [ ] [`Weapon:SetNextSecondaryFire`](https://gmodwiki.com/Weapon:SetNextSecondaryFire)

</details>

<details id="classes-ceffectdata">
<summary><b>CEffectData</b> · 0/32 · 0% · 🟢 Easy</summary>

- [ ] [`CEffectData:GetAngles`](https://gmodwiki.com/CEffectData:GetAngles)
- [ ] [`CEffectData:GetAttachment`](https://gmodwiki.com/CEffectData:GetAttachment)
- [ ] [`CEffectData:GetColor`](https://gmodwiki.com/CEffectData:GetColor)
- [ ] [`CEffectData:GetDamageType`](https://gmodwiki.com/CEffectData:GetDamageType)
- [ ] [`CEffectData:GetEntIndex`](https://gmodwiki.com/CEffectData:GetEntIndex)
- [ ] [`CEffectData:GetEntity`](https://gmodwiki.com/CEffectData:GetEntity)
- [ ] [`CEffectData:GetFlags`](https://gmodwiki.com/CEffectData:GetFlags)
- [ ] [`CEffectData:GetHitBox`](https://gmodwiki.com/CEffectData:GetHitBox)
- [ ] [`CEffectData:GetMagnitude`](https://gmodwiki.com/CEffectData:GetMagnitude)
- [ ] [`CEffectData:GetMaterialIndex`](https://gmodwiki.com/CEffectData:GetMaterialIndex)
- [ ] [`CEffectData:GetNormal`](https://gmodwiki.com/CEffectData:GetNormal)
- [ ] [`CEffectData:GetOrigin`](https://gmodwiki.com/CEffectData:GetOrigin)
- [ ] [`CEffectData:GetRadius`](https://gmodwiki.com/CEffectData:GetRadius)
- [ ] [`CEffectData:GetScale`](https://gmodwiki.com/CEffectData:GetScale)
- [ ] [`CEffectData:GetStart`](https://gmodwiki.com/CEffectData:GetStart)
- [ ] [`CEffectData:GetSurfaceProp`](https://gmodwiki.com/CEffectData:GetSurfaceProp)
- [ ] [`CEffectData:SetAngles`](https://gmodwiki.com/CEffectData:SetAngles)
- [ ] [`CEffectData:SetAttachment`](https://gmodwiki.com/CEffectData:SetAttachment)
- [ ] [`CEffectData:SetColor`](https://gmodwiki.com/CEffectData:SetColor)
- [ ] [`CEffectData:SetDamageType`](https://gmodwiki.com/CEffectData:SetDamageType)
- [ ] [`CEffectData:SetEntIndex`](https://gmodwiki.com/CEffectData:SetEntIndex)
- [ ] [`CEffectData:SetEntity`](https://gmodwiki.com/CEffectData:SetEntity)
- [ ] [`CEffectData:SetFlags`](https://gmodwiki.com/CEffectData:SetFlags)
- [ ] [`CEffectData:SetHitBox`](https://gmodwiki.com/CEffectData:SetHitBox)
- [ ] [`CEffectData:SetMagnitude`](https://gmodwiki.com/CEffectData:SetMagnitude)
- [ ] [`CEffectData:SetMaterialIndex`](https://gmodwiki.com/CEffectData:SetMaterialIndex)
- [ ] [`CEffectData:SetNormal`](https://gmodwiki.com/CEffectData:SetNormal)
- [ ] [`CEffectData:SetOrigin`](https://gmodwiki.com/CEffectData:SetOrigin)
- [ ] [`CEffectData:SetRadius`](https://gmodwiki.com/CEffectData:SetRadius)
- [ ] [`CEffectData:SetScale`](https://gmodwiki.com/CEffectData:SetScale)
- [ ] [`CEffectData:SetStart`](https://gmodwiki.com/CEffectData:SetStart)
- [ ] [`CEffectData:SetSurfaceProp`](https://gmodwiki.com/CEffectData:SetSurfaceProp)

</details>

<details id="classes-tool">
<summary><b>Tool</b> · 0/32 · 0% · 🟡 Medium</summary>

- [ ] [`Tool:Allowed`](https://gmodwiki.com/Tool:Allowed)
- [ ] [`Tool:BuildConVarList`](https://gmodwiki.com/Tool:BuildConVarList)
- [ ] [`Tool:CheckObjects`](https://gmodwiki.com/Tool:CheckObjects) · 🔒 internal
- [ ] [`Tool:ClearObjects`](https://gmodwiki.com/Tool:ClearObjects)
- [ ] [`Tool:Create`](https://gmodwiki.com/Tool:Create) · 🔒 internal
- [ ] [`Tool:CreateConVars`](https://gmodwiki.com/Tool:CreateConVars) · 🔒 internal
- [ ] [`Tool:GetBone`](https://gmodwiki.com/Tool:GetBone)
- [ ] [`Tool:GetClientBool`](https://gmodwiki.com/Tool:GetClientBool)
- [ ] [`Tool:GetClientInfo`](https://gmodwiki.com/Tool:GetClientInfo)
- [ ] [`Tool:GetClientNumber`](https://gmodwiki.com/Tool:GetClientNumber)
- [ ] [`Tool:GetEnt`](https://gmodwiki.com/Tool:GetEnt)
- [ ] [`Tool:GetHelpText`](https://gmodwiki.com/Tool:GetHelpText)
- [ ] [`Tool:GetLocalPos`](https://gmodwiki.com/Tool:GetLocalPos)
- [ ] [`Tool:GetMode`](https://gmodwiki.com/Tool:GetMode)
- [ ] [`Tool:GetNormal`](https://gmodwiki.com/Tool:GetNormal)
- [ ] [`Tool:GetOperation`](https://gmodwiki.com/Tool:GetOperation)
- [ ] [`Tool:GetOwner`](https://gmodwiki.com/Tool:GetOwner)
- [ ] [`Tool:GetPhys`](https://gmodwiki.com/Tool:GetPhys)
- [ ] [`Tool:GetPos`](https://gmodwiki.com/Tool:GetPos)
- [ ] [`Tool:GetServerInfo`](https://gmodwiki.com/Tool:GetServerInfo)
- [ ] [`Tool:GetStage`](https://gmodwiki.com/Tool:GetStage)
- [ ] [`Tool:GetSWEP`](https://gmodwiki.com/Tool:GetSWEP) · ⚠️ deprecated
- [ ] [`Tool:GetWeapon`](https://gmodwiki.com/Tool:GetWeapon)
- [ ] [`Tool:MakeGhostEntity`](https://gmodwiki.com/Tool:MakeGhostEntity)
- [ ] [`Tool:NumObjects`](https://gmodwiki.com/Tool:NumObjects)
- [ ] [`Tool:ReleaseGhostEntity`](https://gmodwiki.com/Tool:ReleaseGhostEntity)
- [ ] [`Tool:SetObject`](https://gmodwiki.com/Tool:SetObject)
- [ ] [`Tool:SetOperation`](https://gmodwiki.com/Tool:SetOperation)
- [ ] [`Tool:SetStage`](https://gmodwiki.com/Tool:SetStage)
- [ ] [`Tool:StartGhostEntity`](https://gmodwiki.com/Tool:StartGhostEntity)
- [ ] [`Tool:UpdateData`](https://gmodwiki.com/Tool:UpdateData) · 🔒 internal
- [ ] [`Tool:UpdateGhostEntity`](https://gmodwiki.com/Tool:UpdateGhostEntity)

</details>

<details id="classes-pathfollower">
<summary><b>PathFollower</b> · 0/31 · 0% · 🔴 Hard</summary>

- [ ] [`PathFollower:Chase`](https://gmodwiki.com/PathFollower:Chase)
- [ ] [`PathFollower:Compute`](https://gmodwiki.com/PathFollower:Compute)
- [ ] [`PathFollower:Draw`](https://gmodwiki.com/PathFollower:Draw)
- [ ] [`PathFollower:FirstSegment`](https://gmodwiki.com/PathFollower:FirstSegment)
- [ ] [`PathFollower:GetAge`](https://gmodwiki.com/PathFollower:GetAge)
- [ ] [`PathFollower:GetAllSegments`](https://gmodwiki.com/PathFollower:GetAllSegments)
- [ ] [`PathFollower:GetClosestPosition`](https://gmodwiki.com/PathFollower:GetClosestPosition)
- [ ] [`PathFollower:GetCurrentGoal`](https://gmodwiki.com/PathFollower:GetCurrentGoal)
- [ ] [`PathFollower:GetCursorData`](https://gmodwiki.com/PathFollower:GetCursorData)
- [ ] [`PathFollower:GetCursorPosition`](https://gmodwiki.com/PathFollower:GetCursorPosition)
- [ ] [`PathFollower:GetEnd`](https://gmodwiki.com/PathFollower:GetEnd)
- [ ] [`PathFollower:GetGoalTolerance`](https://gmodwiki.com/PathFollower:GetGoalTolerance)
- [ ] [`PathFollower:GetHindrance`](https://gmodwiki.com/PathFollower:GetHindrance) · ⚠️ deprecated
- [ ] [`PathFollower:GetLength`](https://gmodwiki.com/PathFollower:GetLength)
- [ ] [`PathFollower:GetMinLookAheadDistance`](https://gmodwiki.com/PathFollower:GetMinLookAheadDistance)
- [ ] [`PathFollower:GetPositionOnPath`](https://gmodwiki.com/PathFollower:GetPositionOnPath)
- [ ] [`PathFollower:GetStart`](https://gmodwiki.com/PathFollower:GetStart)
- [ ] [`PathFollower:Invalidate`](https://gmodwiki.com/PathFollower:Invalidate)
- [ ] [`PathFollower:IsValid`](https://gmodwiki.com/PathFollower:IsValid)
- [ ] [`PathFollower:LastSegment`](https://gmodwiki.com/PathFollower:LastSegment)
- [ ] [`PathFollower:MoveCursor`](https://gmodwiki.com/PathFollower:MoveCursor)
- [ ] [`PathFollower:MoveCursorTo`](https://gmodwiki.com/PathFollower:MoveCursorTo)
- [ ] [`PathFollower:MoveCursorToClosestPosition`](https://gmodwiki.com/PathFollower:MoveCursorToClosestPosition)
- [ ] [`PathFollower:MoveCursorToEnd`](https://gmodwiki.com/PathFollower:MoveCursorToEnd)
- [ ] [`PathFollower:MoveCursorToStart`](https://gmodwiki.com/PathFollower:MoveCursorToStart)
- [ ] [`PathFollower:NextSegment`](https://gmodwiki.com/PathFollower:NextSegment)
- [ ] [`PathFollower:PriorSegment`](https://gmodwiki.com/PathFollower:PriorSegment)
- [ ] [`PathFollower:ResetAge`](https://gmodwiki.com/PathFollower:ResetAge)
- [ ] [`PathFollower:SetGoalTolerance`](https://gmodwiki.com/PathFollower:SetGoalTolerance)
- [ ] [`PathFollower:SetMinLookAheadDistance`](https://gmodwiki.com/PathFollower:SetMinLookAheadDistance)
- [ ] [`PathFollower:Update`](https://gmodwiki.com/PathFollower:Update)

</details>

<details id="classes-imaterial">
<summary><b>IMaterial</b> · 0/25 · 0% · 🔵 Very Easy</summary>

- [ ] [`IMaterial:GetColor`](https://gmodwiki.com/IMaterial:GetColor)
- [ ] [`IMaterial:GetFloat`](https://gmodwiki.com/IMaterial:GetFloat)
- [ ] [`IMaterial:GetInt`](https://gmodwiki.com/IMaterial:GetInt)
- [ ] [`IMaterial:GetKeyValues`](https://gmodwiki.com/IMaterial:GetKeyValues)
- [ ] [`IMaterial:GetMatrix`](https://gmodwiki.com/IMaterial:GetMatrix)
- [ ] [`IMaterial:GetName`](https://gmodwiki.com/IMaterial:GetName)
- [ ] [`IMaterial:GetShader`](https://gmodwiki.com/IMaterial:GetShader) · 🐛 known bug
- [ ] [`IMaterial:GetString`](https://gmodwiki.com/IMaterial:GetString)
- [ ] [`IMaterial:GetTexture`](https://gmodwiki.com/IMaterial:GetTexture)
- [ ] [`IMaterial:GetVector`](https://gmodwiki.com/IMaterial:GetVector)
- [ ] [`IMaterial:GetVector4D`](https://gmodwiki.com/IMaterial:GetVector4D)
- [ ] [`IMaterial:GetVectorLinear`](https://gmodwiki.com/IMaterial:GetVectorLinear)
- [ ] [`IMaterial:Height`](https://gmodwiki.com/IMaterial:Height)
- [ ] [`IMaterial:IsError`](https://gmodwiki.com/IMaterial:IsError)
- [ ] [`IMaterial:Recompute`](https://gmodwiki.com/IMaterial:Recompute)
- [ ] [`IMaterial:SetFloat`](https://gmodwiki.com/IMaterial:SetFloat)
- [ ] [`IMaterial:SetInt`](https://gmodwiki.com/IMaterial:SetInt)
- [ ] [`IMaterial:SetMatrix`](https://gmodwiki.com/IMaterial:SetMatrix)
- [ ] [`IMaterial:SetShader`](https://gmodwiki.com/IMaterial:SetShader) · ⚠️ deprecated
- [ ] [`IMaterial:SetString`](https://gmodwiki.com/IMaterial:SetString)
- [ ] [`IMaterial:SetTexture`](https://gmodwiki.com/IMaterial:SetTexture)
- [ ] [`IMaterial:SetUndefined`](https://gmodwiki.com/IMaterial:SetUndefined)
- [ ] [`IMaterial:SetVector`](https://gmodwiki.com/IMaterial:SetVector)
- [ ] [`IMaterial:SetVector4D`](https://gmodwiki.com/IMaterial:SetVector4D)
- [ ] [`IMaterial:Width`](https://gmodwiki.com/IMaterial:Width)

</details>

<details id="classes-cnavladder">
<summary><b>CNavLadder</b> · 0/22 · 0% · 🔴 Hard</summary>

- [ ] [`CNavLadder:ConnectTo`](https://gmodwiki.com/CNavLadder:ConnectTo)
- [ ] [`CNavLadder:Disconnect`](https://gmodwiki.com/CNavLadder:Disconnect)
- [ ] [`CNavLadder:GetBottom`](https://gmodwiki.com/CNavLadder:GetBottom)
- [ ] [`CNavLadder:GetBottomArea`](https://gmodwiki.com/CNavLadder:GetBottomArea)
- [ ] [`CNavLadder:GetID`](https://gmodwiki.com/CNavLadder:GetID)
- [ ] [`CNavLadder:GetLength`](https://gmodwiki.com/CNavLadder:GetLength)
- [ ] [`CNavLadder:GetNormal`](https://gmodwiki.com/CNavLadder:GetNormal)
- [ ] [`CNavLadder:GetPosAtHeight`](https://gmodwiki.com/CNavLadder:GetPosAtHeight)
- [ ] [`CNavLadder:GetTop`](https://gmodwiki.com/CNavLadder:GetTop)
- [ ] [`CNavLadder:GetTopBehindArea`](https://gmodwiki.com/CNavLadder:GetTopBehindArea)
- [ ] [`CNavLadder:GetTopForwardArea`](https://gmodwiki.com/CNavLadder:GetTopForwardArea)
- [ ] [`CNavLadder:GetTopLeftArea`](https://gmodwiki.com/CNavLadder:GetTopLeftArea)
- [ ] [`CNavLadder:GetTopRightArea`](https://gmodwiki.com/CNavLadder:GetTopRightArea)
- [ ] [`CNavLadder:GetWidth`](https://gmodwiki.com/CNavLadder:GetWidth)
- [ ] [`CNavLadder:IsConnectedAtSide`](https://gmodwiki.com/CNavLadder:IsConnectedAtSide)
- [ ] [`CNavLadder:IsValid`](https://gmodwiki.com/CNavLadder:IsValid)
- [ ] [`CNavLadder:Remove`](https://gmodwiki.com/CNavLadder:Remove)
- [ ] [`CNavLadder:SetBottomArea`](https://gmodwiki.com/CNavLadder:SetBottomArea)
- [ ] [`CNavLadder:SetTopBehindArea`](https://gmodwiki.com/CNavLadder:SetTopBehindArea)
- [ ] [`CNavLadder:SetTopForwardArea`](https://gmodwiki.com/CNavLadder:SetTopForwardArea)
- [ ] [`CNavLadder:SetTopLeftArea`](https://gmodwiki.com/CNavLadder:SetTopLeftArea)
- [ ] [`CNavLadder:SetTopRightArea`](https://gmodwiki.com/CNavLadder:SetTopRightArea)

</details>

<details id="classes-nextbot">
<summary><b>NextBot</b> · 0/20 · 0% · 🔴 Hard</summary>

- [ ] [`NextBot:BecomeRagdoll`](https://gmodwiki.com/NextBot:BecomeRagdoll)
- [ ] [`NextBot:BodyMoveXY`](https://gmodwiki.com/NextBot:BodyMoveXY) · 🐛 known bug
- [ ] [`NextBot:ClearLastKnownArea`](https://gmodwiki.com/NextBot:ClearLastKnownArea)
- [ ] [`NextBot:FindSpot`](https://gmodwiki.com/NextBot:FindSpot)
- [ ] [`NextBot:FindSpots`](https://gmodwiki.com/NextBot:FindSpots)
- [ ] [`NextBot:GetActivity`](https://gmodwiki.com/NextBot:GetActivity)
- [ ] [`NextBot:GetFOV`](https://gmodwiki.com/NextBot:GetFOV)
- [ ] [`NextBot:GetLastKnownArea`](https://gmodwiki.com/NextBot:GetLastKnownArea)
- [ ] [`NextBot:GetMaxVisionRange`](https://gmodwiki.com/NextBot:GetMaxVisionRange)
- [ ] [`NextBot:GetRangeSquaredTo`](https://gmodwiki.com/NextBot:GetRangeSquaredTo)
- [ ] [`NextBot:GetRangeTo`](https://gmodwiki.com/NextBot:GetRangeTo)
- [ ] [`NextBot:GetSolidMask`](https://gmodwiki.com/NextBot:GetSolidMask)
- [ ] [`NextBot:HandleStuck`](https://gmodwiki.com/NextBot:HandleStuck)
- [ ] [`NextBot:IsAbleToSee`](https://gmodwiki.com/NextBot:IsAbleToSee)
- [ ] [`NextBot:MoveToPos`](https://gmodwiki.com/NextBot:MoveToPos)
- [ ] [`NextBot:PlaySequenceAndWait`](https://gmodwiki.com/NextBot:PlaySequenceAndWait)
- [ ] [`NextBot:SetFOV`](https://gmodwiki.com/NextBot:SetFOV)
- [ ] [`NextBot:SetMaxVisionRange`](https://gmodwiki.com/NextBot:SetMaxVisionRange)
- [ ] [`NextBot:SetSolidMask`](https://gmodwiki.com/NextBot:SetSolidMask)
- [ ] [`NextBot:StartActivity`](https://gmodwiki.com/NextBot:StartActivity)

</details>

<details id="classes-csoundpatch">
<summary><b>CSoundPatch</b> · 0/14 · 0% · 🟢 Easy</summary>

- [ ] [`CSoundPatch:ChangePitch`](https://gmodwiki.com/CSoundPatch:ChangePitch)
- [ ] [`CSoundPatch:ChangeVolume`](https://gmodwiki.com/CSoundPatch:ChangeVolume)
- [ ] [`CSoundPatch:FadeOut`](https://gmodwiki.com/CSoundPatch:FadeOut)
- [ ] [`CSoundPatch:GetDSP`](https://gmodwiki.com/CSoundPatch:GetDSP)
- [ ] [`CSoundPatch:GetPitch`](https://gmodwiki.com/CSoundPatch:GetPitch)
- [ ] [`CSoundPatch:GetSoundLevel`](https://gmodwiki.com/CSoundPatch:GetSoundLevel)
- [ ] [`CSoundPatch:GetSoundName`](https://gmodwiki.com/CSoundPatch:GetSoundName)
- [ ] [`CSoundPatch:GetVolume`](https://gmodwiki.com/CSoundPatch:GetVolume)
- [ ] [`CSoundPatch:IsPlaying`](https://gmodwiki.com/CSoundPatch:IsPlaying)
- [ ] [`CSoundPatch:Play`](https://gmodwiki.com/CSoundPatch:Play)
- [ ] [`CSoundPatch:PlayEx`](https://gmodwiki.com/CSoundPatch:PlayEx)
- [ ] [`CSoundPatch:SetDSP`](https://gmodwiki.com/CSoundPatch:SetDSP)
- [ ] [`CSoundPatch:SetSoundLevel`](https://gmodwiki.com/CSoundPatch:SetSoundLevel)
- [ ] [`CSoundPatch:Stop`](https://gmodwiki.com/CSoundPatch:Stop)

</details>

<details id="classes-itexture">
<summary><b>ITexture</b> · 0/10 · 0% · 🟢 Easy</summary>

- [ ] [`ITexture:Download`](https://gmodwiki.com/ITexture:Download)
- [ ] [`ITexture:GetColor`](https://gmodwiki.com/ITexture:GetColor)
- [ ] [`ITexture:GetMappingHeight`](https://gmodwiki.com/ITexture:GetMappingHeight)
- [ ] [`ITexture:GetMappingWidth`](https://gmodwiki.com/ITexture:GetMappingWidth)
- [ ] [`ITexture:GetName`](https://gmodwiki.com/ITexture:GetName)
- [ ] [`ITexture:GetNumAnimationFrames`](https://gmodwiki.com/ITexture:GetNumAnimationFrames)
- [ ] [`ITexture:Height`](https://gmodwiki.com/ITexture:Height)
- [ ] [`ITexture:IsError`](https://gmodwiki.com/ITexture:IsError)
- [ ] [`ITexture:IsErrorTexture`](https://gmodwiki.com/ITexture:IsErrorTexture)
- [ ] [`ITexture:Width`](https://gmodwiki.com/ITexture:Width)

</details>

<details id="classes-irestore">
<summary><b>IRestore</b> · 0/9 · 0% · ⛔ Impossible</summary>

- [ ] [`IRestore:EndBlock`](https://gmodwiki.com/IRestore:EndBlock)
- [ ] [`IRestore:ReadAngle`](https://gmodwiki.com/IRestore:ReadAngle)
- [ ] [`IRestore:ReadBool`](https://gmodwiki.com/IRestore:ReadBool)
- [ ] [`IRestore:ReadEntity`](https://gmodwiki.com/IRestore:ReadEntity)
- [ ] [`IRestore:ReadFloat`](https://gmodwiki.com/IRestore:ReadFloat)
- [ ] [`IRestore:ReadInt`](https://gmodwiki.com/IRestore:ReadInt)
- [ ] [`IRestore:ReadString`](https://gmodwiki.com/IRestore:ReadString)
- [ ] [`IRestore:ReadVector`](https://gmodwiki.com/IRestore:ReadVector)
- [ ] [`IRestore:StartBlock`](https://gmodwiki.com/IRestore:StartBlock)

</details>

<details id="classes-isave">
<summary><b>ISave</b> · 0/9 · 0% · ⛔ Impossible</summary>

- [ ] [`ISave:EndBlock`](https://gmodwiki.com/ISave:EndBlock)
- [ ] [`ISave:StartBlock`](https://gmodwiki.com/ISave:StartBlock)
- [ ] [`ISave:WriteAngle`](https://gmodwiki.com/ISave:WriteAngle)
- [ ] [`ISave:WriteBool`](https://gmodwiki.com/ISave:WriteBool)
- [ ] [`ISave:WriteEntity`](https://gmodwiki.com/ISave:WriteEntity)
- [ ] [`ISave:WriteFloat`](https://gmodwiki.com/ISave:WriteFloat)
- [ ] [`ISave:WriteInt`](https://gmodwiki.com/ISave:WriteInt)
- [ ] [`ISave:WriteString`](https://gmodwiki.com/ISave:WriteString)
- [ ] [`ISave:WriteVector`](https://gmodwiki.com/ISave:WriteVector)

</details>

<details id="classes-task">
<summary><b>Task</b> · 0/9 · 0% · 🔴 Hard</summary>

- [ ] [`Task:Init`](https://gmodwiki.com/Task:Init) · 🔒 internal
- [ ] [`Task:InitEngine`](https://gmodwiki.com/Task:InitEngine)
- [ ] [`Task:InitFunctionName`](https://gmodwiki.com/Task:InitFunctionName)
- [ ] [`Task:IsEngineType`](https://gmodwiki.com/Task:IsEngineType)
- [ ] [`Task:IsFNameType`](https://gmodwiki.com/Task:IsFNameType)
- [ ] [`Task:Run`](https://gmodwiki.com/Task:Run)
- [ ] [`Task:Run_FName`](https://gmodwiki.com/Task:Run_FName) · 🔒 internal
- [ ] [`Task:Start`](https://gmodwiki.com/Task:Start)
- [ ] [`Task:Start_FName`](https://gmodwiki.com/Task:Start_FName) · 🔒 internal

</details>

<details id="classes-schedule">
<summary><b>Schedule</b> · 0/6 · 0% · 🔴 Hard</summary>

- [ ] [`Schedule:AddTask`](https://gmodwiki.com/Schedule:AddTask)
- [ ] [`Schedule:AddTaskEx`](https://gmodwiki.com/Schedule:AddTaskEx)
- [ ] [`Schedule:EngTask`](https://gmodwiki.com/Schedule:EngTask)
- [ ] [`Schedule:GetTask`](https://gmodwiki.com/Schedule:GetTask)
- [ ] [`Schedule:Init`](https://gmodwiki.com/Schedule:Init) · 🔒 internal
- [ ] [`Schedule:NumTasks`](https://gmodwiki.com/Schedule:NumTasks)

</details>

<details id="classes-surfaceinfo">
<summary><b>SurfaceInfo</b> · 0/5 · 0% · 🟢 Easy</summary>

- [ ] [`SurfaceInfo:GetMaterial`](https://gmodwiki.com/SurfaceInfo:GetMaterial)
- [ ] [`SurfaceInfo:GetVertices`](https://gmodwiki.com/SurfaceInfo:GetVertices)
- [ ] [`SurfaceInfo:IsNoDraw`](https://gmodwiki.com/SurfaceInfo:IsNoDraw)
- [ ] [`SurfaceInfo:IsSky`](https://gmodwiki.com/SurfaceInfo:IsSky)
- [ ] [`SurfaceInfo:IsWater`](https://gmodwiki.com/SurfaceInfo:IsWater)

</details>

<details id="classes-workshopfilebase">
<summary><b>WorkshopFileBase</b> · 0/5 · 0% · ⛔ Impossible</summary>

- [ ] [`WorkshopFileBase:Fetch`](https://gmodwiki.com/WorkshopFileBase:Fetch)
- [ ] [`WorkshopFileBase:FetchSubscribed`](https://gmodwiki.com/WorkshopFileBase:FetchSubscribed)
- [ ] [`WorkshopFileBase:FillFileInfo`](https://gmodwiki.com/WorkshopFileBase:FillFileInfo)
- [ ] [`WorkshopFileBase:Publish`](https://gmodwiki.com/WorkshopFileBase:Publish)
- [ ] [`WorkshopFileBase:RetrieveUserName`](https://gmodwiki.com/WorkshopFileBase:RetrieveUserName)

</details>

<details id="classes-entity">
<summary><b>ENTITY</b> · 0/3 · 0% · 🟡 Medium</summary>

- [ ] [`ENTITY:GetNPCClass`](https://gmodwiki.com/ENTITY:GetNPCClass)
- [ ] [`ENTITY:SetMaxYawSpeed`](https://gmodwiki.com/ENTITY:SetMaxYawSpeed)
- [ ] [`ENTITY:SetNPCClass`](https://gmodwiki.com/ENTITY:SetNPCClass)

</details>

<details id="classes-physcollide">
<summary><b>PhysCollide</b> · 0/3 · 0% · 🔴 Hard</summary>

- [ ] [`PhysCollide:Destroy`](https://gmodwiki.com/PhysCollide:Destroy)
- [ ] [`PhysCollide:IsValid`](https://gmodwiki.com/PhysCollide:IsValid)
- [ ] [`PhysCollide:TraceBox`](https://gmodwiki.com/PhysCollide:TraceBox)

</details>

## Hooks

| Group | Progress | Left | Difficulty |
|---|---|--:|---|
| [GM hooks](#hooks-gm-hooks) | `█░░░░░░░░░` 9% | 144 | 🔴 Hard |
| [ENTITY hooks](#hooks-entity-hooks) | `█░░░░░░░░░` 3% | 73 | 🔴 Hard |
| [WEAPON hooks](#hooks-weapon-hooks) | `░░░░░░░░░░` 0% | 39 | 🟡 Medium |
| [SANDBOX hooks](#hooks-sandbox-hooks) | `░░░░░░░░░░` 0% | 22 | 🔴 Hard |
| [NEXTBOT hooks](#hooks-nextbot-hooks) | `░░░░░░░░░░` 0% | 17 | 🔴 Hard |
| [PLAYER hooks](#hooks-player-hooks) | `░░░░░░░░░░` 0% | 11 | 🟡 Medium |
| [TOOL hooks](#hooks-tool-hooks) | `░░░░░░░░░░` 0% | 6 | 🔴 Hard |

<details id="hooks-gm-hooks">
<summary><b>GM hooks</b> · 14/158 · 9% · 🔴 Hard</summary>

- [ ] [`GM:AcceptInput`](https://gmodwiki.com/GM:AcceptInput)
- [ ] [`GM:AllowPlayerPickup`](https://gmodwiki.com/GM:AllowPlayerPickup)
- [ ] [`GM:CalcMainActivity`](https://gmodwiki.com/GM:CalcMainActivity)
- [ ] [`GM:CanCreateUndo`](https://gmodwiki.com/GM:CanCreateUndo)
- [ ] [`GM:CanEditVariable`](https://gmodwiki.com/GM:CanEditVariable)
- [ ] [`GM:CanExitVehicle`](https://gmodwiki.com/GM:CanExitVehicle)
- [ ] [`GM:CanPlayerEnterVehicle`](https://gmodwiki.com/GM:CanPlayerEnterVehicle)
- [ ] [`GM:CanPlayerSuicide`](https://gmodwiki.com/GM:CanPlayerSuicide)
- [ ] [`GM:CanPlayerUnfreeze`](https://gmodwiki.com/GM:CanPlayerUnfreeze)
- [ ] [`GM:CanProperty`](https://gmodwiki.com/GM:CanProperty)
- [ ] [`GM:CanUndo`](https://gmodwiki.com/GM:CanUndo)
- [ ] [`GM:CheckPassword`](https://gmodwiki.com/GM:CheckPassword)
- [ ] [`GM:ClientSignOnStateChanged`](https://gmodwiki.com/GM:ClientSignOnStateChanged) · 🐛 known bug
- [ ] [`GM:CreateEntityRagdoll`](https://gmodwiki.com/GM:CreateEntityRagdoll)
- [ ] [`GM:CreateTeams`](https://gmodwiki.com/GM:CreateTeams)
- [ ] [`GM:DoAnimationEvent`](https://gmodwiki.com/GM:DoAnimationEvent)
- [ ] [`GM:EndEntityDriving`](https://gmodwiki.com/GM:EndEntityDriving)
- [ ] [`GM:EntityEmitSound`](https://gmodwiki.com/GM:EntityEmitSound)
- [ ] [`GM:EntityFireBullets`](https://gmodwiki.com/GM:EntityFireBullets)
- [ ] [`GM:EntityKeyValue`](https://gmodwiki.com/GM:EntityKeyValue)
- [ ] [`GM:EntityNetworkedVarChanged`](https://gmodwiki.com/GM:EntityNetworkedVarChanged) · 🐛 known bug
- [ ] [`GM:EntityRemoved`](https://gmodwiki.com/GM:EntityRemoved)
- [ ] [`GM:FindUseEntity`](https://gmodwiki.com/GM:FindUseEntity)
- [ ] [`GM:FinishMove`](https://gmodwiki.com/GM:FinishMove)
- [ ] [`GM:GameContentChanged`](https://gmodwiki.com/GM:GameContentChanged)
- [ ] [`GM:GetDeathNoticeEntityName`](https://gmodwiki.com/GM:GetDeathNoticeEntityName)
- [ ] [`GM:GetGameDescription`](https://gmodwiki.com/GM:GetGameDescription)
- [ ] [`GM:GetPreferredCarryAngles`](https://gmodwiki.com/GM:GetPreferredCarryAngles)
- [ ] [`GM:GrabEarAnimation`](https://gmodwiki.com/GM:GrabEarAnimation)
- [ ] [`GM:GravGunOnDropped`](https://gmodwiki.com/GM:GravGunOnDropped)
- [ ] [`GM:GravGunOnPickedUp`](https://gmodwiki.com/GM:GravGunOnPickedUp)
- [ ] [`GM:GravGunPickupAllowed`](https://gmodwiki.com/GM:GravGunPickupAllowed)
- [ ] [`GM:GravGunPunt`](https://gmodwiki.com/GM:GravGunPunt)
- [ ] [`GM:HandlePlayerDriving`](https://gmodwiki.com/GM:HandlePlayerDriving)
- [ ] [`GM:HandlePlayerDucking`](https://gmodwiki.com/GM:HandlePlayerDucking)
- [ ] [`GM:HandlePlayerJumping`](https://gmodwiki.com/GM:HandlePlayerJumping)
- [ ] [`GM:HandlePlayerLanding`](https://gmodwiki.com/GM:HandlePlayerLanding)
- [ ] [`GM:HandlePlayerNoClipping`](https://gmodwiki.com/GM:HandlePlayerNoClipping)
- [ ] [`GM:HandlePlayerSwimming`](https://gmodwiki.com/GM:HandlePlayerSwimming)
- [ ] [`GM:HandlePlayerVaulting`](https://gmodwiki.com/GM:HandlePlayerVaulting)
- [ ] [`GM:Initialize`](https://gmodwiki.com/GM:Initialize)
- [ ] [`GM:InitPostEntity`](https://gmodwiki.com/GM:InitPostEntity)
- [ ] [`GM:IsSpawnpointSuitable`](https://gmodwiki.com/GM:IsSpawnpointSuitable)
- [ ] [`GM:KeyPress`](https://gmodwiki.com/GM:KeyPress)
- [ ] [`GM:KeyRelease`](https://gmodwiki.com/GM:KeyRelease)
- [ ] [`GM:LoadGModSave`](https://gmodwiki.com/GM:LoadGModSave) · 🔒 internal
- [ ] [`GM:MouthMoveAnimation`](https://gmodwiki.com/GM:MouthMoveAnimation)
- [ ] [`GM:Move`](https://gmodwiki.com/GM:Move)
- [ ] [`GM:NetworkIDValidated`](https://gmodwiki.com/GM:NetworkIDValidated)
- [ ] [`GM:OnClientLuaError`](https://gmodwiki.com/GM:OnClientLuaError)
- [ ] [`GM:OnCrazyPhysics`](https://gmodwiki.com/GM:OnCrazyPhysics)
- [ ] [`GM:OnEntityCreated`](https://gmodwiki.com/GM:OnEntityCreated)
- [ ] [`GM:OnEntityWaterLevelChanged`](https://gmodwiki.com/GM:OnEntityWaterLevelChanged)
- [ ] [`GM:OnGamemodeLoaded`](https://gmodwiki.com/GM:OnGamemodeLoaded)
- [ ] [`GM:OnLuaError`](https://gmodwiki.com/GM:OnLuaError)
- [ ] [`GM:OnNPCDropItem`](https://gmodwiki.com/GM:OnNPCDropItem)
- [ ] [`GM:OnPhysgunFreeze`](https://gmodwiki.com/GM:OnPhysgunFreeze)
- [ ] [`GM:OnPhysgunPickup`](https://gmodwiki.com/GM:OnPhysgunPickup)
- [ ] [`GM:OnPhysgunReload`](https://gmodwiki.com/GM:OnPhysgunReload) · 🐛 known bug
- [ ] [`GM:OnPlayerChangedTeam`](https://gmodwiki.com/GM:OnPlayerChangedTeam) · ⚠️ deprecated
- [ ] [`GM:OnPlayerHitGround`](https://gmodwiki.com/GM:OnPlayerHitGround)
- [ ] [`GM:OnPlayerJump`](https://gmodwiki.com/GM:OnPlayerJump)
- [ ] [`GM:OnPlayerPhysicsDrop`](https://gmodwiki.com/GM:OnPlayerPhysicsDrop)
- [ ] [`GM:OnPlayerPhysicsPickup`](https://gmodwiki.com/GM:OnPlayerPhysicsPickup)
- [ ] [`GM:OnReloaded`](https://gmodwiki.com/GM:OnReloaded)
- [ ] [`GM:OnViewModelChanged`](https://gmodwiki.com/GM:OnViewModelChanged) · 🐛 known bug
- [ ] [`GM:PhysgunDrop`](https://gmodwiki.com/GM:PhysgunDrop)
- [ ] [`GM:PhysgunPickup`](https://gmodwiki.com/GM:PhysgunPickup)
- [ ] [`GM:PlayerAmmoChanged`](https://gmodwiki.com/GM:PlayerAmmoChanged)
- [ ] [`GM:PlayerAuthed`](https://gmodwiki.com/GM:PlayerAuthed)
- [ ] [`GM:PlayerButtonDown`](https://gmodwiki.com/GM:PlayerButtonDown)
- [ ] [`GM:PlayerButtonUp`](https://gmodwiki.com/GM:PlayerButtonUp)
- [ ] [`GM:PlayerCanHearPlayersVoice`](https://gmodwiki.com/GM:PlayerCanHearPlayersVoice)
- [ ] [`GM:PlayerCanJoinTeam`](https://gmodwiki.com/GM:PlayerCanJoinTeam)
- [ ] [`GM:PlayerCanPickupItem`](https://gmodwiki.com/GM:PlayerCanPickupItem)
- [ ] [`GM:PlayerCanPickupWeapon`](https://gmodwiki.com/GM:PlayerCanPickupWeapon)
- [ ] [`GM:PlayerCanSeePlayersChat`](https://gmodwiki.com/GM:PlayerCanSeePlayersChat)
- [ ] [`GM:PlayerChangedTeam`](https://gmodwiki.com/GM:PlayerChangedTeam)
- [ ] [`GM:PlayerCheckLimit`](https://gmodwiki.com/GM:PlayerCheckLimit)
- [ ] [`GM:PlayerConnect`](https://gmodwiki.com/GM:PlayerConnect)
- [ ] [`GM:PlayerDeathSound`](https://gmodwiki.com/GM:PlayerDeathSound)
- [ ] [`GM:PlayerDeathThink`](https://gmodwiki.com/GM:PlayerDeathThink) · 🐛 known bug
- [ ] [`GM:PlayerDisconnected`](https://gmodwiki.com/GM:PlayerDisconnected) · 🐛 known bug
- [ ] [`GM:PlayerDriveAnimate`](https://gmodwiki.com/GM:PlayerDriveAnimate)
- [ ] [`GM:PlayerDroppedWeapon`](https://gmodwiki.com/GM:PlayerDroppedWeapon)
- [ ] [`GM:PlayerEnteredVehicle`](https://gmodwiki.com/GM:PlayerEnteredVehicle)
- [ ] [`GM:PlayerFootstep`](https://gmodwiki.com/GM:PlayerFootstep)
- [ ] [`GM:PlayerFrozeObject`](https://gmodwiki.com/GM:PlayerFrozeObject)
- [ ] [`GM:PlayerHandleAnimEvent`](https://gmodwiki.com/GM:PlayerHandleAnimEvent)
- [ ] [`GM:PlayerInitialSpawn`](https://gmodwiki.com/GM:PlayerInitialSpawn)
- [ ] [`GM:PlayerJoinTeam`](https://gmodwiki.com/GM:PlayerJoinTeam)
- [ ] [`GM:PlayerLeaveVehicle`](https://gmodwiki.com/GM:PlayerLeaveVehicle)
- [ ] [`GM:PlayerLoadout`](https://gmodwiki.com/GM:PlayerLoadout)
- [ ] [`GM:PlayerNoClip`](https://gmodwiki.com/GM:PlayerNoClip)
- [ ] [`GM:PlayerPostThink`](https://gmodwiki.com/GM:PlayerPostThink)
- [ ] [`GM:PlayerRequestTeam`](https://gmodwiki.com/GM:PlayerRequestTeam)
- [ ] [`GM:PlayerSay`](https://gmodwiki.com/GM:PlayerSay)
- [ ] [`GM:PlayerSelectSpawn`](https://gmodwiki.com/GM:PlayerSelectSpawn)
- [ ] [`GM:PlayerSelectTeamSpawn`](https://gmodwiki.com/GM:PlayerSelectTeamSpawn)
- [ ] [`GM:PlayerSetHandsModel`](https://gmodwiki.com/GM:PlayerSetHandsModel)
- [ ] [`GM:PlayerSetModel`](https://gmodwiki.com/GM:PlayerSetModel)
- [ ] [`GM:PlayerShouldTaunt`](https://gmodwiki.com/GM:PlayerShouldTaunt)
- [ ] [`GM:PlayerSpawn`](https://gmodwiki.com/GM:PlayerSpawn)
- [ ] [`GM:PlayerSpawnAsSpectator`](https://gmodwiki.com/GM:PlayerSpawnAsSpectator)
- [ ] [`GM:PlayerSpray`](https://gmodwiki.com/GM:PlayerSpray)
- [ ] [`GM:PlayerStartTaunt`](https://gmodwiki.com/GM:PlayerStartTaunt)
- [ ] [`GM:PlayerStepSoundTime`](https://gmodwiki.com/GM:PlayerStepSoundTime)
- [ ] [`GM:PlayerSwitchFlashlight`](https://gmodwiki.com/GM:PlayerSwitchFlashlight)
- [ ] [`GM:PlayerSwitchWeapon`](https://gmodwiki.com/GM:PlayerSwitchWeapon) · 🐛 known bug
- [ ] [`GM:PlayerTick`](https://gmodwiki.com/GM:PlayerTick)
- [ ] [`GM:PlayerTraceAttack`](https://gmodwiki.com/GM:PlayerTraceAttack)
- [ ] [`GM:PlayerUnfrozeObject`](https://gmodwiki.com/GM:PlayerUnfrozeObject)
- [ ] [`GM:PlayerUse`](https://gmodwiki.com/GM:PlayerUse)
- [ ] [`GM:PostCleanupMap`](https://gmodwiki.com/GM:PostCleanupMap)
- [ ] [`GM:PostEntityFireBullets`](https://gmodwiki.com/GM:PostEntityFireBullets)
- [ ] [`GM:PostGamemodeLoaded`](https://gmodwiki.com/GM:PostGamemodeLoaded)
- [ ] [`GM:PostUndo`](https://gmodwiki.com/GM:PostUndo)
- [ ] [`GM:PreCleanupMap`](https://gmodwiki.com/GM:PreCleanupMap)
- [ ] [`GM:PreGamemodeLoaded`](https://gmodwiki.com/GM:PreGamemodeLoaded)
- [ ] [`GM:PreRegisterSENT`](https://gmodwiki.com/GM:PreRegisterSENT)
- [ ] [`GM:PreRegisterSWEP`](https://gmodwiki.com/GM:PreRegisterSWEP)
- [ ] [`GM:PreUndo`](https://gmodwiki.com/GM:PreUndo)
- [ ] [`GM:PropBreak`](https://gmodwiki.com/GM:PropBreak)
- [ ] [`GM:Restored`](https://gmodwiki.com/GM:Restored)
- [ ] [`GM:Saved`](https://gmodwiki.com/GM:Saved)
- [ ] [`GM:SendDeathNotice`](https://gmodwiki.com/GM:SendDeathNotice)
- [ ] [`GM:SetPlayerSpeed`](https://gmodwiki.com/GM:SetPlayerSpeed) · 🐛 known bug
- [ ] [`GM:SetupMove`](https://gmodwiki.com/GM:SetupMove)
- [ ] [`GM:SetupPlayerVisibility`](https://gmodwiki.com/GM:SetupPlayerVisibility)
- [ ] [`GM:ShouldCollide`](https://gmodwiki.com/GM:ShouldCollide) · 🐛 known bug
- [ ] [`GM:ShowHelp`](https://gmodwiki.com/GM:ShowHelp)
- [ ] [`GM:ShowSpare1`](https://gmodwiki.com/GM:ShowSpare1)
- [ ] [`GM:ShowSpare2`](https://gmodwiki.com/GM:ShowSpare2)
- [ ] [`GM:ShowTeam`](https://gmodwiki.com/GM:ShowTeam)
- [ ] [`GM:ShutDown`](https://gmodwiki.com/GM:ShutDown)
- [ ] [`GM:StartCommand`](https://gmodwiki.com/GM:StartCommand)
- [ ] [`GM:StartEntityDriving`](https://gmodwiki.com/GM:StartEntityDriving)
- [ ] [`GM:Think`](https://gmodwiki.com/GM:Think)
- [ ] [`GM:Tick`](https://gmodwiki.com/GM:Tick)
- [ ] [`GM:TranslateActivity`](https://gmodwiki.com/GM:TranslateActivity)
- [ ] [`GM:UpdateAnimation`](https://gmodwiki.com/GM:UpdateAnimation)
- [ ] [`GM:VariableEdited`](https://gmodwiki.com/GM:VariableEdited)
- [ ] [`GM:VehicleMove`](https://gmodwiki.com/GM:VehicleMove)
- [ ] [`GM:WeaponEquip`](https://gmodwiki.com/GM:WeaponEquip)

<details>
<summary>✅ 14 tested</summary>

- [x] [`GM:DoPlayerDeath`](https://gmodwiki.com/GM:DoPlayerDeath) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/hooks/gm/DoPlayerDeath.lua)
- [x] [`GM:EntityTakeDamage`](https://gmodwiki.com/GM:EntityTakeDamage) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/hooks/gm/EntityTakeDamage.lua) · 🐛 known bug
- [x] [`GM:GetFallDamage`](https://gmodwiki.com/GM:GetFallDamage) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/hooks/gm/GetFallDamage.lua)
- [x] [`GM:HandlePlayerArmorReduction`](https://gmodwiki.com/GM:HandlePlayerArmorReduction) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/hooks/gm/HandlePlayerArmorReduction.lua)
- [x] [`GM:OnDamagedByExplosion`](https://gmodwiki.com/GM:OnDamagedByExplosion) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/hooks/gm/OnDamagedByExplosion.lua)
- [x] [`GM:OnNPCKilled`](https://gmodwiki.com/GM:OnNPCKilled) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/hooks/gm/OnNPCKilled.lua)
- [x] [`GM:PlayerDeath`](https://gmodwiki.com/GM:PlayerDeath) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/hooks/gm/PlayerDeath.lua)
- [x] [`GM:PlayerHurt`](https://gmodwiki.com/GM:PlayerHurt) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/hooks/gm/PlayerHurt.lua)
- [x] [`GM:PlayerShouldTakeDamage`](https://gmodwiki.com/GM:PlayerShouldTakeDamage) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/hooks/gm/PlayerShouldTakeDamage.lua)
- [x] [`GM:PlayerSilentDeath`](https://gmodwiki.com/GM:PlayerSilentDeath) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/hooks/gm/PlayerSilentDeath.lua)
- [x] [`GM:PostEntityTakeDamage`](https://gmodwiki.com/GM:PostEntityTakeDamage) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/hooks/gm/PostEntityTakeDamage.lua) · 🐛 known bug
- [x] [`GM:PostPlayerDeath`](https://gmodwiki.com/GM:PostPlayerDeath) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/hooks/gm/PostPlayerDeath.lua)
- [x] [`GM:ScaleNPCDamage`](https://gmodwiki.com/GM:ScaleNPCDamage) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/hooks/gm/ScaleNPCDamage.lua)
- [x] [`GM:ScalePlayerDamage`](https://gmodwiki.com/GM:ScalePlayerDamage) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/hooks/gm/ScalePlayerDamage.lua)

</details>

</details>

<details id="hooks-entity-hooks">
<summary><b>ENTITY hooks</b> · 2/75 · 3% · 🔴 Hard</summary>

- [ ] [`ENTITY:AcceptInput`](https://gmodwiki.com/ENTITY:AcceptInput)
- [ ] [`ENTITY:AddOutputFromAcceptInput`](https://gmodwiki.com/ENTITY:AddOutputFromAcceptInput)
- [ ] [`ENTITY:AddOutputFromKeyValue`](https://gmodwiki.com/ENTITY:AddOutputFromKeyValue)
- [ ] [`ENTITY:CalcAbsolutePosition`](https://gmodwiki.com/ENTITY:CalcAbsolutePosition)
- [ ] [`ENTITY:CanEditVariables`](https://gmodwiki.com/ENTITY:CanEditVariables)
- [ ] [`ENTITY:CanProperty`](https://gmodwiki.com/ENTITY:CanProperty)
- [ ] [`ENTITY:CanTool`](https://gmodwiki.com/ENTITY:CanTool)
- [ ] [`ENTITY:CreateSchedulesInternal`](https://gmodwiki.com/ENTITY:CreateSchedulesInternal) · 🔒 internal
- [ ] [`ENTITY:DoImpactEffect`](https://gmodwiki.com/ENTITY:DoImpactEffect)
- [ ] [`ENTITY:DoingEngineSchedule`](https://gmodwiki.com/ENTITY:DoingEngineSchedule)
- [ ] [`ENTITY:DoSchedule`](https://gmodwiki.com/ENTITY:DoSchedule)
- [ ] [`ENTITY:EndTouch`](https://gmodwiki.com/ENTITY:EndTouch)
- [ ] [`ENTITY:EngineScheduleFinish`](https://gmodwiki.com/ENTITY:EngineScheduleFinish)
- [ ] [`ENTITY:ExpressionFinished`](https://gmodwiki.com/ENTITY:ExpressionFinished)
- [ ] [`ENTITY:GetAttackSpread`](https://gmodwiki.com/ENTITY:GetAttackSpread)
- [ ] [`ENTITY:GetRelationship`](https://gmodwiki.com/ENTITY:GetRelationship)
- [ ] [`ENTITY:GetSoundInterests`](https://gmodwiki.com/ENTITY:GetSoundInterests)
- [ ] [`ENTITY:GravGunPickupAllowed`](https://gmodwiki.com/ENTITY:GravGunPickupAllowed)
- [ ] [`ENTITY:GravGunPunt`](https://gmodwiki.com/ENTITY:GravGunPunt)
- [ ] [`ENTITY:HandleAnimEvent`](https://gmodwiki.com/ENTITY:HandleAnimEvent)
- [ ] [`ENTITY:Initialize`](https://gmodwiki.com/ENTITY:Initialize)
- [ ] [`ENTITY:IsJumpLegal`](https://gmodwiki.com/ENTITY:IsJumpLegal)
- [ ] [`ENTITY:KeyValue`](https://gmodwiki.com/ENTITY:KeyValue)
- [ ] [`ENTITY:NextTask`](https://gmodwiki.com/ENTITY:NextTask)
- [ ] [`ENTITY:OnChangeActiveWeapon`](https://gmodwiki.com/ENTITY:OnChangeActiveWeapon)
- [ ] [`ENTITY:OnChangeActivity`](https://gmodwiki.com/ENTITY:OnChangeActivity)
- [ ] [`ENTITY:OnCondition`](https://gmodwiki.com/ENTITY:OnCondition)
- [ ] [`ENTITY:OnDuplicated`](https://gmodwiki.com/ENTITY:OnDuplicated)
- [ ] [`ENTITY:OnEntityCopyTableFinish`](https://gmodwiki.com/ENTITY:OnEntityCopyTableFinish)
- [ ] [`ENTITY:OnMovementComplete`](https://gmodwiki.com/ENTITY:OnMovementComplete)
- [ ] [`ENTITY:OnMovementFailed`](https://gmodwiki.com/ENTITY:OnMovementFailed)
- [ ] [`ENTITY:OnReloaded`](https://gmodwiki.com/ENTITY:OnReloaded)
- [ ] [`ENTITY:OnRemove`](https://gmodwiki.com/ENTITY:OnRemove)
- [ ] [`ENTITY:OnRestore`](https://gmodwiki.com/ENTITY:OnRestore)
- [ ] [`ENTITY:OnStateChange`](https://gmodwiki.com/ENTITY:OnStateChange)
- [ ] [`ENTITY:OnTaskComplete`](https://gmodwiki.com/ENTITY:OnTaskComplete)
- [ ] [`ENTITY:OnTaskFailed`](https://gmodwiki.com/ENTITY:OnTaskFailed)
- [ ] [`ENTITY:OverrideMove`](https://gmodwiki.com/ENTITY:OverrideMove)
- [ ] [`ENTITY:OverrideMoveFacing`](https://gmodwiki.com/ENTITY:OverrideMoveFacing)
- [ ] [`ENTITY:PassesTriggerFilters`](https://gmodwiki.com/ENTITY:PassesTriggerFilters)
- [ ] [`ENTITY:PhysicsCollide`](https://gmodwiki.com/ENTITY:PhysicsCollide)
- [ ] [`ENTITY:PhysicsSimulate`](https://gmodwiki.com/ENTITY:PhysicsSimulate)
- [ ] [`ENTITY:PhysicsUpdate`](https://gmodwiki.com/ENTITY:PhysicsUpdate)
- [ ] [`ENTITY:PostEntityCopy`](https://gmodwiki.com/ENTITY:PostEntityCopy)
- [ ] [`ENTITY:PostEntityPaste`](https://gmodwiki.com/ENTITY:PostEntityPaste)
- [ ] [`ENTITY:PreEntityCopy`](https://gmodwiki.com/ENTITY:PreEntityCopy)
- [ ] [`ENTITY:ResolveCustomFlyCollision`](https://gmodwiki.com/ENTITY:ResolveCustomFlyCollision)
- [ ] [`ENTITY:RunAI`](https://gmodwiki.com/ENTITY:RunAI)
- [ ] [`ENTITY:RunEngineTask`](https://gmodwiki.com/ENTITY:RunEngineTask)
- [ ] [`ENTITY:RunTask`](https://gmodwiki.com/ENTITY:RunTask)
- [ ] [`ENTITY:ScheduleFinished`](https://gmodwiki.com/ENTITY:ScheduleFinished)
- [ ] [`ENTITY:SelectSchedule`](https://gmodwiki.com/ENTITY:SelectSchedule)
- [ ] [`ENTITY:SetAutomaticFrameAdvance`](https://gmodwiki.com/ENTITY:SetAutomaticFrameAdvance)
- [ ] [`ENTITY:SetTask`](https://gmodwiki.com/ENTITY:SetTask)
- [ ] [`ENTITY:SetupDataTables`](https://gmodwiki.com/ENTITY:SetupDataTables) · 🐛 known bug
- [ ] [`ENTITY:SpawnFunction`](https://gmodwiki.com/ENTITY:SpawnFunction)
- [ ] [`ENTITY:StartEngineSchedule`](https://gmodwiki.com/ENTITY:StartEngineSchedule)
- [ ] [`ENTITY:StartEngineTask`](https://gmodwiki.com/ENTITY:StartEngineTask)
- [ ] [`ENTITY:StartSchedule`](https://gmodwiki.com/ENTITY:StartSchedule)
- [ ] [`ENTITY:StartTask`](https://gmodwiki.com/ENTITY:StartTask)
- [ ] [`ENTITY:StartTouch`](https://gmodwiki.com/ENTITY:StartTouch)
- [ ] [`ENTITY:StoreOutput`](https://gmodwiki.com/ENTITY:StoreOutput)
- [ ] [`ENTITY:TaskFinished`](https://gmodwiki.com/ENTITY:TaskFinished)
- [ ] [`ENTITY:TaskTime`](https://gmodwiki.com/ENTITY:TaskTime)
- [ ] [`ENTITY:TestCollision`](https://gmodwiki.com/ENTITY:TestCollision)
- [ ] [`ENTITY:Think`](https://gmodwiki.com/ENTITY:Think)
- [ ] [`ENTITY:Touch`](https://gmodwiki.com/ENTITY:Touch)
- [ ] [`ENTITY:TranslateActivity`](https://gmodwiki.com/ENTITY:TranslateActivity)
- [ ] [`ENTITY:TranslateNavGoal`](https://gmodwiki.com/ENTITY:TranslateNavGoal)
- [ ] [`ENTITY:TranslateSchedule`](https://gmodwiki.com/ENTITY:TranslateSchedule)
- [ ] [`ENTITY:TriggerOutput`](https://gmodwiki.com/ENTITY:TriggerOutput)
- [ ] [`ENTITY:UpdateTransmitState`](https://gmodwiki.com/ENTITY:UpdateTransmitState)
- [ ] [`ENTITY:Use`](https://gmodwiki.com/ENTITY:Use)

<details>
<summary>✅ 2 tested</summary>

- [x] [`ENTITY:OnTakeDamage`](https://gmodwiki.com/ENTITY:OnTakeDamage) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/hooks/entity/OnTakeDamage.lua)
- [x] [`ENTITY:OnTraceAttack`](https://gmodwiki.com/ENTITY:OnTraceAttack) · [test](https://github.com/CFC-Servers/gmod_tests/blob/main/lua/tests/gmod/unit/hooks/entity/OnTraceAttack.lua)

</details>

</details>

<details id="hooks-weapon-hooks">
<summary><b>WEAPON hooks</b> · 0/39 · 0% · 🟡 Medium</summary>

- [ ] [`WEAPON:AcceptInput`](https://gmodwiki.com/WEAPON:AcceptInput)
- [ ] [`WEAPON:Ammo1`](https://gmodwiki.com/WEAPON:Ammo1)
- [ ] [`WEAPON:Ammo2`](https://gmodwiki.com/WEAPON:Ammo2)
- [ ] [`WEAPON:CanBePickedUpByNPCs`](https://gmodwiki.com/WEAPON:CanBePickedUpByNPCs)
- [ ] [`WEAPON:CanPrimaryAttack`](https://gmodwiki.com/WEAPON:CanPrimaryAttack)
- [ ] [`WEAPON:CanSecondaryAttack`](https://gmodwiki.com/WEAPON:CanSecondaryAttack)
- [ ] [`WEAPON:Deploy`](https://gmodwiki.com/WEAPON:Deploy)
- [ ] [`WEAPON:DoImpactEffect`](https://gmodwiki.com/WEAPON:DoImpactEffect)
- [ ] [`WEAPON:Equip`](https://gmodwiki.com/WEAPON:Equip)
- [ ] [`WEAPON:EquipAmmo`](https://gmodwiki.com/WEAPON:EquipAmmo)
- [ ] [`WEAPON:FireAnimationEvent`](https://gmodwiki.com/WEAPON:FireAnimationEvent)
- [ ] [`WEAPON:GetCapabilities`](https://gmodwiki.com/WEAPON:GetCapabilities)
- [ ] [`WEAPON:GetNPCBulletSpread`](https://gmodwiki.com/WEAPON:GetNPCBulletSpread)
- [ ] [`WEAPON:GetNPCBurstSettings`](https://gmodwiki.com/WEAPON:GetNPCBurstSettings)
- [ ] [`WEAPON:GetNPCRestTimes`](https://gmodwiki.com/WEAPON:GetNPCRestTimes)
- [ ] [`WEAPON:Holster`](https://gmodwiki.com/WEAPON:Holster) · 🐛 known bug
- [ ] [`WEAPON:Initialize`](https://gmodwiki.com/WEAPON:Initialize) · 🐛 known bug
- [ ] [`WEAPON:KeyValue`](https://gmodwiki.com/WEAPON:KeyValue)
- [ ] [`WEAPON:NPCShoot_Primary`](https://gmodwiki.com/WEAPON:NPCShoot_Primary)
- [ ] [`WEAPON:NPCShoot_Secondary`](https://gmodwiki.com/WEAPON:NPCShoot_Secondary)
- [ ] [`WEAPON:OnDrop`](https://gmodwiki.com/WEAPON:OnDrop)
- [ ] [`WEAPON:OnReloaded`](https://gmodwiki.com/WEAPON:OnReloaded)
- [ ] [`WEAPON:OnRemove`](https://gmodwiki.com/WEAPON:OnRemove)
- [ ] [`WEAPON:OnRestore`](https://gmodwiki.com/WEAPON:OnRestore)
- [ ] [`WEAPON:OwnerChanged`](https://gmodwiki.com/WEAPON:OwnerChanged)
- [ ] [`WEAPON:PrimaryAttack`](https://gmodwiki.com/WEAPON:PrimaryAttack)
- [ ] [`WEAPON:Reload`](https://gmodwiki.com/WEAPON:Reload)
- [ ] [`WEAPON:SecondaryAttack`](https://gmodwiki.com/WEAPON:SecondaryAttack)
- [ ] [`WEAPON:SetupDataTables`](https://gmodwiki.com/WEAPON:SetupDataTables)
- [ ] [`WEAPON:SetWeaponHoldType`](https://gmodwiki.com/WEAPON:SetWeaponHoldType)
- [ ] [`WEAPON:ShootBullet`](https://gmodwiki.com/WEAPON:ShootBullet)
- [ ] [`WEAPON:ShootEffects`](https://gmodwiki.com/WEAPON:ShootEffects)
- [ ] [`WEAPON:ShouldDropOnDie`](https://gmodwiki.com/WEAPON:ShouldDropOnDie)
- [ ] [`WEAPON:TakePrimaryAmmo`](https://gmodwiki.com/WEAPON:TakePrimaryAmmo)
- [ ] [`WEAPON:TakeSecondaryAmmo`](https://gmodwiki.com/WEAPON:TakeSecondaryAmmo)
- [ ] [`WEAPON:Think`](https://gmodwiki.com/WEAPON:Think) · 🐛 known bug
- [ ] [`WEAPON:Tick`](https://gmodwiki.com/WEAPON:Tick) · ⚠️ deprecated
- [ ] [`WEAPON:TranslateActivity`](https://gmodwiki.com/WEAPON:TranslateActivity)
- [ ] [`WEAPON:TranslateFOV`](https://gmodwiki.com/WEAPON:TranslateFOV)

</details>

<details id="hooks-sandbox-hooks">
<summary><b>SANDBOX hooks</b> · 0/22 · 0% · 🔴 Hard</summary>

- [ ] [`SANDBOX:CanArmDupe`](https://gmodwiki.com/SANDBOX:CanArmDupe)
- [ ] [`SANDBOX:CanDrive`](https://gmodwiki.com/SANDBOX:CanDrive)
- [ ] [`SANDBOX:CanTool`](https://gmodwiki.com/SANDBOX:CanTool)
- [ ] [`SANDBOX:PersistenceLoad`](https://gmodwiki.com/SANDBOX:PersistenceLoad)
- [ ] [`SANDBOX:PersistenceSave`](https://gmodwiki.com/SANDBOX:PersistenceSave)
- [ ] [`SANDBOX:PlayerGiveSWEP`](https://gmodwiki.com/SANDBOX:PlayerGiveSWEP)
- [ ] [`SANDBOX:PlayerSpawnedEffect`](https://gmodwiki.com/SANDBOX:PlayerSpawnedEffect)
- [ ] [`SANDBOX:PlayerSpawnedNPC`](https://gmodwiki.com/SANDBOX:PlayerSpawnedNPC)
- [ ] [`SANDBOX:PlayerSpawnedProp`](https://gmodwiki.com/SANDBOX:PlayerSpawnedProp)
- [ ] [`SANDBOX:PlayerSpawnedRagdoll`](https://gmodwiki.com/SANDBOX:PlayerSpawnedRagdoll)
- [ ] [`SANDBOX:PlayerSpawnedSENT`](https://gmodwiki.com/SANDBOX:PlayerSpawnedSENT)
- [ ] [`SANDBOX:PlayerSpawnedSWEP`](https://gmodwiki.com/SANDBOX:PlayerSpawnedSWEP)
- [ ] [`SANDBOX:PlayerSpawnedVehicle`](https://gmodwiki.com/SANDBOX:PlayerSpawnedVehicle)
- [ ] [`SANDBOX:PlayerSpawnEffect`](https://gmodwiki.com/SANDBOX:PlayerSpawnEffect)
- [ ] [`SANDBOX:PlayerSpawnNPC`](https://gmodwiki.com/SANDBOX:PlayerSpawnNPC)
- [ ] [`SANDBOX:PlayerSpawnObject`](https://gmodwiki.com/SANDBOX:PlayerSpawnObject)
- [ ] [`SANDBOX:PlayerSpawnProp`](https://gmodwiki.com/SANDBOX:PlayerSpawnProp)
- [ ] [`SANDBOX:PlayerSpawnRagdoll`](https://gmodwiki.com/SANDBOX:PlayerSpawnRagdoll)
- [ ] [`SANDBOX:PlayerSpawnSENT`](https://gmodwiki.com/SANDBOX:PlayerSpawnSENT)
- [ ] [`SANDBOX:PlayerSpawnSWEP`](https://gmodwiki.com/SANDBOX:PlayerSpawnSWEP)
- [ ] [`SANDBOX:PlayerSpawnVehicle`](https://gmodwiki.com/SANDBOX:PlayerSpawnVehicle)
- [ ] [`SANDBOX:PreRegisterTOOL`](https://gmodwiki.com/SANDBOX:PreRegisterTOOL)

</details>

<details id="hooks-nextbot-hooks">
<summary><b>NEXTBOT hooks</b> · 0/17 · 0% · 🔴 Hard</summary>

- [ ] [`NEXTBOT:BehaveStart`](https://gmodwiki.com/NEXTBOT:BehaveStart)
- [ ] [`NEXTBOT:BehaveUpdate`](https://gmodwiki.com/NEXTBOT:BehaveUpdate)
- [ ] [`NEXTBOT:BodyUpdate`](https://gmodwiki.com/NEXTBOT:BodyUpdate)
- [ ] [`NEXTBOT:OnContact`](https://gmodwiki.com/NEXTBOT:OnContact)
- [ ] [`NEXTBOT:OnEntitySight`](https://gmodwiki.com/NEXTBOT:OnEntitySight)
- [ ] [`NEXTBOT:OnEntitySightLost`](https://gmodwiki.com/NEXTBOT:OnEntitySightLost)
- [ ] [`NEXTBOT:OnIgnite`](https://gmodwiki.com/NEXTBOT:OnIgnite)
- [ ] [`NEXTBOT:OnInjured`](https://gmodwiki.com/NEXTBOT:OnInjured)
- [ ] [`NEXTBOT:OnKilled`](https://gmodwiki.com/NEXTBOT:OnKilled)
- [ ] [`NEXTBOT:OnLandOnGround`](https://gmodwiki.com/NEXTBOT:OnLandOnGround)
- [ ] [`NEXTBOT:OnLeaveGround`](https://gmodwiki.com/NEXTBOT:OnLeaveGround)
- [ ] [`NEXTBOT:OnNavAreaChanged`](https://gmodwiki.com/NEXTBOT:OnNavAreaChanged)
- [ ] [`NEXTBOT:OnOtherKilled`](https://gmodwiki.com/NEXTBOT:OnOtherKilled)
- [ ] [`NEXTBOT:OnStuck`](https://gmodwiki.com/NEXTBOT:OnStuck)
- [ ] [`NEXTBOT:OnTraceAttack`](https://gmodwiki.com/NEXTBOT:OnTraceAttack)
- [ ] [`NEXTBOT:OnUnStuck`](https://gmodwiki.com/NEXTBOT:OnUnStuck)
- [ ] [`NEXTBOT:RunBehaviour`](https://gmodwiki.com/NEXTBOT:RunBehaviour)

</details>

<details id="hooks-player-hooks">
<summary><b>PLAYER hooks</b> · 0/11 · 0% · 🟡 Medium</summary>

- [ ] [`PLAYER:ClassChanged`](https://gmodwiki.com/PLAYER:ClassChanged)
- [ ] [`PLAYER:Death`](https://gmodwiki.com/PLAYER:Death)
- [ ] [`PLAYER:FinishMove`](https://gmodwiki.com/PLAYER:FinishMove)
- [ ] [`PLAYER:GetHandsModel`](https://gmodwiki.com/PLAYER:GetHandsModel)
- [ ] [`PLAYER:Init`](https://gmodwiki.com/PLAYER:Init)
- [ ] [`PLAYER:Loadout`](https://gmodwiki.com/PLAYER:Loadout)
- [ ] [`PLAYER:Move`](https://gmodwiki.com/PLAYER:Move)
- [ ] [`PLAYER:SetModel`](https://gmodwiki.com/PLAYER:SetModel)
- [ ] [`PLAYER:SetupDataTables`](https://gmodwiki.com/PLAYER:SetupDataTables)
- [ ] [`PLAYER:Spawn`](https://gmodwiki.com/PLAYER:Spawn)
- [ ] [`PLAYER:StartMove`](https://gmodwiki.com/PLAYER:StartMove)

</details>

<details id="hooks-tool-hooks">
<summary><b>TOOL hooks</b> · 0/6 · 0% · 🔴 Hard</summary>

- [ ] [`TOOL:Deploy`](https://gmodwiki.com/TOOL:Deploy)
- [ ] [`TOOL:Holster`](https://gmodwiki.com/TOOL:Holster)
- [ ] [`TOOL:LeftClick`](https://gmodwiki.com/TOOL:LeftClick)
- [ ] [`TOOL:Reload`](https://gmodwiki.com/TOOL:Reload)
- [ ] [`TOOL:RightClick`](https://gmodwiki.com/TOOL:RightClick)
- [ ] [`TOOL:Think`](https://gmodwiki.com/TOOL:Think)

</details>
