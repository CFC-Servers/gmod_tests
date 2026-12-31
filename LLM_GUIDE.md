# Writing tests for gmod_tests

This repo pins down how Garry's Mod actually behaves. The code under test is the engine and its bundled Lua, not an addon, so the usual roles are reversed: when a test disagrees with GMod, GMod is right and the expectation is wrong.

A good test here does at least one of these:

- Fails when a GMod update changes behavior that addons rely on
- Gives contributors to [Facepunch/garrysmod](https://github.com/Facepunch/garrysmod) confidence in a change
- Proves something the wiki gets wrong or leaves out

## Before you start

**The `gluatest` skill covers the framework**: test fields, expectations, stubs, async, cleanup, and running the suite in Docker. Load it before writing tests. This guide only covers what is specific to this repo, and wins where the two differ.

If the skill isn't installed:

- Claude Code: `/plugin marketplace add CFC-Servers/GLuaTest`, then `/plugin install gluatest@gluatest`
- Other agents: `npx skills add CFC-Servers/GLuaTest`
- Otherwise, read the [GLuaTest guide](https://github.com/CFC-Servers/GLuaTest/blob/main/skills/gluatest/LLM_GUIDE.md) directly

If `SOURCE_REFERENCE.md` exists in the repo root, read it too. It is a local, untracked file.

## Workflow

1. **Read the wiki page.** Use the gmodwiki MCP server if you have it, or `https://gmodwiki.com/<Page>`. Every warning, note and bug on the page is a candidate case.
2. **Read the implementation if it's Lua.** Much of the standard library is in [`garrysmod/lua/includes`](https://github.com/Facepunch/garrysmod/tree/master/garrysmod/lua/includes).
3. **List what you don't know.** Cover `nil`, missing arguments, wrong types, zero, negatives, fractions, `NULL` entities, and the values on each side of any documented limit.
4. **Probe a real server.** Use the skill's throwaway experiment workflow to answer the whole list in one run. Don't write expectations from memory, the wiki, or source code alone.
5. **Write cases for what you learned.** Surprising behavior is the most valuable thing to pin. Name the case after the surprise.
6. **Run the full suite**, and delete your probes.
7. **Record wiki findings** (see [Wiki findings](#wiki-findings)).

Skip cases that only restate another case with different numbers. Each one should be able to fail for its own reason.

## Files and names

Tests live under `lua/tests/gmod/unit/`, usually one file per function:

| Subject | File | `groupName` |
|---|---|---|
| Global | `globals/tobool.lua` | `Global:tobool` |
| Library function | `libraries/string/rep.lua` | `string.rep` |
| Class method | `classes/entity/Activate.lua` | `Entity:Activate` |
| Metamethod | `classes/angle/__add.lua` | `Angle:__add` |
| Hook | `hooks/gm/PlayerHurt.lua`, `hooks/entity/OnTakeDamage.lua` | `GM:PlayerHurt`, `ENTITY:OnTakeDamage` |

When one file gets too big, split it into a directory named after the function, like `libraries/string/format/`.

If a function changes something in the game, test that effect as well as the value you can read back. Keep both in that function's file for now.

## House style

```lua
--- @type GLuaTest_TestGroup
return {
    groupName = "string.rep",

    cases = {
        {
            name = "Exists on the string table",
            func = function()
                expect( string.rep ).to.beA( "function" )
            end
        },

        {
            name = "Returns an empty string for zero or negative counts",
            func = function()
                local zero = string.rep( "ab", 0 )
                expect( zero ).to.equal( "" )

                local negative = string.rep( "ab", -1 )
                expect( negative ).to.equal( "" )
            end
        }
    }
}
```

- Start with an "Exists on the ..." case. For class methods, check the metatable from `FindMetaTable`.
- Name result locals after what they represent (`zero`, `negative`), not `result1`.
- When a test depends on a specific class, model or position, spawn it in the test file with `state.addEntity`. Name it after what it is (`state.kleiner`, `state.oilDrum`), or after its role if the relationship is what's tested (`state.parent`, `state.child`).
- Some engine functions print a Lua error without throwing it, so `errWith` can't see it. Record it with a hook on `OnLuaError` and check the text. It still shows up in the console.
- Don't add comments explaining why a test is written a certain way. A short comment about the GMod behavior itself is fine.
- Prefer a plain local or closure over a stub when it does the job.
- Use real entities and bots when testing engine methods. A fake table would only test itself.

## Shared helpers

These live in `lua/gluatest/extensions/`. Check there before writing your own, and read the file for its full options.

| Helper | Use it for |
|---|---|
| `WithTestEntity( group, config? )` | A fresh `state.ent` for each case, available in `beforeEach` and `afterEach` and removed after `afterEach` |
| `MakeTestEntity( class?, model?, spawn?, freeze? )` | A one-off entity. You have to remove it in `cleanup` |
| `WithEntityTools( group, config? )` | `state.addEntity( class, model?, keyValues? )` spawns an entity and removes it afterwards |
| `WithDamageTools( group )` | Tests that hurt things. Each case gets two living bots, `state.victim` and `state.attacker`, and `state.makeDamage`. `state.recordHooks` lists which hooks ran, in order. Includes `WithEntityTools` and `WithBotTestTools` |
| `WithBotTestTools( group, config? )` | `state.addBot()`, `state.addBots( n )`, `state.kickBot( bot )`, `state.kickAllBots()` |
| `WithFileTestTools( group )` | `state.getTestFile( name, write? )`, closed and deleted afterwards. `state.dir` is an empty directory in `DATA` for each case, deleted with its contents |
| `WithPhysicsPlatform( group )` | A frozen `state.platform` with a `state.box` about to land on it, for testing contact between physics objects |
| `MakePhysicsBox( pos, halfSize, material? )` | A one-off box with physics, which starts asleep. You have to remove it in `cleanup` |
| `WaitForTicks( n )`, `WaitForEmptyServer()` | Waiting inside cases with both `async = true` and `coroutine = true` |
| `WHEN_NO_HUMANS` | A `when` condition for cases that a connected player would disrupt |
| `TestMap.IsRunningTestMap`, `TestMap:GetRoom( name )` | Cases that need `gm_glua_tests`, such as PVS and PAS tests |
| `IS_64BIT_BRANCH`, `IS_X86_64_BRANCH`, `IS_BASE_BRANCH` | Branch differences (see below) |

- Wrap a group as `return WithBotTestTools( { ... } )`.
- Build new group helpers with `WrapTestGroup( group, setup, teardown )`. Helper setup runs before the group's `beforeEach`, and helper teardown runs after the group's `afterEach` even if that callback fails.
- Spawning a bot kills any player standing on its spawn point. `WithDamageTools` moves its bots away, but `WithBotTestTools` doesn't.
- Bots are pooled and reused, so set any state your case depends on. If you need an exact player count, call `state.kickAllBots()` and then `WaitForEmptyServer()` first.
- CI runs on `gm_glua_tests`. The local runner defaults to `gm_construct`, where map-gated cases are skipped. Say so when you report results.
- The server caches bone and attachment positions for 0.1 seconds, and on older builds even moving the entity doesn't refresh them. Use `WaitForTicks( 10 )` before reading them again. To start an entity somewhere, pass `{ origin = "100 0 1000" }` to `state.addEntity`, which places it before it spawns.
- New helpers follow the rules in `lua/gluatest/extensions/a_README.md`.

## Branch differences

CI runs every test on `public`, `prerelease`, `dev` and `x86-64`. They differ in LuaJIT version, number handling and error text, so a local pass only covers the branch you ran.

- Apple Silicon can only run `x86-64` locally. Get results for the other branches from a fresh CI run.
- Don't reuse values from old CI logs. Builds change, and they describe the build from that day.
- Gate on what causes the difference. For LuaJIT or number behavior, that's `IS_64BIT_BRANCH`. Changes often reach `dev` first, so `IS_BASE_BRANCH` doesn't mean "old behavior".
- Don't gate on the "added in" date from the wiki. A newer `public` or `prerelease` build can still be missing something `dev` already has, so use a `VERSION` you've seen the change in.
- Write gated cases in pairs, using a condition and its exact opposite. A skipped case doesn't fail CI, so two unrelated conditions can leave a branch untested without anyone noticing:

```lua
{
    name = "Truncates fractional repetition counts (x86-64)",
    when = IS_64BIT_BRANCH,
    func = function()
        local repeated = string.rep( "ab", 2.7 )
        expect( repeated ).to.equal( "abab" )
    end
},

{
    name = "Rounds fractional repetition counts to the nearest integer (base)",
    when = not IS_64BIT_BRANCH,
    func = function()
        local repeated = string.rep( "ab", 2.7 )
        expect( repeated ).to.equal( "ababab" )
    end
}
```

## Testing errors

Engine error messages depend on how the function was called. Wrap the call in a named closure when the message includes the function's name or the last argument is `nil`:

```lua
local subject = function()
    string.rep( nil, 2 )
end

expect( subject ).to.errWith( "bad argument #1 to 'rep' (string expected, got nil)" )
```

- **Never expect `'?'` as a function name.** It comes from GLuaTest making the call, not from GMod. Some older tests still do this, so don't copy them.
- **Don't `return` the call inside the closure.** The tail call loses the function's name and gives `'?'` again.
- **`expect( fn, nil )` drops the trailing `nil`**, so you'd be testing a missing argument instead.
- If the direct form already gives the right message, keep it: `expect( string.NiceSize, NULL ).to.errWith( "attempt to compare nil with number" )`.
- Use `.to.err()` when the message names a function inside GMod's own Lua, such as `string.Comma( nil )` mentioning `gsub`. Those names change between builds.
- Stubs are callable tables, so functions that require a real function, like `xpcall`, reject them. Use a closure.

## Wiki findings

Findings go in [WIKI_FINDINGS.md](WIKI_FINDINGS.md), in the same PR as the tests that prove them. The entry format is at the top of that file.

**Record it if the page would lead a developer to write broken code**: a wrong example, a false statement, a missing error, or an undocumented result from input people would realistically pass. Leave out trivia. It can still be a test case.

- Only record behavior you saw on a real server. Name the branches if they differ.
- Copy the wiki's exact words, so a later reader can tell whether the page has changed.
- If the file already covers the problem, update that entry instead of adding another.
- Decide whether the wiki or the game should change, and search [garrysmod-issues](https://github.com/Facepunch/garrysmod-issues/issues) for existing reports. Include closed ones, and read the comments, because maintainers often explain there whether something is intentional.
- For a game bug, something the tests can't show, or a difference between branches, link a [glua.dev](https://glua.dev) session that only holds the shortest script that proves it. Use one branch unless the entry is about a difference between branches.
- If a test case is renamed or its expectation changes, update the entries that cite it.

### Applying findings

Do this only when asked to work on wiki edits. If **Fix** says "Game", the page only needs a short `<bug>` or `<warning>` tag. Link the report if there is one, but don't wait for it if the bug crashes, freezes or loses data. For each entry:

1. Read the page with the gmodwiki MCP server, or at `https://gmodwiki.com/<Page>`.
2. If the page is already fixed, delete a "Wiki" entry and move on, unless it's waiting for a version to reach every branch. Keep a "Game" entry until the game is fixed and the note is off the page.
3. Check that the cited cases still say the same thing, and that they passed on every branch in a recent CI run. If the claim has no test, run the **Repro** script again.
4. Give the maintainer the exact markup, where it goes, and a link to `https://wiki.facepunch.com/gmod/<Page>~edit`. Keep it short and match the page's style, using `<note>`, `<warning>`, `<bug>` and `<page>` where they fit.
5. Delete a "Wiki" entry once they confirm the edit is live. If it's waiting for a version to reach every branch, keep it until then.

### Reporting game bugs

Do this only when asked to work on game bugs. For each entry whose **Fix** says "Game":

1. Read **Issues**. If an open report already covers the bug, only suggest a comment if the entry adds something, like another affected branch.
2. Run the **Repro** script again. If the bug is gone from every branch, check the wiki page for a note about it, and delete the entry once there is none.
3. Give the maintainer a title and body for the report: what happens, what should happen, the branches and versions, the script and the session link. Don't post it yourself.
4. Once it's filed, add its number to **Issues**, then give the maintainer the tag for the wiki page.
