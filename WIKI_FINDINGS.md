# Wiki findings

Places where the [Garry's Mod wiki](https://wiki.facepunch.com/gmod/) is wrong or leaves out something that would lead a developer to write broken code. Every entry was seen on a real server.

This file only lists open problems. Delete a "Wiki" entry once the page is right on every branch. Delete a "Game" entry once the fix has reached every branch and any note about the bug is off the page.

What belongs here, and how to apply an entry to the wiki, is in [LLM_GUIDE.md](LLM_GUIDE.md#wiki-findings).

## Format

```md
### <Page>: <what's wrong, in one line>
- **Page:** [<Page>](https://wiki.facepunch.com/gmod/<Page>)
- **Added:** <YYYY-MM-DD>
- **Wiki:** <the exact words that are wrong, in quotes, or what the page doesn't mention>
- **Actual:** <what happens instead, with real values, and which branches if they differ>
- **Tests:** `<test file>`: "<case name>", "<case name>"
- **Repro:** [<branch>](<glua.dev session>) (optional, but required for "Game")
- **Fix:** <Wiki or Game>. <why>
- **Issues:** <related garrysmod-issues reports, or "none found">
```

- One heading per problem, so `grep '^###' WIKI_FINDINGS.md` lists everything that's open. A page can have several. Only combine problems if one edit to the wiki fixes them all and they have the same **Fix**.
- Put a new entry next to the others for the same page, or at the end of the section for its library, class or topic. Add a section if none fits.
- `<Page>` is the page's address on the wiki, like `string.rep` or `Enums/DMG`. If the problem is on several pages, link each one.
- The quote shows whether the page has changed since. If it's gone, read the page again before trusting the entry.
- Test files are relative to `lua/tests/gmod/unit/`, and case names are exact.
- If a problem can't be tested, say why under **Tests** and describe how it was seen.
- Add a Lua snippet when a few lines can show the problem. `-->` marks the result. In snippets, `physObj` is the physics object of a spawned `prop_physics`.
- "32-bit" means `public`, `prerelease` and `dev`. An entry that names no branch applies to all four.
- Versions are the game's `VERSION` number, so 261211 is the build from 2026.12.11.
- Everything was seen in the server realm of a Linux dedicated server. Say so in the entry if that affects the claim.
- Keep **Added** when you edit an entry.
- **Fix** says what should change. "Wiki" means the page is wrong, or the behavior is intentional, harmless or too risky to change. "Game" means it's a bug that should be reported. If a newer version already fixes it on some branches, use "Wiki", name that version, and keep the entry until that version reaches every branch and the note is off the page.
- Links to the game's code go under **Fix** or **Actual**, next to the claim they support.
- Only add **Repro** when it helps: for a game bug, so a report can link it, for something the tests can't show, or for a difference between branches. One branch is enough, unless the entry is about such a difference. Give each entry its own session, with one script that's as short as possible.

The whole file was last checked against the wiki, the game and [garrysmod-issues](https://github.com/Facepunch/garrysmod-issues/issues) on 2026-12-30, with `public` and `prerelease` on version 261203, and `dev` and `x86-64` on 261211. Only change this line after checking every entry again.

## string

### string.NiceSize: the example output is wrong
- **Page:** [string.NiceSize](https://wiki.facepunch.com/gmod/string.NiceSize)
- **Added:** 2026-07-10
- **Wiki:** the example `print(string.NiceSize(64512))` outputs "63 KB"
- **Actual:** it gives `64.51 KB`. Units are 1000-based and rounded to two decimals.
- **Tests:** `libraries/string/NiceSize.lua`: "Scales units by 1000 rather than 1024", "Formats each unit tier with two decimals"
- **Fix:** Wiki. Only the example is out of date.
- **Issues:** none found

```lua
string.NiceSize( 64512 ) --> "64.51 KB"
string.NiceSize( 1024 ) --> "1.02 KB"
```

### string.ToMinutesSecondsMilliseconds: the example output is outdated, and hours are dropped
- **Page:** [string.ToMinutesSecondsMilliseconds](https://wiki.facepunch.com/gmod/string.ToMinutesSecondsMilliseconds)
- **Added:** 2026-08-14
- **Wiki:** the example `print( string.ToMinutesSecondsMilliseconds( 61.128 ) )` outputs "01:01:13"
- **Actual:** the last field is thousandths, not hundredths, since [f89fda6](https://github.com/Facepunch/garrysmod/commit/f89fda68bffa) on 2026-09-11. Hours are dropped without a warning.
- **Tests:** `libraries/string/ToMinutesSecondsMilliseconds.lua`: "Expresses the fraction field as thousandths". The dropped hours come from `string.FormattedTime`, covered by `libraries/string/FormattedTime.lua`: "Omits hours from the formatted string form"
- **Fix:** Wiki. The example is from before the change to thousandths, and the "MM:SS:MS" format has nowhere to put hours.
- **Issues:** none found

```lua
string.ToMinutesSecondsMilliseconds( 61.128 ) --> "01:01:128"
string.ToMinutesSecondsMilliseconds( 3690.5 ) --> "01:30:500"
```

### string.ToMinutesSecondsMilliseconds: milliseconds below 100 are missing a zero
- **Page:** [string.ToMinutesSecondsMilliseconds](https://wiki.facepunch.com/gmod/string.ToMinutesSecondsMilliseconds)
- **Added:** 2026-12-30
- **Wiki:** only says "Returns given time in "MM:SS:MS" format."
- **Actual:** the milliseconds are only padded to two digits, so 70 milliseconds prints as `70` and looks like 700.
- **Tests:** `libraries/string/ToMinutesSecondsMilliseconds.lua`: "Only pads the fraction field to two digits"
- **Repro:** [public](https://glua.dev/?session=acd003c2-d3cb-4983-b0e9-3651201784fe)
- **Fix:** Game. [string.lua](https://github.com/Facepunch/garrysmod/blob/48bccb31365af42b231b329ad0a53e94a6846790/garrysmod/lua/includes/extensions/string.lua#L223) still uses `%02i` from when the field was hundredths. It needs `%03i`, and the milliseconds should be rounded down first, because 32-bit can round them up to `1000`.
- **Issues:** none found

```lua
string.ToMinutesSecondsMilliseconds( 61.0703125 ) --> "01:01:70"
string.ToMinutesSecondsMilliseconds( 61.703125 ) --> "01:01:703"
```

### string.rep: fractional counts aren't rounded on x86-64
- **Page:** [string.rep](https://wiki.facepunch.com/gmod/string.rep)
- **Added:** 2026-08-14
- **Wiki:** "Times to repeat, this value gets rounded internally."
- **Actual:** 32-bit rounds the count, but x86-64 truncates it.
- **Tests:** `libraries/string/rep.lua`: "Truncates fractional repetition counts (x86-64)", "Rounds fractional repetition counts to the nearest integer (base)"
- **Repro:** [public](https://glua.dev/?session=45a389d9-e137-488e-bd23-3f76edf9d8fb), [x86-64](https://glua.dev/?session=520e49bd-3147-4f46-9fb3-7da15c2b2c5c)
- **Fix:** Wiki. `public` runs LuaJIT 2.0.4 and `x86-64` runs 2.1.0-beta3, which convert fractions differently.
- **Issues:** none found

```lua
string.rep( "ab", 2.7 ) --> "abab" on x86-64, "ababab" on 32-bit
```

### string.Trim, string.TrimLeft, string.TrimRight: the character argument is matched literally
- **Page:** [string.Trim](https://wiki.facepunch.com/gmod/string.Trim), [string.TrimLeft](https://wiki.facepunch.com/gmod/string.TrimLeft), [string.TrimRight](https://wiki.facepunch.com/gmod/string.TrimRight)
- **Added:** 2026-07-10
- **Wiki:** the default is "%s", which suggests that patterns work. `string.Trim` says "String to match - can be multiple characters."
- **Actual:** patterns are escaped, so passing `%s` yourself doesn't trim spaces. With several characters, only the last one can repeat, and it can also be missing. Nothing is trimmed unless the characters before it are at both ends (or at the trimmed end for `string.TrimLeft` and `string.TrimRight`). A character like `é` counts as several.
- **Tests:** `libraries/string/Trim.lua`: "Escapes pattern magic in the character argument", "Repeats only the last character of a multi-character argument", "Trims a multi-character argument that is missing its last character", "Leaves the string untouched when a multi-character argument is missing from either end". `libraries/string/TrimLeft.lua` and `libraries/string/TrimRight.lua`: "Repeats only the last character of a multi-character argument"
- **Fix:** Wiki. [string.lua](https://github.com/Facepunch/garrysmod/blob/48bccb31365af42b231b329ad0a53e94a6846790/garrysmod/lua/includes/extensions/string.lua#L278-L301) escapes the argument on purpose.
- **Issues:** none found

```lua
string.Trim( " hi ", "%s" ) --> " hi "
string.Trim( "aahiaa", "[ab]" ) --> "aahiaa"
string.Trim( "youuu hi youuu", "you" ) --> " hi "
string.Trim( "youyou hi youyou", "you" ) --> "you hi you"
string.Trim( "hi you", "you" ) --> "hi you"
string.Trim( "yo hi yo", "you" ) --> " hi "
```

### string.format: integer specifiers differ between branches
- **Page:** [string.format](https://wiki.facepunch.com/gmod/string.format)
- **Added:** 2026-08-14
- **Wiki:** doesn't mention fractions or large numbers. The example shows `%u` of `-100` as "4294967196", and `%o`, `%x` and `%X` have the same problem. Those results are only right on 32-bit.
- **Actual:** integer specifiers round fractions on 32-bit but truncate them on x86-64. On 32-bit, every integer specifier only keeps the lowest 32 bits, so `%d` and `%i` are wrong outside `-2147483648` to `2147483647`, and `%u`, `%x` and `%o` are wrong above `4294967295`. Negative `%u`, `%x` and `%o` wrap at 32 bits on 32-bit and at 64 bits on x86-64.
- **Tests:** `libraries/string/format/integers.lua`: "Truncates fractional numbers toward zero for integer specifiers (x86-64)", "Rounds fractional numbers to the nearest integer for integer specifiers (base)", "Wraps negative numbers to 64 bits for unsigned specifiers (x86-64)", "Wraps negative numbers to 32 bits for unsigned specifiers (base)", "Formats integers above 32 bits (x86-64)", "Wraps integers above 32 bits (base)"
- **Repro:** [public](https://glua.dev/?session=d262e6ad-1e7c-4f76-a680-714862ebbf87), [x86-64](https://glua.dev/?session=00474717-86fb-4889-b590-394d836ea8bb)
- **Fix:** Wiki. `public` runs LuaJIT 2.0.4 and `x86-64` runs 2.1.0-beta3, which convert numbers differently.
- **Issues:** none found

```lua
string.format( "%d", 41.9 ) --> "41" on x86-64, "42" on 32-bit
string.format( "%u", -1 ) --> "18446744073709551615" on x86-64, "4294967295" on 32-bit
string.format( "%x", -1 ) --> "ffffffffffffffff" on x86-64, "ffffffff" on 32-bit
string.format( "%d", 3000000000 ) --> "3000000000" on x86-64, "-1294967296" on 32-bit
```

### string.FormattedTime: hours are lost when a format is given
- **Page:** [string.FormattedTime](https://wiki.facepunch.com/gmod/string.FormattedTime)
- **Added:** 2026-09-20
- **Wiki:** doesn't say which values the format receives
- **Actual:** it only receives minutes, seconds and milliseconds, in that order.
- **Tests:** `libraries/string/FormattedTime.lua`: "Omits hours from the formatted string form"
- **Fix:** Wiki. [string.lua](https://github.com/Facepunch/garrysmod/blob/48bccb31365af42b231b329ad0a53e94a6846790/garrysmod/lua/includes/extensions/string.lua#L213-L214) never passes the hours, and adding them would break existing formats.
- **Issues:** none found

```lua
string.FormattedTime( 3725, "%02i:%02i:%02i" ) --> "02:05:00"
```

### Structures/FormattedTime: ms isn't a whole number
- **Page:** [Structures/FormattedTime](https://wiki.facepunch.com/gmod/Structures/FormattedTime)
- **Added:** 2026-12-02
- **Wiki:** only describes `ms` as "milliseconds"
- **Actual:** it's an unrounded float.
- **Tests:** `libraries/string/FormattedTime.lua`: "Leaves the millisecond field as an unrounded float"
- **Fix:** Wiki. Rounding it could break code that uses the fraction.
- **Issues:** none found

```lua
string.FormattedTime( 90.55 ).ms --> 549.9999999999972
```

### string.ToMinutesSeconds: hours are dropped
- **Page:** [string.ToMinutesSeconds](https://wiki.facepunch.com/gmod/string.ToMinutesSeconds)
- **Added:** 2026-07-10
- **Wiki:** only says "Returns given time in "MM:SS" format."
- **Actual:** the minutes wrap at 60, so an hour or more looks like a short time.
- **Tests:** `libraries/string/ToMinutesSeconds.lua`: "Wraps at one hour instead of exceeding 59 minutes"
- **Fix:** Wiki. The "MM:SS" format has nowhere to put hours.
- **Issues:** none found

```lua
string.ToMinutesSeconds( 3690 ) --> "01:30"
```

### string.Left, string.Right: a count of 0 gives opposite results
- **Page:** [string.Left](https://wiki.facepunch.com/gmod/string.Left), [string.Right](https://wiki.facepunch.com/gmod/string.Right)
- **Added:** 2026-07-10
- **Wiki:** both pages say the count is "(starting from 1)", and neither says what `0` does
- **Actual:** `string.Left` returns an empty string, but `string.Right` returns the whole string.
- **Tests:** `libraries/string/Left.lua`: "Returns an empty string for a zero count or empty input". `libraries/string/Right.lua`: "Returns the whole string for a zero count"
- **Repro:** [public](https://glua.dev/?session=8c1bac66-0901-4dba-bbaf-9ba418d5f0a9)
- **Fix:** Game. A calculated count can easily be `0`, and `string.Left` already returns an empty string for it, so `string.Right` should too. [string.lua](https://github.com/Facepunch/garrysmod/blob/48bccb31365af42b231b329ad0a53e94a6846790/garrysmod/lua/includes/extensions/string.lua#L265) calls `string.sub( str, -0 )`, which starts at the first character.
- **Issues:** none found

```lua
string.Left( "abcdef", 0 ) --> ""
string.Right( "abcdef", 0 ) --> "abcdef"
```

### string.SetChar: an index of 0 or -1 duplicates part of the string
- **Page:** [string.SetChar](https://wiki.facepunch.com/gmod/string.SetChar)
- **Added:** 2026-07-10
- **Wiki:** only says "The character index; 1 is the first from the left."
- **Actual:** it doesn't error. With `0` or `-1`, part of the string ends up on both sides of the replacement. From `-2` down, the index counts from the end of the string.
- **Tests:** `libraries/string/SetChar.lua`: "Duplicates parts of the string for an index of 0 or -1", "Counts from the end of the string for an index of -2 or below"
- **Fix:** Wiki. The page starts at 1, so these were never valid, and [string.lua](https://github.com/Facepunch/garrysmod/blob/48bccb31365af42b231b329ad0a53e94a6846790/garrysmod/lua/includes/extensions/string.lua#L319-L323) doesn't check it.
- **Issues:** none found

```lua
string.SetChar( "abc", 0, "z" ) --> "abczabc"
string.SetChar( "abc", -1, "z" ) --> "abzabc"
string.SetChar( "abc", -2, "z" ) --> "azc"
```

### string.Interpolate: some placeholders and values don't work
- **Page:** [string.Interpolate](https://wiki.facepunch.com/gmod/string.Interpolate)
- **Added:** 2026-07-10
- **Wiki:** doesn't mention any limits on placeholder names or values
- **Actual:** only placeholders that look like Lua identifiers are replaced, so `{1}`, `{a b}` and `{a-b}` never are. A missing key or a `false` value leaves the placeholder in place. Any other value that isn't a string or number errors.
- **Tests:** `libraries/string/Interpolate.lua`: "Never substitutes numeric placeholders even with matching string keys", "Never substitutes placeholders with spaces or dashes", "Leaves placeholders without a lookup entry untouched", "Keeps the placeholder when the lookup value is false", "Errors when the lookup value is a boolean true or a table"
- **Fix:** Wiki. [string.lua](https://github.com/Facepunch/garrysmod/blob/48bccb31365af42b231b329ad0a53e94a6846790/garrysmod/lua/includes/extensions/string.lua#L393-L397) only looks for identifiers, and it hands the values to `string.gsub`, which is what errors.
- **Issues:** none found

```lua
string.Interpolate( "{1}", { "first" } ) --> "{1}"
string.Interpolate( "{a} and {missing}", { a = "x" } ) --> "x and {missing}"
string.Interpolate( "{a}", { a = true } ) --> error: invalid replacement value (a boolean)
```

### string.Comma: some separators error
- **Page:** [string.Comma](https://wiki.facepunch.com/gmod/string.Comma)
- **Added:** 2026-09-18
- **Wiki:** only says "An optional string that will be used instead of the default comma."
- **Actual:** a separator that isn't a string errors, and so does one that contains a digit.
- **Tests:** `libraries/string/Comma.lua`: "Errors when the separator is not a string", "Errors when the separator contains a digit"
- **Fix:** Wiki. [string.lua](https://github.com/Facepunch/garrysmod/blob/48bccb31365af42b231b329ad0a53e94a6846790/garrysmod/lua/includes/extensions/string.lua#L373-L377) throws these errors on purpose.
- **Issues:** none found

```lua
string.Comma( 1234, 5 ) --> error: bad argument #2 to 'string.Comma' (string expected, got number)
string.Comma( 1234, "1" ) --> error: bad argument #2 to 'string.Comma' (non-numerical values expected, got 1)
```

### string.JavascriptSafe: doesn't list what it escapes
- **Page:** [string.JavascriptSafe](https://wiki.facepunch.com/gmod/string.JavascriptSafe)
- **Added:** 2026-09-18
- **Wiki:** "Escapes special characters for JavaScript in a string, making the string safe for inclusion in to JavaScript strings." It doesn't list the characters.
- **Actual:** backticks, `$`, `{` and `}` are escaped along with quotes, backslashes, `\0 \b \t \n \v \f \r`, U+2028 and U+2029, so template literals are safe. Other control characters aren't escaped, and neither is `/`, so `</script>` passes through unchanged.
- **Tests:** `libraries/string/JavascriptSafe.lua`: "Escapes the template literal characters", "Leaves plain text and forward slashes unchanged", "Escapes quotes and backslashes", "Escapes newlines and control characters as letter escapes", "Escapes backspace, vertical tab, and form feed as letter escapes", "Escapes the NUL byte as a hex escape", "Escapes the JavaScript line separators U+2028 and U+2029"
- **Fix:** Wiki. The full list is in [string.lua](https://github.com/Facepunch/garrysmod/blob/48bccb31365af42b231b329ad0a53e94a6846790/garrysmod/lua/includes/extensions/string.lua#L31-L56).
- **Issues:** none found

```lua
string.JavascriptSafe( "`${a}`" ) --> [[\`\$\{a\}\`]]
string.JavascriptSafe( "</script>" ) --> "</script>"
```

### string.FromColor: fractional components differ between branches
- **Page:** [string.FromColor](https://wiki.facepunch.com/gmod/string.FromColor)
- **Added:** 2026-09-18
- **Wiki:** doesn't mention fractional components
- **Actual:** they're rounded on 32-bit but truncated on x86-64.
- **Tests:** `libraries/string/FromColor.lua`: "Truncates fractional components (x86-64)", "Rounds fractional components to the nearest integer (base)"
- **Repro:** [public](https://glua.dev/?session=bb4ead5f-70cc-4871-8f2b-c12eaf8c8b6f), [x86-64](https://glua.dev/?session=2cbc56f4-5a72-446f-b025-6ce329ead6ac)
- **Fix:** Wiki. [string.lua](https://github.com/Facepunch/garrysmod/blob/48bccb31365af42b231b329ad0a53e94a6846790/garrysmod/lua/includes/extensions/string.lua#L357-L361) uses `%i`, so this is the same difference as `string.format`.
- **Issues:** none found

```lua
string.FromColor( Color( 1.9, 2.2, 3.1, 4.7 ) ) --> "1 2 3 4" on x86-64, "2 2 3 5" on 32-bit
```

### string.NiceTime: negative times aren't converted
- **Page:** [string.NiceTime](https://wiki.facepunch.com/gmod/string.NiceTime)
- **Added:** 2026-09-18
- **Wiki:** only says "Formats the supplied number (in seconds) to the highest possible time unit."
- **Actual:** negative times always stay in seconds.
- **Tests:** `libraries/string/NiceTime.lua`: "Formats negative durations as negative seconds"
- **Fix:** Wiki. [string.lua](https://github.com/Facepunch/garrysmod/blob/48bccb31365af42b231b329ad0a53e94a6846790/garrysmod/lua/includes/extensions/string.lua#L234-L237) treats every negative number as less than a minute. Callers can pass `math.abs( seconds )`.
- **Issues:** none found

```lua
string.NiceTime( -600 ) --> "-600 seconds"
```

### string.gmatch: a leading ^ isn't an anchor
- **Page:** [string.gmatch](https://wiki.facepunch.com/gmod/string.gmatch), [Patterns](https://wiki.facepunch.com/gmod/Patterns)
- **Added:** 2026-09-18
- **Wiki:** `string.gmatch` doesn't mention anchors, and Patterns says "Any pattern that you use in string.match can also be used in gmatch"
- **Actual:** a leading `^` matches a literal caret, unlike in `string.match` and `string.find`.
- **Tests:** `libraries/string/gmatch.lua`: "Treats a leading caret as a literal character rather than an anchor"
- **Fix:** Wiki. This is how Lua 5.1 works.
- **Issues:** [1751](https://github.com/Facepunch/garrysmod-issues/issues/1751) (closed, won't fix)

```lua
string.gmatch( "aaa", "^a" )() --> nil
string.gmatch( "x^a", "^a" )() --> "^a"
```

## file

### file.Size: a missing file returns 0
- **Page:** [file.Size](https://wiki.facepunch.com/gmod/file.Size)
- **Added:** 2026-12-29
- **Wiki:** "The file size in bytes, or `-1` if the file is not found."
- **Actual:** a missing file or unknown search path returns `0`, the same as an empty file. A name that the game rejects, like `?.txt` or `../hello.txt`, returns `nil`.
- **Tests:** `libraries/file/Size.lua`: "Returns 0 for a missing file", "Returns 0 when the search path is unknown", "Returns 0 for an empty file", "Returns nil for names that the game rejects"
- **Fix:** Wiki. `0` is still a number, scripts may already rely on it, and `file.Exists` can tell the cases apart.
- **Issues:** none found

```lua
file.Size( "missing.txt", "DATA" ) --> 0
```

### file.Find: most invalid paths return empty tables
- **Page:** [file.Find](https://wiki.facepunch.com/gmod/file.Find)
- **Added:** 2026-12-29
- **Wiki:** "A table of found files, or `nil` if the path is invalid."
- **Actual:** an unknown search path or missing folder returns two empty tables. Both results are `nil` when the game rejects the name itself, for example when it contains `?`, `:`, `|`, `..` or a character like `é`, or starts with `/` or `./`.
- **Tests:** `libraries/file/Find.lua`: "Returns empty tables when the search path is unknown", "Returns empty tables when the directory is missing", "Returns nil when the name contains a question mark", "Returns nil when leaving the search path", "Returns nil for names that the game rejects"
- **Fix:** Wiki. The page already says that invalid paths return `nil`, so it only needs to say which ones do.
- **Issues:** [5741](https://github.com/Facepunch/garrysmod-issues/issues/5741) (closed). A maintainer said that `nil` for `crashes/*.txt` in `BASE_PATH` is intentional

```lua
file.Find( "*", "NOT_A_PATH" ) --> {}, {}
file.Find( "missing/*", "DATA" ) --> {}, {}
file.Find( "?.txt", "DATA" ) --> nil, nil
file.Find( "../*", "DATA" ) --> nil, nil
```

### file.Read: case is ignored on Linux
- **Page:** [file.Read](https://wiki.facepunch.com/gmod/file.Read)
- **Added:** 2026-12-29
- **Wiki:** "SRCDS on Linux seems to force file/directory creation to lowercase, but will not modify read operations."
- **Actual:** reading ignores case. `HELLO.TXT` in `DATA` returns the contents of `hello.txt`, and `GAME` and `LUA` work the same way.
- **Tests:** `libraries/file/Read.lua`: "Ignores case in DATA", "Ignores case in GAME and LUA"
- **Fix:** Wiki. The read works, so only the warning is wrong.
- **Issues:** [3736](https://github.com/Facepunch/garrysmod-issues/issues/3736) (closed) made `file.Write` lowercase names, and a maintainer said it's intentional for `file.Rename` and `file.Exists`

```lua
file.Write( "hello.txt", "Hello World" )
file.Read( "HELLO.TXT", "DATA" ) --> "Hello World"
```

### file.AsyncRead: an empty file is reported as a failure
- **Page:** [file.AsyncRead](https://wiki.facepunch.com/gmod/file.AsyncRead)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention empty files
- **Actual:** an empty file that exists gives the callback `FSASYNC_ERR_FILEOPEN`, the same as a missing file.
- **Tests:** `libraries/file/AsyncRead.lua`: "Reports FSASYNC_ERR_FILEOPEN for an empty file that exists"
- **Repro:** [public](https://glua.dev/?session=6c146dc2-e559-4b37-96fd-7e63388e96b0)
- **Fix:** Game. The file exists and can be read, so it should report `FSASYNC_OK` with an empty string.
- **Issues:** [5165](https://github.com/Facepunch/garrysmod-issues/issues/5165) (closed) is about empty files returning garbage. This isn't reported

### file.AsyncRead: the callback can run before or after the function returns
- **Page:** [file.AsyncRead](https://wiki.facepunch.com/gmod/file.AsyncRead)
- **Added:** 2026-12-29
- **Wiki:** "If `true` the file will be read synchronously." It doesn't say when the callback runs.
- **Actual:** for a file that can be read, the callback runs after the function returns, even with `sync = true`. For a missing or empty file, it runs before the function returns, with or without `sync`.
- **Tests:** `libraries/file/AsyncRead.lua`: "Calls the callback after returning", "Still calls the callback after returning when sync is true", "Calls the callback before returning when the file is missing", "Calls the callback before returning for a missing or empty file, even when sync is true"
- **Fix:** Wiki. Code only breaks if it assumes an order.
- **Issues:** [7102](https://github.com/Facepunch/garrysmod-issues/issues/7102) (closed) fixed a regression where the callback never ran for missing files

### file.AsyncRead: passing nil for sync errors
- **Page:** [file.AsyncRead](https://wiki.facepunch.com/gmod/file.AsyncRead)
- **Added:** 2026-12-29
- **Wiki:** says `sync` defaults to "false"
- **Actual:** the default only applies when the argument is left out.
- **Tests:** `libraries/file/AsyncRead.lua`: "Errors when sync is explicitly nil"
- **Fix:** Wiki. The argument check is strict, but the error is clear.
- **Issues:** none found

```lua
file.AsyncRead( "hello.txt", "DATA", function() end, nil ) --> error: bad argument #4 to 'AsyncRead' (bool expected, got nil)
```

### file.AsyncRead: sync inside another read's callback freezes the server
- **Page:** [file.AsyncRead](https://wiki.facepunch.com/gmod/file.AsyncRead)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention it
- **Actual:** calling it with `sync = true` from inside another `file.AsyncRead` callback hangs the server for good, if both files exist and aren't empty.
- **Tests:** none, because it would hang the suite. In the repro, the server stops printing as soon as the inner read starts. The `sync` case in `libraries/file/AsyncRead.lua` that reads a file with contents starts from a timer to avoid it.
- **Repro:** [public](https://glua.dev/?session=581985c6-3be3-4c28-a8b4-ee8ec857f3f8)
- **Fix:** Game. A Lua call shouldn't be able to freeze the server.
- **Issues:** [5394](https://github.com/Facepunch/garrysmod-issues/issues/5394) (open). The title only mentions x86-64, but the comments say that it also freezes 32-bit, that it only happens on Linux, and why

### file.Write: contents that aren't a string or number empty the file
- **Page:** [file.Write](https://wiki.facepunch.com/gmod/file.Write)
- **Added:** 2026-12-29
- **Wiki:** doesn't say what happens with other types
- **Actual:** with `nil`, a table or a boolean, the existing contents are erased, and it still returns `true`. Forgetting `util.TableToJSON` is enough to lose the file.
- **Tests:** `libraries/file/Write.lua`: "Empties the file and returns true when the contents are nil", "Empties the file and returns true when the contents are a table or a boolean"
- **Repro:** [public](https://glua.dev/?session=57641b98-c0eb-4a11-8696-6a9e14d917ea)
- **Fix:** Game. It loses data and reports success. [file.lua](https://github.com/Facepunch/garrysmod/blob/48bccb31365af42b231b329ad0a53e94a6846790/garrysmod/lua/includes/extensions/file.lua#L19-L29) opens the file for writing before it looks at `contents`.
- **Issues:** none found

```lua
file.Write( "hello.txt", "Hello World" )
file.Write( "hello.txt", nil ) --> true
file.Read( "hello.txt", "DATA" ) --> ""
```

### file.Rename: overwrites the target and creates folders
- **Page:** [file.Rename](https://wiki.facepunch.com/gmod/file.Rename)
- **Added:** 2026-12-29
- **Wiki:** doesn't say what happens when the target exists or its folder doesn't
- **Actual:** an existing target is replaced (seen on Linux), and missing folders are created. Both return `true`.
- **Tests:** `libraries/file/Rename.lua`: "Overwrites an existing target", "Creates missing directories in the target"
- **Fix:** Wiki. Replacing the target is normal for a rename on Linux, and creating the folders is harmless.
- **Issues:** none found

### file.Delete: the name isn't lowercased
- **Page:** [file.Delete](https://wiki.facepunch.com/gmod/file.Delete)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention case
- **Actual:** `file.Write` lowercases names but `file.Delete` doesn't, so on Linux a file written as `HELLO.TXT` can only be deleted as `hello.txt`.
- **Tests:** `libraries/file/Delete.lua`: "Doesn't lowercase the file name". `libraries/file/Write.lua`: "Lowercases the file name"
- **Repro:** [public](https://glua.dev/?session=47159262-ff47-442c-99b1-fc8f5f1f156a)
- **Fix:** Game. `file.Write`, `file.Read` and `file.Rename` all ignore case in `data/`, so `file.Delete` should too.
- **Issues:** [3736](https://github.com/Facepunch/garrysmod-issues/issues/3736) (closed) made `file.Write` lowercase names to match `file.Rename`. `file.Delete` isn't reported

```lua
file.Write( "HELLO.TXT", "Hello World" )
file.Delete( "HELLO.TXT" ) --> false
file.Delete( "hello.txt" ) --> true
```

## PhysObj

### PhysObj:AlignAngles: doesn't rotate the object
- **Page:** [PhysObj:AlignAngles](https://wiki.facepunch.com/gmod/PhysObj:AlignAngles)
- **Added:** 2026-12-29
- **Wiki:** "Rotates the object so that it's angles are aligned to the ones inputted."
- **Actual:** it only returns the object's angles turned by the difference between `from` and `to`. The object doesn't move.
- **Tests:** `classes/physobj/AlignAngles.lua`: "Doesn't rotate the object", "Returns the object's angles turned by the difference between the given angles"
- **Fix:** Wiki. The function works, but the description is wrong.
- **Issues:** none found

```lua
physObj:SetAngles( Angle( 0, 30, 0 ) )
physObj:AlignAngles( Angle( 0, 10, 0 ), Angle( 0, 50, 0 ) ) --> about Angle( 0, 70, 0 )
physObj:GetAngles() --> about Angle( 0, 30, 0 )
```

### PhysObj:GetAABB, PhysObj:GetVolume, PhysObj:GetSurfaceArea: generated boxes don't return nil
- **Page:** [PhysObj:GetAABB](https://wiki.facepunch.com/gmod/PhysObj:GetAABB), [PhysObj:GetVolume](https://wiki.facepunch.com/gmod/PhysObj:GetVolume), [PhysObj:GetSurfaceArea](https://wiki.facepunch.com/gmod/PhysObj:GetSurfaceArea)
- **Added:** 2026-12-29
- **Wiki:** `PhysObj:GetVolume` says "The volume or `nil` if the PhysObj is a generated sphere or box.", and `PhysObj:GetSurfaceArea` says the same about the surface area. `PhysObj:GetAABB` says "`nil` for runtime generated physics object."
- **Actual:** only spheres return `nil`. Boxes from `Entity:PhysicsInitBox` and shapes from `Entity:PhysicsInitMultiConvex` return real values.
- **Tests:** `classes/physobj/GetAABB.lua`: "Returns the corners of a box", "Returns nil for a sphere". `classes/physobj/GetVolume.lua`: "Returns the volume of a box", "Returns nil for a sphere". `classes/physobj/GetSurfaceArea.lua`: "Returns the surface area of a box", "Returns nil for a sphere". For multiple convexes: `classes/physobj/GetAABB.lua`: "Covers every part of an object with multiple convexes", `classes/physobj/GetVolume.lua`: "Adds up the volume of every convex", `classes/physobj/GetSurfaceArea.lua`: "Adds up the surface area of every convex"
- **Fix:** Wiki. The functions work for boxes, but the pages say they don't. The `nil` for spheres won't be fixed.
- **Issues:** [6080](https://github.com/Facepunch/garrysmod-issues/issues/6080) (open, marked won't fix) covers spheres and asks for the wiki to mention them

### PhysObj:GetEnergy: the example errors
- **Page:** [PhysObj:GetEnergy](https://wiki.facepunch.com/gmod/PhysObj:GetEnergy)
- **Added:** 2026-12-29
- **Wiki:** "local linear_kenergy = 0.5 * phys:GetMass() * phys:GetVelocity() ^ 2"
- **Actual:** a Vector can't be raised to a power, so the example errors on that line. The line for the rotation has the same problem, and it also needs the spin in radians and the inertia converted from meters to source units.
- **Tests:** none for the example. `classes/physobj/GetEnergy.lua`: "Returns half of the mass times the speed squared" and "Includes the rotational energy" show the right formula
- **Repro:** [public](https://glua.dev/?session=850df6af-38d1-459c-95f3-9dafc1df47a5)
- **Fix:** Wiki. Only the example is wrong. The snippet has a version that matches the game.
- **Issues:** none found

```lua
physObj:GetVelocity() ^ 2 --> error: attempt to perform arithmetic on a userdata value

local spin = physObj:GetAngleVelocity() * math.pi / 180
local unitsPerMeter = 1 / 0.0254
local linearEnergy = 0.5 * physObj:GetMass() * physObj:GetVelocity():LengthSqr()
local rotationalEnergy = 0.5 * physObj:GetInertia():Dot( spin * spin ) * unitsPerMeter ^ 2
```

### PhysObj:GetEnergy: ignores most velocity changes until the next tick
- **Page:** [PhysObj:GetEnergy](https://wiki.facepunch.com/gmod/PhysObj:GetEnergy)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention it
- **Actual:** changes from `PhysObj:SetVelocity`, `PhysObj:AddVelocity`, `PhysObj:ApplyForceCenter` and `PhysObj:SetAngleVelocity` aren't counted until the next tick. A velocity from `PhysObj:SetVelocityInstantaneous` is counted right away.
- **Tests:** `classes/physobj/GetEnergy.lua`: "Ignores a velocity from SetVelocity until the next tick", "Ignores other velocity changes until the next tick", "Returns half of the mass times the speed squared"
- **Fix:** Wiki. The physics engine applies these changes on the next tick.
- **Issues:** none found

### PhysObj:SetDragCoefficient: negative values don't speed the object up
- **Page:** [PhysObj:SetDragCoefficient](https://wiki.facepunch.com/gmod/PhysObj:SetDragCoefficient)
- **Added:** 2026-12-29
- **Wiki:** "It can be positive or negative."
- **Actual:** a negative coefficient never speeds the object up. Without spin, it has the same effect as `0`.
- **Tests:** `classes/physobj/SetDragCoefficient.lua`: "Doesn't speed the object up with a negative coefficient", "Doesn't slow the object down with a coefficient of 0"
- **Fix:** Wiki. Negative drag wouldn't make sense.
- **Issues:** none found

### PhysObj:SetDragCoefficient: 0 doesn't stop the drag on a spinning object on 32-bit
- **Page:** [PhysObj:SetDragCoefficient](https://wiki.facepunch.com/gmod/PhysObj:SetDragCoefficient)
- **Added:** 2026-12-30
- **Wiki:** doesn't mention spin
- **Actual:** on 32-bit, an object moving at `1000` with a spin of `1000` slows to `907` after 0.3 seconds with a coefficient of `0`. On x86-64, it stays at `1000`. Setting `PhysObj:SetAngleDragCoefficient` to `0` as well turns drag off, which avoids it.
- **Tests:** `classes/physobj/SetDragCoefficient.lua`: "Slows a spinning object down even with a coefficient of 0 (base)", "Doesn't slow a spinning object down with a coefficient of 0 (x86-64)"
- **Repro:** [public](https://glua.dev/?session=0e27f5d7-bb5f-49b3-8c37-36ccbef84bf3), [x86-64](https://glua.dev/?session=34be9a9b-b6fe-483a-b9cc-7c9c717568ce)
- **Fix:** Game. A coefficient of `0` should mean no drag, and x86-64 already behaves that way.
- **Issues:** none found

### PhysObj:SetAngleDragCoefficient: the amount is ignored on 32-bit
- **Page:** [PhysObj:SetAngleDragCoefficient](https://wiki.facepunch.com/gmod/PhysObj:SetAngleDragCoefficient)
- **Added:** 2026-12-29
- **Wiki:** "The bigger this value is, the slower the angles will change."
- **Actual:** true on x86-64. On 32-bit, a spin of `1000` drops to about `755` after 0.3 seconds whether the coefficient is `1000`, `0` or `-5`. A `0` only matters if `PhysObj:SetDragCoefficient` is `0` too, because that turns drag off.
- **Tests:** `classes/physobj/SetAngleDragCoefficient.lua`: "Ignores a very high coefficient (base)", "Slows the object down even with a coefficient of 0 (base)", "Slows the object down even with a negative coefficient (base)", "Stops the object with a very high coefficient (x86-64)", "Turns drag off once both coefficients are 0"
- **Repro:** [public](https://glua.dev/?session=dea7c872-1ece-4dc6-9a2e-cce19372ab6d), [x86-64](https://glua.dev/?session=e8c298a6-f33a-44f0-9299-6454a7e7e66c)
- **Fix:** Game. The amount should matter, and x86-64 already behaves correctly.
- **Issues:** none found

### PhysObj:SetDamping: does nothing while gravity is disabled
- **Page:** [PhysObj:SetDamping](https://wiki.facepunch.com/gmod/PhysObj:SetDamping)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention gravity
- **Actual:** damping has no effect on an object after `PhysObj:EnableGravity( false )`.
- **Tests:** `classes/physobj/SetDamping.lua`: "Does nothing to a moving object when gravity is disabled", "Slows a moving object down when gravity is enabled"
- **Repro:** [public](https://glua.dev/?session=aa885c81-2bb6-4a23-a8a6-4086abccefea)
- **Fix:** Game. Damping shouldn't depend on gravity.
- **Issues:** none found

### PhysObj:SetContents: can crash the server without RecheckCollisionFilter
- **Page:** [PhysObj:SetContents](https://wiki.facepunch.com/gmod/PhysObj:SetContents)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention `PhysObj:RecheckCollisionFilter`
- **Actual:** without calling it right after `PhysObj:SetContents`, the server can crash when the object hits something it was already close to.
- **Tests:** none for the crash, because it would stop the suite. The repro crashes the server by changing the contents of a box that is falling onto another one. `classes/physobj/RecheckCollisionFilter.lua`: "Applies new contents to an object that is already falling towards another" is the same setup with the recheck.
- **Repro:** [public](https://glua.dev/?session=028fa97d-1692-4d35-a59d-56f800ec9db9)
- **Fix:** Game. A Lua call shouldn't be able to crash the server.
- **Issues:** [5049](https://github.com/Facepunch/garrysmod-issues/issues/5049) (open) is about bullets hitting the object. The crash isn't reported

### PhysObj:ApplyForceOffset, PhysObj:CalculateForceOffset, PhysObj:CalculateVelocityOffset: use the position from the previous tick
- **Page:** [PhysObj:ApplyForceOffset](https://wiki.facepunch.com/gmod/PhysObj:ApplyForceOffset), [PhysObj:CalculateForceOffset](https://wiki.facepunch.com/gmod/PhysObj:CalculateForceOffset), [PhysObj:CalculateVelocityOffset](https://wiki.facepunch.com/gmod/PhysObj:CalculateVelocityOffset)
- **Added:** 2026-12-29
- **Wiki:** none of the pages mention it
- **Actual:** a moving object spins even when `PhysObj:ApplyForceOffset` pushes it exactly at its center of mass. The other two return a spin for the same push.
- **Tests:** `classes/physobj/ApplyForceOffset.lua`: "Spins a moving object when applied at its center of mass". `classes/physobj/CalculateForceOffset.lua`: "Treats a moving object as if it was still at its position from the previous tick". `classes/physobj/CalculateVelocityOffset.lua`: "Returns a spin at the center of mass of a moving object"
- **Repro:** [public](https://glua.dev/?session=cbcc0b05-d126-4bba-bbb5-04e8a77d7b65)
- **Fix:** Game. The force should be applied relative to where the object is now. The report is labeled as a physics engine problem, so it may not get fixed.
- **Issues:** [5159](https://github.com/Facepunch/garrysmod-issues/issues/5159) (open) describes it for objects that are already spinning

### PhysObj:SetVelocity: the speed is limited
- **Page:** [PhysObj:SetVelocity](https://wiki.facepunch.com/gmod/PhysObj:SetVelocity)
- **Added:** 2026-12-29
- **Wiki:** the page doesn't mention a limit
- **Actual:** the total speed is limited to `MaxVelocity` from `physenv.GetPerformanceSettings`.
- **Tests:** `classes/physobj/SetVelocity.lua`: "Limits the total speed to the MaxVelocity performance setting"
- **Fix:** Wiki. The limit is intentional, and `Structures/PhysEnvPerformanceSettings` already documents it.
- **Issues:** [5295](https://github.com/Facepunch/garrysmod-issues/issues/5295) (closed, intentional)

```lua
physObj:SetVelocity( Vector( 1000000, 1000000, 0 ) )
physObj:GetVelocity():Length() --> about physenv.GetPerformanceSettings().MaxVelocity
```

### PhysObj:EnableMotion: disabling motion discards the velocity
- **Page:** [PhysObj:EnableMotion](https://wiki.facepunch.com/gmod/PhysObj:EnableMotion)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention the velocity
- **Actual:** enabling motion again doesn't bring the velocity back.
- **Tests:** `classes/physobj/EnableMotion.lua`: "Discards the velocity when disabled"
- **Fix:** Wiki. Stopping a frozen object is reasonable.
- **Issues:** none found

```lua
physObj:SetVelocity( Vector( 10, 20, 30 ) )
physObj:EnableMotion( false )
physObj:EnableMotion( true )
physObj:GetVelocity() --> Vector( 0, 0, 0 )
```

### PhysObj:SetMaterial: unknown materials are ignored
- **Page:** [PhysObj:SetMaterial](https://wiki.facepunch.com/gmod/PhysObj:SetMaterial)
- **Added:** 2026-12-29
- **Wiki:** doesn't say what happens when the material doesn't exist
- **Actual:** the object keeps its current material, and there's no error.
- **Tests:** `classes/physobj/SetMaterial.lua`: "Keeps the current material when the name doesn't exist"
- **Fix:** Wiki. Ignoring a bad name is reasonable.
- **Issues:** none found

```lua
physObj:SetMaterial( "metal" )
physObj:SetMaterial( "not_a_material" )
physObj:GetMaterial() --> "metal"
```

### PhysObj:UpdateShadow: only works on physics shadows
- **Page:** [PhysObj:UpdateShadow](https://wiki.facepunch.com/gmod/PhysObj:UpdateShadow)
- **Added:** 2026-12-29
- **Wiki:** "This is the ideal function to move a physics shadow", which doesn't say that it's the only thing it moves
- **Actual:** it does nothing to an object that isn't a physics shadow.
- **Tests:** `classes/physobj/UpdateShadow.lua`: "Does nothing to an object that isn't a shadow", "Moves a physics shadow right away when the time is 0"
- **Fix:** Wiki. It's only meant for shadows.
- **Issues:** none found

### PhysObj: comparing with a destroyed object errors
- **Page:** [PhysObj](https://wiki.facepunch.com/gmod/PhysObj)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention it
- **Actual:** `==` and `~=` between two physics objects error with `Tried to use a NULL physics object!` when either one has been destroyed.
- **Tests:** `classes/physobj/__eq.lua`: "Errors when either physics object has been destroyed"
- **Fix:** Wiki. Methods like `PhysObj:GetMass` error on a destroyed object too, so this is consistent. `PhysObj:IsValid` works, so check that first.
- **Issues:** none found

## Damage

### util.BlastDamage: damageType is ignored on older builds
- **Page:** [util.BlastDamage](https://wiki.facepunch.com/gmod/util.BlastDamage)
- **Added:** 2026-12-29
- **Wiki:** "This was recently added in version (2026.11.02). It might only be available on the Dev Branch right now."
- **Actual:** `public` and `prerelease` still ignored it on version 261203 and always dealt `DMG_BLAST`. It works on `dev` and `x86-64` from version 261211.
- **Tests:** `libraries/util/BlastDamage.lua`: "Ignores the given damage type (before 2026.12.11)", "Deals the given damage type"
- **Repro:** [public](https://glua.dev/?session=fa32901a-300f-46a2-94ad-31ddc96c2956), [x86-64](https://glua.dev/?session=af8dbb09-70d0-4570-97ea-f4549ab71805)
- **Fix:** Wiki. The page suggests that version 2026.11.02 is enough, but `public` and `prerelease` are newer than that and still don't have it. Version 261211 is the oldest one it was seen in.
- **Issues:** none found

### util.BlastDamage: distance to the inflictor is measured differently
- **Page:** [util.BlastDamage](https://wiki.facepunch.com/gmod/util.BlastDamage)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention how distance is measured
- **Actual:** the distance is measured from 1 unit above the origin to where the blast reaches the entity's surface. For the inflictor, it's measured to `Entity:BodyTarget` instead, so they can take less damage than expected. That's the eyes of a player and the center of a prop.
- **Tests:** `libraries/util/BlastDamage.lua`: "Hurts the inflictor based on the distance from 1 unit above the origin to their eyes", "Hurts a prop that is the inflictor based on the distance to its center", "Hurts an NPC that is the inflictor based on the distance to its body target"
- **Fix:** Wiki. Changing it would change how much damage existing weapons do.
- **Issues:** none found

### Entity:GetVelocity: doesn't include base velocity
- **Page:** [Entity:GetVelocity](https://wiki.facepunch.com/gmod/Entity:GetVelocity)
- **Added:** 2026-12-29
- **Wiki:** "This returns the total velocity of the entity and is equal to local velocity + base velocity."
- **Actual:** right after `Entity:SetVelocity( Vector( 100, 0, 0 ) )` on a player, it returns `0 0 0` while `Entity:GetBaseVelocity` returns `100 0 0`.
- **Tests:** `classes/entity/SetVelocity.lua`: "Does not change a player's velocity until they next move"
- **Fix:** Wiki. The function works, but the description is wrong.
- **Issues:** none found

### Entity:SetVelocity: only the last call in a tick counts
- **Page:** [Entity:SetVelocity](https://wiki.facepunch.com/gmod/Entity:SetVelocity)
- **Added:** 2026-12-29
- **Wiki:** "If applied to a player, this will actually **ADD** velocity, not set it."
- **Actual:** the push is added to the entity's velocity when it next moves. A second call in the same tick replaces the first one instead of adding to it. This isn't only true for players: an entity with `MOVETYPE_FLY` does the same.
- **Tests:** `classes/entity/SetVelocity.lua`: "Replaces an earlier call from the same tick instead of adding to it", "Replaces an earlier call from the same tick on a flying entity too", "Adds to the velocity a player already has"
- **Fix:** Wiki. It sets the base velocity, as the page's own note says.
- **Issues:** [5155](https://github.com/Facepunch/garrysmod-issues/issues/5155) (open) is someone confused by `SetVelocity` adding instead of setting

### Entity:DispatchTraceAttack: dir doesn't default to HitNormal
- **Page:** [Entity:DispatchTraceAttack](https://wiki.facepunch.com/gmod/Entity:DispatchTraceAttack)
- **Added:** 2026-12-29
- **Wiki:** says `dir` defaults to "traceRes.HitNormal"
- **Actual:** it defaults to the direction from `StartPos` to `HitPos`.
- **Tests:** `hooks/entity/OnTraceAttack.lua`: "Gets the direction from the trace's positions when none is given"
- **Fix:** Wiki. Only the default on the page is wrong.
- **Issues:** none found

### Entity:TakeDamageInfo: jeep drivers can be hurt directly
- **Page:** [Entity:TakeDamageInfo](https://wiki.facepunch.com/gmod/Entity:TakeDamageInfo)
- **Added:** 2026-12-29
- **Wiki:** "This function does not seem to do any damage if you apply it to a player who is driving a prop_vehicle_jeep or prop_vehicle_jeep_old vehicle."
- **Actual:** `DMG_VEHICLE` hurts them. The other types tested don't: `DMG_GENERIC`, `DMG_CRUSH`, `DMG_BULLET`, `DMG_BLAST`, `DMG_ENERGYBEAM` and `DMG_DIRECT`.
- **Tests:** `classes/entity/TakeDamageInfo.lua`: "Only hurts the driver of a jeep with DMG_VEHICLE"
- **Fix:** Wiki. Vehicles only let some damage types through on purpose.
- **Issues:** [3617](https://github.com/Facepunch/garrysmod-issues/issues/3617) (closed, intentional)

### Entity:TakeDamage: fractions are saved up on players and NPCs, but dropped on props
- **Page:** [Entity:TakeDamage](https://wiki.facepunch.com/gmod/Entity:TakeDamage)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention fractions
- **Actual:** two hits of `0.5` take 1 health from a player or NPC, and players keep a saved fraction after respawning. Props lose the fraction of every hit, so `1.5` and then `0.5` only take 1 health.
- **Tests:** `classes/entity/TakeDamage.lua`: "Saves up fractions of damage on players until they add up to a whole point", "Keeps a player's saved fractions of damage after they respawn", "Saves up fractions of damage on NPCs until they add up to a whole point", "Drops fractions of damage on props"
- **Fix:** Wiki. Health is a whole number, so fractions have to be handled somehow. Keeping one through a respawn looks unintended, but it's never worth more than 1 health.
- **Issues:** none found

### Entity:TakeDamage: props can't be hurt in the tick they spawn
- **Page:** [Entity:TakeDamage](https://wiki.facepunch.com/gmod/Entity:TakeDamage)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention it
- **Actual:** a crate with 30 health survives 500 damage in the tick it spawned.
- **Tests:** `classes/entity/TakeDamage.lua`: "Does not hurt a prop in the tick it spawned"
- **Fix:** Wiki. It only affects the first tick. Waiting a tick avoids it, but `timer.Simple( 0 )` can still run in the same tick.
- **Issues:** none found

### Enums/DMG: DMG_DIRECT and DMG_PARALYZE don't bypass armor
- **Page:** [Enums/DMG](https://wiki.facepunch.com/gmod/Enums/DMG)
- **Added:** 2026-12-29
- **Wiki:** `DMG_DIRECT` is "Direct damage to the entity that does not go through any damage value modifications", and `DMG_PARALYZE` is "Same as DMG_POISON"
- **Actual:** armor absorbs 80% of both by default. It ignores `DMG_POISON` completely.
- **Tests:** `hooks/gm/HandlePlayerArmorReduction.lua`: "Does not ignore armor for DMG_DIRECT or DMG_PARALYZE by default", "Ignores armor for fall, drown, poison and radiation damage by default"
- **Fix:** Wiki. [player.lua](https://github.com/Facepunch/garrysmod/blob/48bccb31365af42b231b329ad0a53e94a6846790/garrysmod/gamemodes/base/gamemode/player.lua#L822-L825) lists the types that ignore armor, and these two aren't on it.
- **Issues:** none found

### CTakeDamageInfo:SetDamageForce: some damage types don't push props
- **Page:** [CTakeDamageInfo:SetDamageForce](https://wiki.facepunch.com/gmod/CTakeDamageInfo:SetDamageForce)
- **Added:** 2026-12-29
- **Wiki:** "This function only affects entities using the VPHYSICS movetype." It doesn't mention damage types.
- **Actual:** props aren't pushed by the default `DMG_GENERIC`, or by types like `DMG_CRUSH` and `DMG_BURN`. The test has the full list. Adding any of these types to one that normally pushes also stops the push, except `DMG_GENERIC`, which is `0`.
- **Tests:** `classes/ctakedamageinfo/SetDamageType.lua`: "Decides whether the damage force pushes a prop", "Stops the damage force when a type without force is added to one with it". `classes/ctakedamageinfo/SetDamageForce.lua`: "Does not push a prop when no damage type is set"
- **Fix:** Wiki. Changing which types push would change how existing weapons behave.
- **Issues:** none found

### GM:ScalePlayerDamage: isn't tied to bullet damage
- **Page:** [GM:ScalePlayerDamage](https://wiki.facepunch.com/gmod/GM:ScalePlayerDamage)
- **Added:** 2026-12-29
- **Wiki:** "This is called only for bullet damage a player receives"
- **Actual:** it runs for any damage dealt through a trace attack. That includes any damage type from `Entity:DispatchTraceAttack`, and explosions from `util.BlastDamage` unless the player is the inflictor. It doesn't run for `DMG_BULLET` from `Entity:TakeDamageInfo`.
- **Tests:** `hooks/gm/ScalePlayerDamage.lua`: "Runs for explosions", "Does not run for explosions when the player is the inflictor", "Runs for trace attacks that aren't bullets", "Does not run for bullet damage from TakeDamageInfo"
- **Fix:** Wiki. It runs for trace attacks, and changing that was turned down.
- **Issues:** [3704](https://github.com/Facepunch/garrysmod-issues/issues/3704) (closed, won't fix)

### GM:ScalePlayerDamage, GM:ScaleNPCDamage: hook order and returning false
- **Page:** [GM:ScalePlayerDamage](https://wiki.facepunch.com/gmod/GM:ScalePlayerDamage), [GM:ScaleNPCDamage](https://wiki.facepunch.com/gmod/GM:ScaleNPCDamage)
- **Added:** 2026-12-29
- **Wiki:** neither page mentions the order or what `false` does
- **Actual:** both run before `GM:EntityTakeDamage`. Returning `false` skips the gamemode's own scaling, such as double damage to the head.
- **Tests:** `hooks/gm/ScalePlayerDamage.lua` and `hooks/gm/ScaleNPCDamage.lua`: "Runs before EntityTakeDamage", "Skips the default scaling when a hook returns false"
- **Fix:** Wiki. Both are useful, and the pages just leave them out. The default scaling is in [player.lua](https://github.com/Facepunch/garrysmod/blob/48bccb31365af42b231b329ad0a53e94a6846790/garrysmod/gamemodes/base/gamemode/player.lua#L476-L496) and [npc.lua](https://github.com/Facepunch/garrysmod/blob/48bccb31365af42b231b329ad0a53e94a6846790/garrysmod/gamemodes/base/gamemode/npc.lua#L159-L179).
- **Issues:** none found

### GM:ScaleNPCDamage: returning true doesn't block the damage
- **Page:** [GM:ScaleNPCDamage](https://wiki.facepunch.com/gmod/GM:ScaleNPCDamage)
- **Added:** 2026-12-29
- **Wiki:** doesn't list a return value. `GM:ScalePlayerDamage` does block damage on `true`, so it's easy to expect the same here.
- **Actual:** the NPC still takes the damage.
- **Tests:** `hooks/gm/ScaleNPCDamage.lua`: "Does not block the damage when it returns true". `hooks/gm/ScalePlayerDamage.lua`: "Blocks the damage and the other damage hooks when it returns true"
- **Fix:** Wiki. The page never promised a return value. Matching `GM:ScalePlayerDamage` would be a feature request.
- **Issues:** none found

### GM:PlayerHurt: damageTaken is from before armor
- **Page:** [GM:PlayerHurt](https://wiki.facepunch.com/gmod/GM:PlayerHurt)
- **Added:** 2026-12-29
- **Wiki:** only says "Damage Taken"
- **Actual:** a player with 100 armor who takes 50 damage loses 10 health, but `damageTaken` is `50`.
- **Tests:** `hooks/gm/PlayerHurt.lua`: "Reports the damage from before armor absorbed any"
- **Fix:** Wiki. Changing it could break gamemodes that use the value.
- **Issues:** none found

### GM:PlayerHurt: doesn't run without an attacker
- **Page:** [GM:PlayerHurt](https://wiki.facepunch.com/gmod/GM:PlayerHurt)
- **Added:** 2026-12-29
- **Wiki:** "Called when a player gets hurt."
- **Actual:** it doesn't run for a `CTakeDamageInfo` without an attacker, even though the player loses health. `Entity:TakeDamage` without an attacker does run it, because the world becomes the attacker.
- **Tests:** `hooks/gm/PlayerHurt.lua`: "Does not run when a player is hurt without an attacker"
- **Repro:** [public](https://glua.dev/?session=52240e2b-f2f1-4af5-aa3b-a655e68923fd)
- **Fix:** Game. A player who loses health was hurt, with or without an attacker.
- **Issues:** none found

### GM:PlayerHurt: doesn't run for less than a point of health
- **Page:** [GM:PlayerHurt](https://wiki.facepunch.com/gmod/GM:PlayerHurt)
- **Added:** 2026-12-29
- **Wiki:** "Called when a player gets hurt."
- **Actual:** a hit of `0.5` doesn't run it. The second one does, because that's when the player loses a whole point of health.
- **Tests:** `hooks/gm/PlayerHurt.lua`: "Does not run until the player has lost a whole point of health"
- **Fix:** Wiki. The player's health doesn't change until then.
- **Issues:** none found

### GM:PostEntityTakeDamage: the damage is from before armor
- **Page:** [GM:PostEntityTakeDamage](https://wiki.facepunch.com/gmod/GM:PostEntityTakeDamage)
- **Added:** 2026-12-29
- **Wiki:** only describes `dmginfo` as "Detailed information about the damage event."
- **Actual:** a player with 100 armor who takes 50 damage loses 10 health, but `dmginfo:GetDamage()` returns `50`.
- **Tests:** `hooks/gm/PostEntityTakeDamage.lua`: "Reports the damage from before armor absorbed any"
- **Fix:** Wiki. Changing it could break gamemodes that use the value.
- **Issues:** none found

### GM:PostEntityTakeDamage: wasDamageTaken is false for a player hurt without an attacker
- **Page:** [GM:PostEntityTakeDamage](https://wiki.facepunch.com/gmod/GM:PostEntityTakeDamage)
- **Added:** 2026-12-29
- **Wiki:** "Whether the entity actually took the damage."
- **Actual:** it's `false` when a player is hurt by a `CTakeDamageInfo` without an attacker, even though they lose health.
- **Tests:** `hooks/gm/PostEntityTakeDamage.lua`: "Says no damage was taken when a player is hurt without an attacker"
- **Repro:** [public](https://glua.dev/?session=62ce0174-22cb-45b3-ab3e-e2c8583053a0)
- **Fix:** Game. The player did take the damage.
- **Issues:** none found

### GM:PostEntityTakeDamage: wasDamageTaken is true for props that can't break
- **Page:** [GM:PostEntityTakeDamage](https://wiki.facepunch.com/gmod/GM:PostEntityTakeDamage)
- **Added:** 2026-12-29
- **Wiki:** "Whether the entity actually took the damage."
- **Actual:** it's `true` for a prop without health, like an oil drum, even though nothing about it changes.
- **Tests:** `hooks/gm/PostEntityTakeDamage.lua`: "Says damage was taken by props that can't break"
- **Fix:** Wiki. The prop accepts the damage and just has no health to lose.
- **Issues:** none found

## Entity bones and parenting

### Entity:GetBonePosition, Entity:GetBoneMatrix, Entity:GetAttachment: positions are cached for 0.1 seconds on the server
- **Page:** [Entity:GetBonePosition](https://wiki.facepunch.com/gmod/Entity:GetBonePosition), [Entity:GetBoneMatrix](https://wiki.facepunch.com/gmod/Entity:GetBoneMatrix), [Entity:GetAttachment](https://wiki.facepunch.com/gmod/Entity:GetAttachment)
- **Added:** 2026-12-29
- **Wiki:** "This function returns the bone position from the last tick", and "You can fix this by using the bone's matrix instead". `Entity:GetBoneMatrix` only says "Some entities don't update animation every frame such as prop_physics and won't have accurate bone matrix."
- **Actual:** on `public` and `prerelease` (version 261203), all three can keep returning the old position for up to 0.1 seconds after the entity moves, and the matrix is just as old. This happens once something has read the bones, including a `util.TraceLine` that hit the entity. Some entities, like a `prop_dynamic` with a player model, are already cached when they spawn. `util.TraceLine` can also miss the entity until the bones update. From version 261211 (`dev` and `x86-64`), they update immediately when the entity moves, rotates, or has its parent moved.
- **Tests:** `classes/entity/GetBonePosition.lua`: "Returns the old position for 0.1 seconds after the entity moves (before 2026.12.11)", "Returns the new position in the tick the entity moves (since 2026.12.11)", "Lets line traces miss an entity that just moved (before 2026.12.11)", "Lets line traces hit an entity that just moved (since 2026.12.11)". The same file has pairs for rotating, for the parent moving and for bones that nothing has read yet. `classes/entity/GetBoneMatrix.lua` and `classes/entity/GetAttachment.lua` have the pair for moving
- **Repro:** [public](https://glua.dev/?session=ea67afec-de2a-41e8-847b-7ca36422824a), [x86-64](https://glua.dev/?session=75811f7b-fc11-41df-b178-93ac6785a45f)
- **Fix:** Wiki. The game is already fixed on `dev` and `x86-64`. The page needs a note until that reaches `public`, and it should say that using the matrix doesn't help on the server.
- **Issues:** [4142](https://github.com/Facepunch/garrysmod-issues/issues/4142) (open) is about line traces missing moving entities because of these old positions. [3507](https://github.com/Facepunch/garrysmod-issues/issues/3507) (closed, intentional) is about `prop_physics` bones updating late

### Entity:ManipulateBonePosition, Entity:ManipulateBoneAngles, Entity:ManipulateBoneScale: bones move up to 0.1 seconds later on the server
- **Page:** [Entity:ManipulateBonePosition](https://wiki.facepunch.com/gmod/Entity:ManipulateBonePosition), [Entity:ManipulateBoneAngles](https://wiki.facepunch.com/gmod/Entity:ManipulateBoneAngles), [Entity:ManipulateBoneScale](https://wiki.facepunch.com/gmod/Entity:ManipulateBoneScale)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention a delay
- **Actual:** `Entity:GetBonePosition`, `Entity:GetBoneMatrix` and `Entity:GetAttachment` keep returning the original position until the cached bones are 0.1 seconds old. This happens on every branch. Changing the model scale or sequence has the same delay.
- **Tests:** `classes/entity/ManipulateBonePosition.lua`: "Does not move the bone until its position is recalculated 0.1 seconds later", `classes/entity/ManipulateBoneAngles.lua`: "Does not rotate the bone until its position is recalculated 0.1 seconds later", `classes/entity/ManipulateBoneScale.lua`: "Does not scale the bone until its position is recalculated 0.1 seconds later". `classes/entity/GetBonePosition.lua`: "Returns the old position for 0.1 seconds after the model scale changes", "Returns the old position for 0.1 seconds after the sequence changes"
- **Repro:** [public](https://glua.dev/?session=1c26a188-f338-4ce7-b1d5-40b507c039b9)
- **Fix:** Game. From version 261211, bones follow movement right away, and they should follow this too.
- **Issues:** none found

### Entity:ManipulateBonePosition, Entity:ManipulateBoneScale: long vectors are shortened
- **Page:** [Entity:ManipulateBonePosition](https://wiki.facepunch.com/gmod/Entity:ManipulateBonePosition), [Entity:ManipulateBoneScale](https://wiki.facepunch.com/gmod/Entity:ManipulateBoneScale)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention a limit
- **Actual:** positions are shortened to a length of 128, and scales to a length of 512. The whole vector is scaled down, so `Vector( 10, 0, -300 )` also loses most of its `x`.
- **Tests:** `classes/entity/ManipulateBonePosition.lua`: "Shortens offsets to a length of 128", `classes/entity/ManipulateBoneScale.lua`: "Shortens scales to a length of 512"
- **Fix:** Wiki. The limits are round numbers, so they look deliberate.
- **Issues:** none found

### Entity:BoneLength: returns 0 for bones attached to the root bone
- **Page:** [Entity:BoneLength](https://wiki.facepunch.com/gmod/Entity:BoneLength)
- **Added:** 2026-12-29
- **Wiki:** "Returns the length between given bone's position and the position of given bone's parent."
- **Actual:** it returns 0 for every bone whose parent is bone 0. On Kleiner's player model, the first spine bone is 4.48 units from the pelvis but has a length of 0. The page's example prints 0 for this reason.
- **Tests:** `classes/entity/BoneLength.lua`: "Returns 0 for bones attached to the root bone, even though they are apart"
- **Fix:** Wiki. A maintainer said that they can't change what it returns, because that would break everything that uses it. They didn't comment on this case directly.
- **Issues:** [4563](https://github.com/Facepunch/garrysmod-issues/issues/4563) (closed). One reply describes this exact problem

### Entity:GetBoneSurfaceProp: a missing bone returns the number 0
- **Page:** [Entity:GetBoneSurfaceProp](https://wiki.facepunch.com/gmod/Entity:GetBoneSurfaceProp)
- **Added:** 2026-12-29
- **Wiki:** "or an empty string on failure"
- **Actual:** a bone that doesn't exist returns the number `0`. An empty string is only returned by entities without a model, and by the world and brush entities.
- **Tests:** `classes/entity/GetBoneSurfaceProp.lua`: "Returns the number 0 for a bone that doesn't exist", "Returns an empty string for an entity without a model", "Returns an empty string for the world"
- **Repro:** [public](https://glua.dev/?session=396e932d-ebbd-4250-b8dd-4fc53a2eb3f1)
- **Fix:** Game. A function that returns a string shouldn't return a number when it fails.
- **Issues:** none found

### Entity:TranslatePhysBoneToBone: wrong results for ordinary props and for numbers past the end
- **Page:** [Entity:TranslatePhysBoneToBone](https://wiki.facepunch.com/gmod/Entity:TranslatePhysBoneToBone)
- **Added:** 2026-12-29
- **Wiki:** "The boneID of the bone the PhysObj is attached to."
- **Actual:** physics object 0 returns `-1` on models with a single physics object, like an oil drum or `models/buggy.mdl`, even though `Entity:TranslateBoneToPhysBone( 0 )` returns `0`. Models made with several physics objects return the right bone, even if the entity only creates one, like a `prop_physics` with `models/headcrabclassic.mdl`. Numbers past the model's last physics object return `0` up to 31, which looks like a real bone, and `-1` from 32 on.
- **Tests:** `classes/entity/TranslatePhysBoneToBone.lua`: "Returns -1 for a prop with one physics object", "Returns the bone for a model made with several physics objects, even if the entity only has one", "Returns 0 for physics objects past the model's last one, and -1 from 32 on"
- **Repro:** [public](https://glua.dev/?session=341123db-b38c-4290-b5b1-3e31fa52eb5a)
- **Fix:** Game. Both results are wrong: physics object 0 has a bone, and a number past the end doesn't.
- **Issues:** [4364](https://github.com/Facepunch/garrysmod-issues/issues/4364) (closed) fixed it returning `0` for NPC ragdolls. This isn't reported

### Entity:GetManipulateBonePosition, Entity:GetManipulateBoneAngles, Entity:GetManipulateBoneScale, Entity:GetManipulateBoneJiggle: arguments aren't checked at first
- **Page:** [Entity:GetManipulateBonePosition](https://wiki.facepunch.com/gmod/Entity:GetManipulateBonePosition), [Entity:GetManipulateBoneAngles](https://wiki.facepunch.com/gmod/Entity:GetManipulateBoneAngles), [Entity:GetManipulateBoneScale](https://wiki.facepunch.com/gmod/Entity:GetManipulateBoneScale), [Entity:GetManipulateBoneJiggle](https://wiki.facepunch.com/gmod/Entity:GetManipulateBoneJiggle)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention it
- **Actual:** a missing or `nil` bone, such as a failed `Entity:LookupBone`, returns the default value until any bone on the entity is manipulated. After that, the same call errors.
- **Tests:** `classes/entity/GetManipulateBonePosition.lua`: "Ignores a missing argument until a bone is manipulated", "Errors when given no argument after a bone is manipulated". The other three files have the same cases
- **Repro:** [public](https://glua.dev/?session=3d44a081-209e-4ced-b77d-9bb1934056a1)
- **Fix:** Game. The argument should always be checked. It's minor, so a wiki note is enough if it isn't fixed.
- **Issues:** [3131](https://github.com/Facepunch/garrysmod-issues/issues/3131) (open) may be related, because an entity still counts as manipulated after its manipulations are cleared

### Entity:CreateBoneFollowers: unknown bone names still add an entry
- **Page:** [Entity:CreateBoneFollowers](https://wiki.facepunch.com/gmod/Entity:CreateBoneFollowers)
- **Added:** 2026-12-29
- **Wiki:** "If set, a whitelist of bone names to create bone followers for."
- **Actual:** a name the model doesn't have prints an error to the console, but still adds an entry with a bone of `-1` and a `NULL` follower to `Entity:GetBoneFollowers`.
- **Tests:** `classes/entity/CreateBoneFollowers.lua`: "Adds an entry with a NULL follower for a bone name that doesn't exist"
- **Repro:** [public](https://glua.dev/?session=b4a507b3-08ca-4b7f-a014-5bdec49117bf)
- **Fix:** Game. A name that fails shouldn't add an entry.
- **Issues:** none found

### Entity:CreateBoneFollowers: an empty list creates every follower
- **Page:** [Entity:CreateBoneFollowers](https://wiki.facepunch.com/gmod/Entity:CreateBoneFollowers)
- **Added:** 2026-12-29
- **Wiki:** "If set, a whitelist of bone names to create bone followers for."
- **Actual:** an empty table creates every follower, the same as no table.
- **Tests:** `classes/entity/CreateBoneFollowers.lua`: "Creates every follower when the list is empty"
- **Fix:** Wiki. Creating none would be pointless, so this is harmless.
- **Issues:** none found

### Entity:GetBoneFollowers: has no page
- **Page:** [Entity:GetBoneFollowers](https://wiki.facepunch.com/gmod/Entity:GetBoneFollowers)
- **Added:** 2026-12-29
- **Wiki:** the page doesn't exist
- **Actual:** it returns a list of tables with a `follower` entity and a `bone` number. The list is empty before `Entity:CreateBoneFollowers` is called. Entities that aren't scripted, like `prop_dynamic`, return nothing.
- **Tests:** `classes/entity/GetBoneFollowers.lua`: "Returns the entity and bone of each follower", "Returns an empty table before any are created", "Returns nil for an entity that isn't scripted"
- **Fix:** Wiki. It needs a page.
- **Issues:** none found

### Entity:SetParent: the child's bones move to the parent if they share bone names
- **Page:** [Entity:SetParent](https://wiki.facepunch.com/gmod/Entity:SetParent)
- **Added:** 2026-12-29
- **Wiki:** "This will make the child entity non solid, nothing can interact with them, including traces (but util.TraceHull will work)."
- **Actual:** this depends on the two models. On the server, each of the child's bones that has the same name as one of the parent's bones is placed on the parent's bone. `util.TraceLine` then misses the child, while `util.TraceHull` hits it. This happens with an oil drum parented to an oil drum, or `npc_kleiner` parented to another Kleiner. Without shared names, like an oil drum parented to Kleiner, `util.TraceLine` still hits the child. `Entity:IsSolid` returns `true` for a parented prop either way.
- **Tests:** `classes/entity/SetParent.lua`: "Hides a prop from line traces, but not from hull traces, when it shares a bone name with its parent", "Leaves a prop solid to traces when it shares no bone names with its parent", "Hides npc_kleiner from line traces, but not from hull traces, when its parent has the same bones", "Leaves npc_kleiner solid to line traces when it shares no bone names with its parent"
- **Repro:** [public](https://glua.dev/?session=3445cd29-8f89-49b3-99bc-1934002d42d2)
- **Fix:** Game. Parenting shouldn't move the child's bones away from the child. Until it's fixed, the page should say when it happens, because it describes one case as if it was all of them.
- **Issues:** [4142](https://github.com/Facepunch/garrysmod-issues/issues/4142) (open) has a comment about line traces missing a prop parented to a prop. [5606](https://github.com/Facepunch/garrysmod-issues/issues/5606) (open) is about the bones of an entity parented to a player. [4931](https://github.com/Facepunch/garrysmod-issues/issues/4931) (closed) explains how parenting changes the collisions of physics objects

### Entity:SetParent: attachments work without MOVETYPE_NONE
- **Page:** [Entity:SetParent](https://wiki.facepunch.com/gmod/Entity:SetParent)
- **Added:** 2026-12-29
- **Wiki:** "You must call Entity:SetMoveType( MOVETYPE_NONE ) on the child for this argument to have any effect!"
- **Actual:** a `prop_physics` with `MOVETYPE_VPHYSICS` follows the attachment. It keeps its world position when it's parented, so it doesn't snap to the attachment until `Entity:SetLocalPos( Vector( 0, 0, 0 ) )` is called.
- **Tests:** `classes/entity/SetParent.lua`: "Follows an attachment without changing the child's move type", "Makes the position relative to an attachment"
- **Fix:** Wiki. The note on the page is wrong.
- **Issues:** [1960](https://github.com/Facepunch/garrysmod-issues/issues/1960) (closed). A comment there says that it worked without `Entity:SetMoveType`

### Entity:SetParent: the offset from an attachment is wrong just after the parent moves
- **Page:** [Entity:SetParent](https://wiki.facepunch.com/gmod/Entity:SetParent)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention it
- **Actual:** on `public` and `prerelease` (version 261203), the child's offset is measured from where the attachment was before the parent moved, because attachment positions are cached for 0.1 seconds. The child stays in place at first, but jumps by the missed distance the next time the parent moves. From version 261211 (`dev` and `x86-64`), the offset is correct.
- **Tests:** `classes/entity/SetParent.lua`: "Uses the attachment's old position just after the parent moves (before 2026.12.11)", "Uses the attachment's new position just after the parent moves (since 2026.12.11)"
- **Repro:** [public](https://glua.dev/?session=cbd1578a-7683-4a40-8a56-097ef9a19359), [x86-64](https://glua.dev/?session=d646beba-fc78-4dc3-a4fe-9f7504fb9737)
- **Fix:** Wiki. The game is already fixed on `dev` and `x86-64`, so this only needs a note until that reaches `public`.
- **Issues:** none found

### Entity:GetParentAttachment: keeps the old value after unparenting
- **Page:** [Entity:GetParentAttachment](https://wiki.facepunch.com/gmod/Entity:GetParentAttachment)
- **Added:** 2026-12-29
- **Wiki:** "Returns 0 if the entity is not parented to an attachment/bone or if it isn't parented at all."
- **Actual:** it keeps returning the last attachment after `Entity:SetParent( nil )`. The next `Entity:SetParent` without an attachment uses it again.
- **Tests:** `classes/entity/GetParentAttachment.lua`: "Keeps returning the old attachment after the parent is cleared", "Uses the old attachment again when SetParent isn't given one"
- **Fix:** Wiki. `Entity:SetParent` reuses the value, and its page already says so. Passing `0` as the attachment resets it.
- **Issues:** none found

### Entity:FollowBone: moves the entity
- **Page:** [Entity:FollowBone](https://wiki.facepunch.com/gmod/Entity:FollowBone)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention it
- **Actual:** the entity's offset is measured from the attachment with the same number as the bone, or from the parent's origin if there's no such attachment, and then applied to the bone. It doesn't keep its world position or snap to the bone. With the parent at `0 0 0`, a prop at `50 0 0` jumped to about `9 49 120`. Set the local position and angles afterwards to place it.
- **Tests:** `classes/entity/FollowBone.lua`: "Moves the entity, unlike SetParent", "Moves the entity because its offset is from the attachment with the same number", "Makes the position and angles relative to the bone", "Measures its offset from the parent's origin when there's no attachment with the same number"
- **Repro:** [public](https://glua.dev/?session=1c1f91e8-8a09-4455-8f38-8376b1870e36)
- **Fix:** Game. The offset is never measured from the bone, so it's meaningless.
- **Issues:** [4821](https://github.com/Facepunch/garrysmod-issues/issues/4821) (closed) is about jitter on the client. This isn't reported

### Entity:SetMoveParent: can't be cleared with nil or NULL
- **Page:** [Entity:SetMoveParent](https://wiki.facepunch.com/gmod/Entity:SetMoveParent)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention how to clear it
- **Actual:** both `nil` and `NULL` error. `Entity:SetParent( nil )` clears it.
- **Tests:** `classes/entity/SetMoveParent.lua`: "Errors when given nil", "Errors when given NULL", "Is cleared by SetParent( nil )"
- **Fix:** Wiki. `Entity:SetParent( nil )` already clears it.
- **Issues:** none found

### Entity:SetMoveParent: GetPos is out of date afterwards
- **Page:** [Entity:SetMoveParent](https://wiki.facepunch.com/gmod/Entity:SetMoveParent)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention it
- **Actual:** the child's position becomes relative to the parent, but `Entity:GetPos` returns the old position until the parent moves or the child's local position changes. Setting the same local position again doesn't update it.
- **Tests:** `classes/entity/SetMoveParent.lua`: "Does not update GetPos right away", "Updates GetPos when the child's local position changes", "Does not update GetPos when the same local position is set again"
- **Fix:** Wiki. `Entity:SetParent` doesn't have this problem, so the page can recommend it.
- **Issues:** none found

### Entity:GetParentPhysNum: always returns nil on the server
- **Page:** [Entity:GetParentPhysNum](https://wiki.facepunch.com/gmod/Entity:GetParentPhysNum)
- **Added:** 2026-12-29
- **Wiki:** "The physics object id, or nil if the entity has no parent"
- **Actual:** it also returns nothing on the server when the entity has a parent, even after `Entity:SetParentPhysNum`.
- **Tests:** `classes/entity/GetParentPhysNum.lua`: "Returns nil on the server for an entity with a parent", `classes/entity/SetParentPhysNum.lua`: "Does nothing on the server"
- **Fix:** Wiki. The `Entity:SetParentPhysNum` page already says that it does nothing on the server, but this page doesn't.
- **Issues:** [1960](https://github.com/Facepunch/garrysmod-issues/issues/1960) (closed). A maintainer said there that `Entity:SetParentPhysNum` only works on the client

### Entity:SetBoneController, Entity:GetBoneController: work on some Half-Life 2 models
- **Page:** [Entity:SetBoneController](https://wiki.facepunch.com/gmod/Entity:SetBoneController), [Entity:GetBoneController](https://wiki.facepunch.com/gmod/Entity:GetBoneController)
- **Added:** 2026-12-29
- **Wiki:** "only works for Half Life 1: Source models supporting it"
- **Actual:** they also work on `models/manhack.mdl` and `models/barnacle.mdl`. `-45` reads back as `315` on the manhack, but as `-45` on the barnacle.
- **Tests:** `classes/entity/SetBoneController.lua`: "Sets the value for a Half-Life 2 model with bone controllers", "Wraps negative values for a controller that turns all the way around", "Keeps negative values for a controller with a limited range", `classes/entity/GetBoneController.lua`: "Only returns the value of the given controller"
- **Fix:** Wiki. The page is too strict.
- **Issues:** none found

### Entity:LookupAttachment: returns 0 without a model
- **Page:** [Entity:LookupAttachment](https://wiki.facepunch.com/gmod/Entity:LookupAttachment)
- **Added:** 2026-12-29
- **Wiki:** "0 if the attachment does not exist and -1 if the model is invalid"
- **Actual:** an entity without a model returns `0`, and so does one whose model file doesn't exist. `-1` was never seen.
- **Tests:** `classes/entity/LookupAttachment.lua`: "Returns 0 for an entity without a model". The missing model file is only in the repro
- **Repro:** [public](https://glua.dev/?session=629c0258-882c-41b2-8cea-7bc3bef9b494)
- **Fix:** Wiki. `0` already means that the attachment wasn't found.
- **Issues:** none found

## Entity physics and collisions

### Entity:PhysicsInit: also changes the move type
- **Page:** [Entity:PhysicsInit](https://wiki.facepunch.com/gmod/Entity:PhysicsInit)
- **Added:** 2026-12-30
- **Wiki:** "If successful, this function will automatically call Entity:SetSolid( solidType ) and Entity:SetSolidFlags( 0 )."
- **Actual:** it also sets the move type to `MOVETYPE_VPHYSICS`, so a move type that was set earlier is lost. `SOLID_NONE` keeps it, because that just deletes the physics object, and so does a call that fails.
- **Tests:** `classes/entity/PhysicsInit.lua`: "Also sets the move type to MOVETYPE_VPHYSICS", "Keeps the move type for SOLID_NONE", "Keeps the move type when it fails"
- **Fix:** Wiki. The function works, but the page doesn't list everything it changes. `Entity:PhysicsInitBox` already lists the move type on its page.
- **Issues:** none found

### Entity:PhysicsInitStatic: the previous physics object is removed even when it fails
- **Page:** [Entity:PhysicsInitStatic](https://wiki.facepunch.com/gmod/Entity:PhysicsInitStatic)
- **Added:** 2026-12-30
- **Wiki:** "If successful, the previous physics object is removed."
- **Actual:** with `SOLID_VPHYSICS` and a model without a physics mesh, it returns `false` and the entity is left without a physics object. `Entity:PhysicsInit` keeps the previous one in that case. `SOLID_BBOX` doesn't need a mesh, so it works with those models.
- **Tests:** `classes/entity/PhysicsInitStatic.lua`: "Destroys the previous physics object even when it fails", "Doesn't need a physics mesh for SOLID_BBOX". `classes/entity/PhysicsInit.lua`: "Returns false and changes nothing when the model has no physics mesh"
- **Fix:** Wiki. It still returns `false`, so a script can tell that the physics object is gone.
- **Issues:** none found

### Entity:PhysicsInitStatic, Entity:PhysicsInitShadow: the physics object doesn't follow an entity with MOVETYPE_NONE
- **Page:** [Entity:PhysicsInitStatic](https://wiki.facepunch.com/gmod/Entity:PhysicsInitStatic), [Entity:PhysicsInitShadow](https://wiki.facepunch.com/gmod/Entity:PhysicsInitShadow)
- **Added:** 2026-12-30
- **Wiki:** `Entity:PhysicsInitShadow` says "the physics object will attempt to return to the entity's coordinates every simulation tick". `Entity:PhysicsInitStatic` doesn't mention what happens when the entity moves.
- **Actual:** an `anim` entity starts with `MOVETYPE_NONE`, and neither function changes that. After `Entity:SetPos`, the physics object stays at the old position, so other physics objects still collide with it there. With other move types, like `MOVETYPE_VPHYSICS` or `MOVETYPE_FLY`, both kinds follow `Entity:SetPos`. When the entity flies by its own velocity, a shadow follows it, but a static physics object stays behind.
- **Tests:** `classes/entity/PhysicsInitStatic.lua`: "Leaves the physics object behind when an entity with MOVETYPE_NONE moves", "Still stops things at its old position after an entity with MOVETYPE_NONE moves", "Follows the entity when it has MOVETYPE_VPHYSICS", "Follows SetPos with MOVETYPE_FLY, but stays behind when the entity flies by itself". `classes/entity/PhysicsInitShadow.lua`: "Stays behind when an entity with MOVETYPE_NONE moves", "Follows the entity when it has MOVETYPE_VPHYSICS or MOVETYPE_FLY", "Follows an entity with MOVETYPE_FLY that flies by itself"
- **Fix:** Wiki. `MOVETYPE_NONE` is meant for entities that don't move. The pages should say to set another move type before moving the entity.
- **Issues:** none found

### Entity:PhysicsInitBox: traces hit the model, and ignore the angles of the entity
- **Page:** [Entity:PhysicsInitBox](https://wiki.facepunch.com/gmod/Entity:PhysicsInitBox)
- **Added:** 2026-12-30
- **Wiki:** doesn't mention it
- **Actual:** `util.TraceLine` keeps hitting the shape of the model until `Entity:EnableCustomCollisions` is called. Hull traces hit the new box right away. Both treat the box as if the entity's angles were `0 0 0` until its solid type is `SOLID_VPHYSICS`.
- **Tests:** `classes/entity/PhysicsInitBox.lua`: "Leaves line traces hitting the model until EnableCustomCollisions is called", "Changes what hull traces hit right away", "Ignores the angles of the entity in traces until its solid type is SOLID_VPHYSICS"
- **Fix:** Wiki. The page should say to call `Entity:SetSolid( SOLID_VPHYSICS )` and `Entity:EnableCustomCollisions` afterwards. The page for `Entity:PhysicsFromMesh` already mentions the second one.
- **Issues:** [4833](https://github.com/Facepunch/garrysmod-issues/issues/4833) (closed) describes both problems. A maintainer suggests the same two calls there

### Entity:PhysicsInitSphere: sets SOLID_VPHYSICS, not SOLID_BBOX
- **Page:** [Entity:PhysicsInitSphere](https://wiki.facepunch.com/gmod/Entity:PhysicsInitSphere)
- **Added:** 2026-12-30
- **Wiki:** "Entity:SetSolid( `SOLID_BBOX` )"
- **Actual:** the solid type is `SOLID_VPHYSICS` afterwards.
- **Tests:** `classes/entity/PhysicsInitSphere.lua`: "Sets the solid type to SOLID_VPHYSICS"
- **Fix:** Wiki. The function works, but the page lists the wrong solid type.
- **Issues:** none found. A maintainer's comment on [4833](https://github.com/Facepunch/garrysmod-issues/issues/4833) (closed, about `Entity:PhysicsInitBox`) also says that it sets `SOLID_BBOX`

### Entity:PhysicsInitSphere: traces hit the model instead of the sphere
- **Page:** [Entity:PhysicsInitSphere](https://wiki.facepunch.com/gmod/Entity:PhysicsInitSphere)
- **Added:** 2026-12-30
- **Wiki:** doesn't mention it
- **Actual:** line and hull traces keep hitting the shape of the model. `Entity:EnableCustomCollisions` doesn't help like it does for `Entity:PhysicsInitBox`, because traces then go through the entity completely.
- **Tests:** `classes/entity/PhysicsInitSphere.lua`: "Leaves traces hitting the model, or nothing after EnableCustomCollisions", "Makes a physics object without a volume, AABB or mesh"
- **Fix:** Wiki. A sphere has no mesh that traces could hit. The page should mention `ENTITY:TestCollision`, which can decide where a trace hits once `Entity:EnableCustomCollisions` is called.
- **Issues:** none found. [5812](https://github.com/Facepunch/garrysmod-issues/issues/5812) (closed) is about writing `ENTITY:TestCollision` for a sphere, and a maintainer explains there that it has to return `Fraction`

### Entity:PhysicsInitMultiConvex, Entity:PhysicsFromMesh: return false on failure, not nil
- **Page:** [Entity:PhysicsInitMultiConvex](https://wiki.facepunch.com/gmod/Entity:PhysicsInitMultiConvex), [Entity:PhysicsFromMesh](https://wiki.facepunch.com/gmod/Entity:PhysicsFromMesh)
- **Added:** 2026-12-30
- **Wiki:** "Returns `true` on success, `nil` otherwise."
- **Actual:** both return `false`, so a check like `== nil` never sees the failure.
- **Tests:** `classes/entity/PhysicsInitMultiConvex.lua`: "Returns false and keeps the previous physics object without a solid shape". `classes/entity/PhysicsFromMesh.lua`: "Returns false and keeps the previous physics object without a whole triangle"
- **Fix:** Wiki. `false` is also what `Entity:PhysicsInitConvex` returns and documents.
- **Issues:** none found

### Entity:PhysicsInitConvex, Entity:PhysicsInitMultiConvex, Entity:PhysicsFromMesh: ignore everything after a bad value
- **Page:** [Entity:PhysicsInitConvex](https://wiki.facepunch.com/gmod/Entity:PhysicsInitConvex), [Entity:PhysicsInitMultiConvex](https://wiki.facepunch.com/gmod/Entity:PhysicsInitMultiConvex), [Entity:PhysicsFromMesh](https://wiki.facepunch.com/gmod/Entity:PhysicsFromMesh)
- **Added:** 2026-12-30
- **Wiki:** doesn't mention it
- **Actual:** the list ends at the first value with the wrong type, such as a string. If what's left still makes a shape, the function returns `true` for a physics object that's missing a part. `Entity:PhysicsInitConvex` prints an error, but the script keeps running. `Entity:PhysicsInitMultiConvex` prints the same error for a bad point inside of a shape, and only that shape is cut short. It prints nothing for a shape that isn't a table, and `Entity:PhysicsFromMesh` never prints anything. A `nil` also ends the list, without an error. A cube with a string before its last point has a volume of `6667` instead of `8000`.
- **Tests:** `classes/entity/PhysicsInitConvex.lua`: "Prints an error but still ignores every point after a value that isn't a vector", "Ignores every point after a nil without an error". `classes/entity/PhysicsInitMultiConvex.lua`: "Prints an error but still ignores every point of a shape after a value that isn't a vector", "Silently ignores every shape after a value that isn't a table". `classes/entity/PhysicsFromMesh.lua`: "Silently ignores every triangle after a value that isn't a vector"
- **Repro:** [public](https://glua.dev/?session=147e43be-f1a3-478e-8f31-e4924eb963a9)
- **Fix:** Game. A bad point already prints an error in `Entity:PhysicsInitConvex` and `Entity:PhysicsInitMultiConvex`, so a bad shape and a bad vertex in `Entity:PhysicsFromMesh` should too. It's minor, so a wiki note is enough if it isn't fixed.
- **Issues:** none found

### Entity:PhysicsInitShadow, Entity:MakePhysicsObjectAShadow: both arguments default to false
- **Page:** [Entity:PhysicsInitShadow](https://wiki.facepunch.com/gmod/Entity:PhysicsInitShadow), [Entity:MakePhysicsObjectAShadow](https://wiki.facepunch.com/gmod/Entity:MakePhysicsObjectAShadow)
- **Added:** 2026-12-30
- **Wiki:** the default for `allowPhysicsMovement` and `allowPhysicsRotation` is "true"
- **Actual:** without arguments, a crate that hits the shadow can't push or turn it. With only `true`, it's pushed but doesn't turn. Pass `true, true` for a shadow that reacts to both.
- **Tests:** `classes/entity/PhysicsInitShadow.lua`: "Can't be pushed or turned without arguments", "Can be pushed but not turned with only allowPhysicsMovement", "Can be pushed and turned with both arguments, and returns to the entity". `classes/entity/MakePhysicsObjectAShadow.lua`: "Can't be pushed or turned without arguments", "Can be pushed but not turned with only allowPhysicsMovement", "Can be pushed and turned with both arguments"
- **Fix:** Wiki. Changing the defaults in the game would make existing shadows move when something hits them.
- **Issues:** none found

### Entity:PhysicsInitShadow: doesn't copy the previous physics object
- **Page:** [Entity:PhysicsInitShadow](https://wiki.facepunch.com/gmod/Entity:PhysicsInitShadow)
- **Added:** 2026-12-30
- **Wiki:** "copies the properties of the current physics object to it if one exists"
- **Actual:** the mass, material, contents and game flags are lost, and a frozen object isn't frozen anymore. The material is always `$MATERIAL_INDEX_SHADOW`. The mass is `50000`, or the normal mass of the model when `allowPhysicsMovement` is `true`. `Entity:MakePhysicsObjectAShadow` keeps the contents, the game flags and the frozen state, and it also keeps a custom mass when `allowPhysicsMovement` is `true`.
- **Tests:** `classes/entity/PhysicsInitShadow.lua`: "Does not keep the mass or material of the previous physics object", "Has the mass of the model with allowPhysicsMovement, but not a custom mass", "Does not keep the contents, game flags or frozen state of the previous physics object". `classes/entity/MakePhysicsObjectAShadow.lua`: "Keeps a custom mass with allowPhysicsMovement", "Keeps the contents, game flags and frozen state"
- **Fix:** Wiki. `Entity:MakePhysicsObjectAShadow` keeps most of these properties, so the page can recommend it. It still replaces the material, and also the mass unless `allowPhysicsMovement` is `true`.
- **Issues:** none found

### Entity:SetModelScale: Activate makes a new physics object
- **Page:** [Entity:SetModelScale](https://wiki.facepunch.com/gmod/Entity:SetModelScale)
- **Added:** 2026-12-30
- **Wiki:** "calling Entity:Activate after this will scale the collision bounds and PhysObj as well". The page for `Entity:Activate` says that the physics object is recreated and that changes to it are a problem, but it doesn't mention the rest.
- **Actual:** the collision bounds are already scaled before `Entity:Activate`. Traces still hit the old size of a prop or another entity with `SOLID_VPHYSICS` until then, but they hit the new size with `SOLID_BBOX`. `Entity:Activate` replaces the physics object, so welds are removed, a mass from `PhysObj:SetMass` is lost, and variables that hold the old object are invalid. Every later `Entity:Activate` does the same while the entity is scaled. A later `Entity:PhysicsInit` makes a physics object without the scale.
- **Tests:** `classes/entity/SetModelScale.lua`: "Changes the scale and the collision bounds right away, and returns nothing", "Does not change the physics object until Activate makes a new one", "Does not change what line traces hit until Activate", "Changes what line traces hit right away with SOLID_BBOX", "Keeps a prop frozen through Activate, but loses its custom mass", "Loses its welds on Activate", "Gets a new physics object from every Activate while it's scaled", "Is ignored by a later PhysicsInit"
- **Fix:** Wiki. The new physics object is intentional, but the page should say what gets lost.
- **Issues:** [4055](https://github.com/Facepunch/garrysmod-issues/issues/4055) (closed) is about a motion controller that stops working for the same reason

### Entity:SetModelScale: Activate doesn't undo the scale when it's set back to 1
- **Page:** [Entity:SetModelScale](https://wiki.facepunch.com/gmod/Entity:SetModelScale)
- **Added:** 2026-12-30
- **Wiki:** "calling Entity:Activate after this will scale the collision bounds and PhysObj as well"
- **Actual:** after a scale of `2`, setting it back to `1` only resets the model and the collision bounds. `Entity:Activate` keeps the physics object at twice the size, and traces still hit that size too. `Entity:PhysicsInit( SOLID_VPHYSICS )` resets it. A scale of `1.01` is applied normally.
- **Tests:** `classes/entity/SetModelScale.lua`: "Keeps the scaled physics object when the scale is set back to 1, until PhysicsInit", "Scales the physics object back down for a scale close to 1"
- **Repro:** [public](https://glua.dev/?session=b53b4352-a61a-4259-a426-5a51ee98519c)
- **Fix:** Game. `Entity:Activate` applies every other normal scale, so it should apply `1` too.
- **Issues:** [4055](https://github.com/Facepunch/garrysmod-issues/issues/4055) (closed) says that scaling down doesn't update the collisions, which a maintainer couldn't reproduce. It doesn't mention going back to `1`

```lua
prop:SetModelScale( 2 )
prop:Activate()
prop:SetModelScale( 1 )
prop:Activate()
prop:GetPhysicsObject():GetVolume() --> 8 times the volume of a new prop
```

### Entity:SetModelScale: a scale of 0 leaves an invisible physics object
- **Page:** [Entity:SetModelScale](https://wiki.facepunch.com/gmod/Entity:SetModelScale)
- **Added:** 2026-12-30
- **Wiki:** "0 will not draw anything."
- **Actual:** the collision bounds shrink to a point, so traces and players only hit the entity at its origin. Its physics object keeps the size it had before, so props still land on it. `Entity:Activate` doesn't change that, unlike for a scale like `0.1`. Negative scales don't change the physics object either.
- **Tests:** `classes/entity/SetModelScale.lua`: "Only lets traces hit its origin with a scale of 0, but still stops props, even after Activate", "Keeps the same physics object with a negative scale, even after Activate". Players were tried by hand
- **Fix:** Wiki. A physics object can't have a size of 0 or less. The page should say that other physics objects still collide with the entity.
- **Issues:** none found

### Entity:SetCollisionGroup, Entity:CollisionRulesChanged: don't separate entities that already touch
- **Page:** [Entity:SetCollisionGroup](https://wiki.facepunch.com/gmod/Entity:SetCollisionGroup), [Entity:CollisionRulesChanged](https://wiki.facepunch.com/gmod/Entity:CollisionRulesChanged)
- **Added:** 2026-12-30
- **Wiki:** doesn't mention it
- **Actual:** a box that rests on another prop stays on it after the change, even when it's woken up. It falls through once something pushes it. If it's kept awake, it also falls through by itself, but that took between 1 and 7 seconds. `PhysObj:EnableCollisions( false )` followed by `PhysObj:EnableCollisions( true )` separates them right away, but the page for that function warns about problems with player collisions.
- **Tests:** `classes/entity/SetCollisionGroup.lua`: "Does not separate entities that are already touching", "Separates touching entities once their collisions are turned off and on again". `classes/entity/CollisionRulesChanged.lua`: "Does not separate entities that are already touching until they move apart". Falling by itself was only checked by hand, because the time varies
- **Repro:** [public](https://glua.dev/?session=1d6fd9a3-e88d-424a-9b42-3948b4589510)
- **Fix:** Game. The new rules should also apply to entities that already touch, and `PhysObj:EnableCollisions` shows that the engine can separate them.
- **Issues:** [642](https://github.com/Facepunch/garrysmod-issues/issues/642) (open) is about physics breaking when the result of `GM:ShouldCollide` changes. This isn't reported

### Entity:SetCollisionGroup: a player's own collision group doesn't let them through others
- **Page:** [Entity:SetCollisionGroup](https://wiki.facepunch.com/gmod/Entity:SetCollisionGroup)
- **Added:** 2026-12-30
- **Wiki:** the example "produces reliable player-player nocollision" by giving one player `COLLISION_GROUP_PASSABLE_DOOR`. [Enums/COLLISION_GROUP](https://wiki.facepunch.com/gmod/Enums/COLLISION_GROUP) only says that `COLLISION_GROUP_PLAYER` is "NOT for movement collision".
- **Actual:** when a player moves, only the collision group of the player or prop that's in the way matters. Others can move through that player, but the player is still blocked by everyone with the default group. The group is also reset when the player respawns.
- **Tests:** `classes/entity/SetCollisionGroup.lua`: "Lets other players fall through a player with COLLISION_GROUP_PASSABLE_DOOR", "Does not let a player with COLLISION_GROUP_PASSABLE_DOOR fall through other players", "Lets players fall through a prop with COLLISION_GROUP_WEAPON", "Is reset when a player respawns"
- **Fix:** Wiki. Changing it would change who can walk through whom in existing gamemodes. The example should set the group on both players.
- **Issues:** [3656](https://github.com/Facepunch/garrysmod-issues/issues/3656) (closed). The comments explain that a player's movement doesn't use their own group, and that both players need it

### Entity:SetCollisionGroup: the example never turns collisions back on
- **Page:** [Entity:SetCollisionGroup](https://wiki.facepunch.com/gmod/Entity:SetCollisionGroup)
- **Added:** 2026-12-30
- **Wiki:** "local penetrating = ( self:GetPhysicsObject() and self:GetPhysicsObject():IsPenetrating() ) or false"
- **Actual:** `self` doesn't exist in that function, so the timer errors with `attempt to index global 'self' (a nil value)` and stops. The player keeps `COLLISION_GROUP_PASSABLE_DOOR`.
- **Tests:** none, because only the example is wrong. The repro runs it on a bot
- **Repro:** [public](https://glua.dev/?session=9323b3f4-d0b7-435a-a6b5-9a6b572e3d9b)
- **Fix:** Wiki. The example should use `target` instead of `self`, skip `target` in the loop over all players, and wait until `penetrating` and `tooNearPlayer` are both false. With only the first change, collisions come back while the players are still inside of each other, because `PhysObj:IsPenetrating` returns `false` for them.
- **Issues:** none found

### Entity:RemoveInternalConstraint: the number is a physics object, not a constraint
- **Page:** [Entity:RemoveInternalConstraint](https://wiki.facepunch.com/gmod/Entity:RemoveInternalConstraint)
- **Added:** 2026-12-30
- **Wiki:** "Which constraint to break, values below 0 mean break them all"
- **Actual:** the number is the physics object to detach from its parent, like the one from `Entity:TranslateBoneToPhysBone`. Everything below that part comes off with it, so the upper arm takes the forearm and the hand along. `0` does nothing, because the first physics object has no parent.
- **Tests:** `classes/entity/RemoveInternalConstraint.lua`: "Detaches the part with the given physics object number", "Keeps the parts below the detached one attached to it", "Detaches nothing for 0, because the first part has no parent"
- **Fix:** Wiki. The function works, but the page doesn't say what the number refers to.
- **Issues:** none found

### Entity:SetPhysConstraintObjects: has to be called before Activate
- **Page:** [Entity:SetPhysConstraintObjects](https://wiki.facepunch.com/gmod/Entity:SetPhysConstraintObjects)
- **Added:** 2026-12-30
- **Wiki:** doesn't mention the order, although the example uses the right one
- **Actual:** `Entity:Activate` removes a constraint that doesn't have its physics objects yet. Calling this function afterwards has no effect in the same tick, and errors with `Tried to use a NULL entity!` once the constraint is gone. It still works between `Entity:Spawn` and `Entity:Activate`.
- **Tests:** `classes/entity/SetPhysConstraintObjects.lua`: "Does not hold anything when it's called after Spawn and Activate", "Is too late after Activate, because that removes a constraint without physics objects", "Still works between Spawn and Activate"
- **Fix:** Wiki. A constraint without physics objects can't hold anything, so removing it is reasonable.
- **Issues:** none found

### Entity:DropToFloor: ignores the angles of the entity
- **Page:** [Entity:DropToFloor](https://wiki.facepunch.com/gmod/Entity:DropToFloor)
- **Added:** 2026-12-30
- **Wiki:** "Move an entity down until it collides with something."
- **Actual:** a prop is dropped as if its angles were `0 0 0`. An oil drum that's upside down ends up almost completely below the floor, and one that lies on its side sinks about 14 units into it.
- **Tests:** `classes/entity/DropToFloor.lua`: "Ignores the angles of the entity, so an upside down prop ends up below the floor", "Sinks a prop on its side halfway into the floor"
- **Repro:** [public](https://glua.dev/?session=60b06b7a-8cf4-412f-b203-42690a629355)
- **Fix:** Game. A function that drops an entity to the floor shouldn't put it below the floor.
- **Issues:** none found

### Entity:DropToFloor: doesn't move when nothing is close enough
- **Page:** [Entity:DropToFloor](https://wiki.facepunch.com/gmod/Entity:DropToFloor)
- **Added:** 2026-12-30
- **Wiki:** "Max trace dist."
- **Actual:** an entity that's higher than `maxDist` above the floor stays exactly where it is. An entity that starts inside of something solid doesn't move either, and neither does one outside of the world, even right above another entity. Nothing is returned, but `Entity:GetGroundEntity` returns `NULL` afterwards if it didn't work.
- **Tests:** `classes/entity/DropToFloor.lua`: "Does not move the entity at all when the floor is past the maximum distance", "Does not move an entity that starts inside of another one", "Does nothing for an entity that is outside of the world, even above something that traces can hit"
- **Fix:** Wiki. Staying in place is reasonable when there's no floor to land on, but the page should say how to notice it.
- **Issues:** none found

### Entity:SetPhysicsAttacker: the time limit is ignored
- **Page:** [Entity:SetPhysicsAttacker](https://wiki.facepunch.com/gmod/Entity:SetPhysicsAttacker)
- **Added:** 2026-12-30
- **Wiki:** "Time in seconds until the entity forgets its physics attacker and prevents it from getting the kill credit."
- **Actual:** the attacker is always kept for 5 seconds. With `0.1`, `Entity:GetPhysicsAttacker( 0 )` still returns the player 4 seconds later. With `10`, it returns `NULL` after 6 seconds. The `timeLimit` of `Entity:GetPhysicsAttacker` is added to those 5 seconds, so its default of `1` returns the player for 6 seconds.
- **Tests:** `classes/entity/SetPhysicsAttacker.lua`: "Always sets the time limit to 5 seconds", "Still has the attacker after a short time limit", "Adds the time limit of GetPhysicsAttacker, which is 1 second by default"
- **Repro:** [public](https://glua.dev/?session=c434c177-7360-4526-a213-ce3823c8dfae)
- **Fix:** Game. The argument does nothing, so a script can't choose how long the player gets the credit.
- **Issues:** [5460](https://github.com/Facepunch/garrysmod-issues/issues/5460) (closed) made the function work on more entities. The time limit isn't reported

### ENTITY:EndTouch: doesn't run when the trigger is removed
- **Page:** [ENTITY:EndTouch](https://wiki.facepunch.com/gmod/ENTITY:EndTouch)
- **Added:** 2026-12-30
- **Wiki:** "Called when the entity stops touching another entity."
- **Actual:** it doesn't run when the trigger itself is removed, so clean up in `ENTITY:OnRemove` as well. It does run when the other entity is removed, or after `Entity:SetTrigger( false )`.
- **Tests:** `classes/entity/SetTrigger.lua`: "Does not run EndTouch when the trigger itself is removed", "Runs EndTouch when a prop is removed while it's inside", "Runs EndTouch for the props inside when it's turned off"
- **Fix:** Wiki. `ENTITY:OnRemove` already runs when the trigger is removed, so there is a place to clean up.
- **Issues:** none found

## Entity inputs, key values and save values

### Entity:AddCallback: errors when the callback isn't a function
- **Page:** [Entity:AddCallback](https://wiki.facepunch.com/gmod/Entity:AddCallback)
- **Added:** 2026-12-30
- **Wiki:** "Returns nothing if the passed callback function was invalid or when asking for a non-existent hook."
- **Actual:** anything that isn't a function errors, like `bad argument #2 to 'AddCallback' (function expected, got string)`, even for a hook that doesn't exist. It only returns nothing when the callback is a function and the hook doesn't exist. A hook name in the wrong case counts as one that doesn't exist.
- **Tests:** `classes/entity/AddCallback.lua`: "Errors when the callback isn't a function", "Errors when the callback isn't a function, even for a hook that doesn't exist", "Returns nothing for a hook that doesn't exist or has the wrong case"
- **Fix:** Wiki. The game was changed to error on purpose, and the page still describes the old behavior.
- **Issues:** [3338](https://github.com/Facepunch/garrysmod-issues/issues/3338) (closed) added the error

### Entity:ClearAllOutputs: the name is case-sensitive
- **Page:** [Entity:ClearAllOutputs](https://wiki.facepunch.com/gmod/Entity:ClearAllOutputs)
- **Added:** 2026-12-30
- **Wiki:** "An optional string that will be used to limit removed outputs by name matches, supports wildcards." It doesn't mention case.
- **Actual:** `"onuser1"` and `"onuser*"` clear nothing and don't error, although `Entity:Input` and `Entity:SetKeyValue` ignore case. `"OnUser1"` and `"OnUser*"` work.
- **Tests:** `classes/entity/ClearAllOutputs.lua`: "Clears nothing when the case of the name is wrong", "Only clears the output with the given name", "Clears several outputs with a wildcard"
- **Fix:** Wiki. It works with the usual spelling of the output, so the page only has to say that case matters.
- **Issues:** none found

### Entity:SetKeyValue: origin and angles don't move the physics object
- **Page:** [Entity:SetKeyValue](https://wiki.facepunch.com/gmod/Entity:SetKeyValue)
- **Added:** 2026-12-30
- **Wiki:** doesn't mention it
- **Actual:** after an entity has spawned, `origin` and `angles` move the entity but not its physics object. A `prop_physics` goes back to its physics object a moment later, or once the physics object wakes up if it's asleep. A `prop_dynamic` stays at the new position, but props still collide with it at the old one. Use `Entity:SetPos` and `Entity:SetAngles` instead.
- **Tests:** `classes/entity/SetKeyValue.lua`: "Only moves an awake prop for a moment with origin, because its physics object stays behind", "Moves a sleeping prop away from its physics object with origin until it wakes up", "Only turns an awake prop for a moment with angles, because its physics object stays behind", "Leaves the physics object of a prop_dynamic behind with origin, where props still land on it"
- **Fix:** Wiki. These key values are meant to be set before the entity spawns, which works. `Entity:SetPos` and `Entity:SetAngles` already cover the rest.
- **Issues:** none found

### ENTITY:KeyValue, WEAPON:KeyValue: returning true doesn't suppress the key value
- **Page:** [ENTITY:KeyValue](https://wiki.facepunch.com/gmod/ENTITY:KeyValue), [WEAPON:KeyValue](https://wiki.facepunch.com/gmod/WEAPON:KeyValue)
- **Added:** 2026-12-30
- **Wiki:** "Return true to suppress this KeyValue or return false or nothing to apply this key value."
- **Actual:** the return value is ignored. The key value is applied after the hook either way, both for `Entity:SetKeyValue` and for key values from the map. With a hook that returns `true`, `renderamt` still changes the alpha of the entity.
- **Tests:** `classes/entity/SetKeyValue.lua`: "Still changes the entity when ENT:KeyValue returns true", "Still changes a weapon when SWEP:KeyValue returns true". Key values from the map need a map with a scripted entity, so they're only in the repro
- **Repro:** [public](https://glua.dev/?session=712f44a1-69e0-4123-bbe5-bac273b29739)
- **Fix:** Wiki. The game's [own description of the hook](https://github.com/Facepunch/garrysmod/blob/48bccb31365af42b231b329ad0a53e94a6846790/garrysmod/gamemodes/base/entities/entities/base_entity/init.lua#L15-L20) doesn't mention a return value, and none of its scripted entities return one. Making it work now could drop key values from addons that already return `true`.
- **Issues:** none found

### Entity:SetSaveValue: most fields that hold an entity can't be set
- **Page:** [Entity:SetSaveValue](https://wiki.facepunch.com/gmod/Entity:SetSaveValue)
- **Added:** 2026-12-30
- **Wiki:** says the value can be of type `any`. It doesn't mention fields that can't be set.
- **Actual:** it returns `false` and changes nothing for most fields that hold an entity, like `m_hOwnerEntity`, `m_hEnemy`, `m_hActiveWeapon` and `m_hPhysicsAttacker`. Of the 166 that were tried, only these 11 can be set: `m_hDamageFilter`, `m_hEnemyFilter`, `m_hSpeechFilter`, `m_hFilter`, `m_hGoalEnt`, `m_hStoredPathTarget`, `m_hKiller`, `m_hThrower`, `m_hZoomOwner`, `m_hHackTarget` and `m_hPhysicsEnt`. Check the return value, and use a function like `Entity:SetOwner` where there is one.
- **Tests:** `classes/entity/SetSaveValue.lua`: "Returns false and changes nothing for the owner of an entity", "Returns false and changes nothing for most other fields that hold an entity", "Can set an entity as the damage filter", "Can set an entity as the filter of an NPC or a trigger". The other fields were tried by hand on `public`, and 88 of them on `x86-64` too
- **Fix:** Wiki. The block looks intentional. After a report, only a few fields were made settable again, and a request to unblock the ragdoll fields was turned down.
- **Issues:** [7059](https://github.com/Facepunch/garrysmod-issues/issues/7059) (closed) made the filters settable again, and a comment there asks about `m_hActiveWeapon`. [6694](https://github.com/Facepunch/garrysmod-issues/issues/6694) (closed, won't fix) is about the blocked `m_ragdoll` fields

### Entity:SetSaveValue, Entity:GetInternalVariable: angles are vectors
- **Page:** [Entity:SetSaveValue](https://wiki.facepunch.com/gmod/Entity:SetSaveValue), [Entity:GetInternalVariable](https://wiki.facepunch.com/gmod/Entity:GetInternalVariable), [Entity:GetSaveTable](https://wiki.facepunch.com/gmod/Entity:GetSaveTable)
- **Added:** 2026-12-30
- **Wiki:** doesn't mention it
- **Actual:** fields that hold angles, like `m_angRotation`, read as a `Vector` with the pitch, yaw and roll as `x`, `y` and `z`. Setting one to an `Angle` errors with `bad argument #2 to 'SetSaveValue' (Vector expected, got userdata)`.
- **Tests:** `classes/entity/SetSaveValue.lua`: "Errors when an angle is given for m_angRotation instead of a vector". `classes/entity/GetInternalVariable.lua`: "Returns angles as a vector"
- **Fix:** Wiki. Returning an `Angle` would break code that already reads these fields as a `Vector`.
- **Issues:** none found

### Entity:SetSaveValue: m_angRotation and m_vecOrigin don't move the entity
- **Page:** [Entity:SetSaveValue](https://wiki.facepunch.com/gmod/Entity:SetSaveValue)
- **Added:** 2026-12-30
- **Wiki:** doesn't mention it
- **Actual:** it returns `true`, but only `Entity:GetLocalAngles` and `Entity:GetLocalPos` change. `Entity:GetAngles` and `Entity:GetPos` keep returning the old values. An entity with a parent jumps to its new position the next time the parent moves. Use `Entity:SetAngles` and `Entity:SetPos` instead.
- **Tests:** `classes/entity/SetSaveValue.lua`: "Changes the result of GetLocalAngles for m_angRotation, but not of GetAngles", "Changes the result of GetLocalPos for m_vecOrigin, but not of GetPos", "Moves a child to its new m_vecOrigin once its parent moves"
- **Fix:** Wiki. The function only changes the saved field, and there are already functions that move the entity.
- **Issues:** none found

### Entity:SetSaveValue, Entity:GetInternalVariable: times are relative to CurTime
- **Page:** [Entity:SetSaveValue](https://wiki.facepunch.com/gmod/Entity:SetSaveValue), [Entity:GetInternalVariable](https://wiki.facepunch.com/gmod/Entity:GetInternalVariable), [Entity:GetSaveTable](https://wiki.facepunch.com/gmod/Entity:GetSaveTable)
- **Added:** 2026-12-30
- **Wiki:** doesn't mention it. An example on `Entity:GetInternalVariable` prints "-31.965000152588" for `m_flLastDamageTime`, without saying why it's negative.
- **Actual:** most fields that hold a time are in seconds from now. A time in the past is negative, and one that was never set reads as `-CurTime()`. Setting a field to `CurTime() + 10` puts it too far in the future, so use `10`. A few fields, like `m_flMoveDoneTime`, aren't relative to `CurTime()`.
- **Tests:** `classes/entity/SetSaveValue.lua`: "Takes times relative to the current time", "Does not take m_flMoveDoneTime relative to the current time". `classes/entity/GetInternalVariable.lua`: "Returns times relative to the current time, so a time that was never set is negative"
- **Fix:** Wiki. Changing it would break code that already uses relative times.
- **Issues:** none found

```lua
local pistol = ents.Create( "weapon_pistol" )
pistol:Spawn()

pistol:SetSaveValue( "m_flNextPrimaryAttack", 10 )
print( pistol:GetNextPrimaryFire() - CurTime() ) --> 10
```

## Entity use, thinking and removal

### Entity:Use: the caller defaults to the activator
- **Page:** [Entity:Use](https://wiki.facepunch.com/gmod/Entity:Use(function))
- **Added:** 2026-12-30
- **Wiki:** the default for `caller` is "NULL"
- **Actual:** without a caller, `ENTITY:Use` gets the activator as its caller. Passing `NULL` does the same.
- **Tests:** `classes/entity/Use.lua`: "Uses the activator as the caller without one, with USE_ON and a value of 0", "Uses the activator as the caller when it's given NULL"
- **Fix:** Wiki. Only the default on the page is wrong.
- **Issues:** none found

### Entity:Use: skips GM:PlayerUse and the use type
- **Page:** [Entity:Use](https://wiki.facepunch.com/gmod/Entity:Use(function))
- **Added:** 2026-12-30
- **Wiki:** "Simulates a `+use` action on an entity."
- **Actual:** `GM:PlayerUse` doesn't run, so a hook that returns `false` can't stop it. The entity's use type is ignored too: `ENTITY:Use` runs for every call, even with `SIMPLE_USE` or `DIRECTIONAL_USE`.
- **Tests:** `classes/entity/Use.lua`: "Can't be stopped with GM:PlayerUse", "Runs ENT:Use every time, whatever the use type is"
- **Fix:** Wiki. Running the hook now could block calls that work today.
- **Issues:** none found

### Enums/_USE: DIRECTIONAL_USE stops ENTITY:Use from running
- **Page:** [Enums/_USE](https://wiki.facepunch.com/gmod/Enums/_USE)
- **Added:** 2026-12-30
- **Wiki:** "Like a wheel turning."
- **Actual:** `ENTITY:Use` never runs when a player presses, holds or releases their use key. It only runs when something calls `Entity:Use`.
- **Tests:** `classes/entity/SetUseType.lua`: "Never runs ENT:Use for a normal key press with DIRECTIONAL_USE". `classes/entity/Use.lua`: "Runs ENT:Use every time, whatever the use type is"
- **Fix:** Wiki. The other three types already cover pressing, holding and releasing the key, so the page only has to say that this one ignores it.
- **Issues:** none found

### Entity:NextThink: the time isn't relative, and 0 stops the entity from thinking
- **Page:** [Entity:NextThink](https://wiki.facepunch.com/gmod/Entity:NextThink)
- **Added:** 2026-12-30
- **Wiki:** "Controls when, relative to Global.CurTime, the Entity will next run its Think function." The argument is described as "The timestamp, relative to Global.CurTime, when the next think should occur."
- **Actual:** it takes a time like `CurTime() + 1`. A time that already passed, such as `1`, runs `ENTITY:Think` as soon as possible. `0` and negative numbers stop it from running until `Entity:NextThink` is called again.
- **Tests:** `classes/entity/NextThink.lua`: "Decides when ENT:Think runs next when it's called from outside", "Runs ENT:Think on the next tick for a time that already passed", "Stops ENT:Think from running for -1 and 0 until it's called again"
- **Fix:** Wiki. The page's own example uses `CurTime() + 1`, so only the two descriptions are misleading.
- **Issues:** none found

### Entity:CallOnRemove: errors don't stop other EntityRemoved hooks
- **Page:** [Entity:CallOnRemove](https://wiki.facepunch.com/gmod/Entity:CallOnRemove)
- **Added:** 2026-12-30
- **Wiki:** "An error being thrown inside `removeFunc` will stop other `EntityRemoved` hooks from executing."
- **Actual:** the error is printed, and the other functions and `GM:EntityRemoved` hooks still run.
- **Tests:** `classes/entity/CallOnRemove.lua`: "Keeps running the other functions and EntityRemoved hooks when each function throws an error"
- **Fix:** Wiki. The game fixed this in [133d3c8](https://github.com/Facepunch/garrysmod/commit/133d3c8bd4a3bc9213e826a7d473c215e9d611c5) on 2025-12-12, and every branch has it. The warning on the page is out of date.
- **Issues:** none found

### Entity:DeleteOnRemove: doesn't remove players
- **Page:** [Entity:DeleteOnRemove](https://wiki.facepunch.com/gmod/Entity:DeleteOnRemove)
- **Added:** 2026-12-30
- **Wiki:** "Whenever the entity is removed, entityToRemove will be removed also."
- **Actual:** a player stays on the server. The console says `Refusing to delete entity 'player'!`, but there is no Lua error.
- **Tests:** `classes/entity/DeleteOnRemove.lua`: "Does not remove players"
- **Fix:** Wiki. The message shows that the game refuses on purpose. The `Entity:Remove` page already says that it does nothing to players, but this page doesn't.
- **Issues:** [3409](https://github.com/Facepunch/garrysmod-issues/issues/3409) (closed) reported that this function could remove the world, which was fixed

### Entity:DontDeleteOnRemove: misses an entity that was added twice in a row
- **Page:** [Entity:DontDeleteOnRemove](https://wiki.facepunch.com/gmod/Entity:DontDeleteOnRemove)
- **Added:** 2026-12-30
- **Wiki:** "This removes the argument entity from an ent's list of entities to 'delete on remove'"
- **Actual:** an entity that was given to `Entity:DeleteOnRemove` twice in a row is still removed after one call. If another entity was added in between, one call is enough. It seems to skip the next entry on the list after each one it takes off, so four in a row take three calls.
- **Tests:** `classes/entity/DontDeleteOnRemove.lua`: "Still removes an entity that was added twice in a row", "Only keeps an entity that was added four times in a row after three calls", "Keeps an entity that was added twice with another one in between"
- **Repro:** [public](https://glua.dev/?session=a68e3fc7-bde1-4827-b973-efc7ee16e591)
- **Fix:** Game. One call should take off every copy, and it shouldn't depend on the order they were added in.
- **Issues:** none found

### Entity:Ignite: props burn half a second longer, and headcrabs 10 seconds longer
- **Page:** [Entity:Ignite](https://wiki.facepunch.com/gmod/Entity:Ignite)
- **Added:** 2026-12-30
- **Wiki:** "How long to keep the entity ignited, in seconds."
- **Actual:** a prop stays on fire for 0.5 to 0.7 seconds longer, so a length of `0` still burns for about 0.6 seconds. It isn't hurt during the extra time. Players and most NPCs stop about 0.2 seconds after the given length at most. A headcrab burns for 10 more seconds when its health is higher than the length, which is usually enough to kill it.
- **Tests:** `classes/entity/Ignite.lua`: "Burns for longer than the given length, even when it's 0", "Does not hurt a prop while it burns for longer than the given length", "Stops burning players and NPCs soon after the given length", "Keeps burning a headcrab after the given length when its health is higher than the length". The 10 seconds were measured by hand on `npc_headcrab`, `npc_headcrab_fast` and `npc_headcrab_black`
- **Fix:** Wiki. The extra time does no damage to props, so there it only matters to code that checks `Entity:IsOnFire`. For headcrabs it looks intentional, because it's always 10 seconds and depends on their health.
- **Issues:** [1281](https://github.com/Facepunch/garrysmod-issues/issues/1281) (closed) is about `Entity:IsOnFire` staying `true` forever, which was fixed. This isn't reported

### Entity:Ignite: a second call does nothing to a burning prop_physics
- **Page:** [Entity:Ignite](https://wiki.facepunch.com/gmod/Entity:Ignite)
- **Added:** 2026-12-30
- **Wiki:** doesn't mention it
- **Actual:** a `prop_physics`, `prop_dynamic` or `npc_zombie` that's already on fire ignores the new length. On players, ragdolls, scripted entities and most other NPCs, the new length replaces the remaining time. Calling `Entity:Extinguish` first makes the new length work on a `prop_physics` too.
- **Tests:** `classes/entity/Ignite.lua`: "Does not burn for longer when it's ignited again", "Burns for longer when it's extinguished before it's ignited again", "Replaces the remaining time when a player or npc_citizen is ignited again", "Does not burn npc_zombie for longer when it's ignited again". The other classes were tried by hand
- **Fix:** Wiki. `Entity:Extinguish` avoids the problem, so a note is enough.
- **Issues:** none found

### Entity:Ignite: the radius reaches half as far, and doesn't ignite everything
- **Page:** [Entity:Ignite](https://wiki.facepunch.com/gmod/Entity:Ignite)
- **Added:** 2026-12-30
- **Wiki:** "The radius of the ignition, will ignite everything around the entity that is in this radius."
- **Actual:** the fire only reaches half of the radius, measured to the center of a prop. With a radius of `200`, a crate 90 units away is hurt and catches fire, and nothing happens to one 110 units away. Everything in reach is hurt, but not everything catches fire. Wooden crates, `npc_zombie` and `npc_headcrab` do. Players, metal props, `npc_citizen` and `npc_combine_s` don't, although they burn when `Entity:Ignite` is called on them.
- **Tests:** `classes/entity/Ignite.lua`: "Only hurts and ignites things within half of the radius", "Hurts a player in the radius without setting them on fire", "Hurts a metal prop in the radius without setting it on fire". The NPCs were tried by hand
- **Fix:** Wiki. Doubling the reach would make existing fires hurt and ignite more than they do now.
- **Issues:** none found

### Entity:AddGesture: returns -1 when it can't play the gesture
- **Page:** [Entity:AddGesture](https://wiki.facepunch.com/gmod/Entity:AddGesture)
- **Added:** 2026-12-30
- **Wiki:** "Layer ID of the started gesture, used to manipulate the played gesture by other functions."
- **Actual:** nothing is played and `-1` is returned when the model has no animation for the activity, or when all 15 layers are in use. Check for it before using the ID.
- **Tests:** `classes/entity/AddGesture.lua`: "Returns -1 when the model doesn't have the activity", "Returns -1 when all 15 layers are in use"
- **Fix:** Wiki. Layer IDs start at 0, so `-1` is a clear way to say that it failed. The page just leaves it out.
- **Issues:** none found

### Structures/Bullet: the inflictor defaults to the shooter
- **Page:** [Structures/Bullet](https://wiki.facepunch.com/gmod/Structures/Bullet)
- **Added:** 2026-12-30
- **Wiki:** the default for `Inflictor` is "NULL"
- **Actual:** without one, the inflictor in `GM:EntityTakeDamage` is the entity that fires the bullet. That's normally the entity that `Entity:FireBullets` was called on. When it's called on a `weapon_smg1`, `weapon_pistol` or `weapon_ar2` that a player holds, the player fires the bullet, so the player is the inflictor and the weapon is the attacker. `weapon_shotgun`, `weapon_357` and scripted weapons fire it themselves. `GM:EntityFireBullets` still gets `NULL`.
- **Tests:** `classes/entity/FireBullets.lua`: "Hurts what it hits right away, with 1 damage by default", "Passes a NULL inflictor to GM:EntityFireBullets when none is given", "Uses the player as the inflictor when it's called on the weapon_smg1 they hold, but not on their weapon_shotgun". The other weapons were tried by hand
- **Fix:** Wiki. The page already explains the default for `Attacker`, so it only has to do the same for `Inflictor`.
- **Issues:** [6150](https://github.com/Facepunch/garrysmod-issues/issues/6150) (closed) and [599](https://github.com/Facepunch/garrysmod-issues/issues/599) (closed) are about the inflictor being the player when they shoot a weapon normally. It's the weapon now

## Entity networking

### Entity:NetworkVar, Entity:NetworkVarElement: KeyName isn't enough for SetKeyValue and inputs
- **Page:** [Entity:NetworkVar](https://wiki.facepunch.com/gmod/Entity:NetworkVar), [Entity:NetworkVarElement](https://wiki.facepunch.com/gmod/Entity:NetworkVarElement), [Editable Entities](https://wiki.facepunch.com/gmod/Editable_Entities), [Entity:SetNetworkVarsFromMapInput](https://wiki.facepunch.com/gmod/Entity:SetNetworkVarsFromMapInput)
- **Added:** 2026-12-30
- **Wiki:** `Entity:NetworkVar` says "Allows the NetworkVar to be set using Entity:SetKeyValue.", and `Entity:NetworkVarElement` refers to it. Editable Entities says "it will also allow map-makers to create maps containing your entity and set these variables directly from Hammer I/O."
- **Actual:** `Entity:SetKeyValue` and inputs like `SetAmount` leave the variable at its old value. The entity has to pass key values to `Entity:SetNetworkKeyValue` in `ENTITY:KeyValue`, and inputs to `Entity:SetNetworkVarsFromMapInput` in `ENTITY:AcceptInput`. The base entities don't do either. Inputs also only work for a variable that has an `Edit` table, and they're named after the `KeyName`. With `KeyName = "cost"`, the input is `SetCost`.
- **Tests:** `classes/entity/NetworkVar.lua`: "Does not let SetKeyValue change a variable with a KeyName on its own", "Lets SetKeyValue change a variable when ENT:KeyValue calls SetNetworkKeyValue", "Only lets an input change a variable when ENT:AcceptInput calls SetNetworkVarsFromMapInput", "Names the input after the KeyName, and only has one for a variable with Edit". `classes/entity/NetworkVarElement.lua`: "Lets SetKeyValue change one number by its KeyName, but only when ENT:KeyValue calls SetNetworkKeyValue"
- **Fix:** Wiki. The pages of `Entity:SetNetworkKeyValue` and `Entity:SetNetworkVarsFromMapInput` explain which hooks to use, but the first three pages don't link to them. The page of `Entity:SetNetworkVarsFromMapInput` should also say that the variable needs an `Edit` table, because its example says that mappers can set all of them.
- **Issues:** none found

```lua
function ENT:KeyValue( key, value )
    self:SetNetworkKeyValue( key, value )
end

function ENT:AcceptInput( name, activator, caller, data )
    return self:SetNetworkVarsFromMapInput( name, data )
end
```

### Entity:NetworkVarElement: automatic slots use a whole vector for each number
- **Page:** [Entity:NetworkVarElement](https://wiki.facepunch.com/gmod/Entity:NetworkVarElement)
- **Added:** 2026-12-30
- **Wiki:** "This can be omitted entirely (arguments will shift) and it will use the next available slot."
- **Actual:** each call without a slot takes a new `Vector` or `Angle`, so an `x` and a `y` end up in two different vectors. The 33rd call errors with `table index is nil`, because there are only 32 slots. Numbers only share a vector when they're given the same slot.
- **Tests:** `classes/entity/NetworkVarElement.lua`: "Uses up a whole vector for each number without a slot", "Errors for a 33rd number without a slot", "Keeps several numbers in one vector"
- **Fix:** Wiki. The slot is chosen the way the page says, but the page should explain how to share one, because that's what the function is for.
- **Issues:** none found

### Entity:NetworkVarNotify: doesn't run for NetworkVarElement
- **Page:** [Entity:NetworkVarNotify](https://wiki.facepunch.com/gmod/Entity:NetworkVarNotify)
- **Added:** 2026-12-30
- **Wiki:** "Creates a callback that will execute when the given network variable changes - that is, when the Set<name>() function is run."
- **Actual:** the callback is accepted for a variable from `Entity:NetworkVarElement`, but it doesn't run when the `Set` function is called. This was only tested on the server.
- **Tests:** `classes/entity/NetworkVarNotify.lua`: "Never runs for a variable from NetworkVarElement"
- **Repro:** [public](https://glua.dev/?session=ae5afb6f-6a4d-477e-b75d-ef678daafe84)
- **Fix:** Game. The `Set` function from `Entity:NetworkVar` [runs the callbacks](https://github.com/Facepunch/garrysmod/blob/48bccb31365af42b231b329ad0a53e94a6846790/garrysmod/lua/includes/extensions/entity.lua#L366-L369), and the one from `Entity:NetworkVarElement` [doesn't](https://github.com/Facepunch/garrysmod/blob/48bccb31365af42b231b329ad0a53e94a6846790/garrysmod/lua/includes/extensions/entity.lua#L416-L420).
- **Issues:** none found

### Entity:SetNW2VarProxy: misses changes made with the key in another case
- **Page:** [Entity:SetNW2VarProxy](https://wiki.facepunch.com/gmod/Entity:SetNW2VarProxy), [Entity:SetNetworked2VarProxy](https://wiki.facepunch.com/gmod/Entity:SetNetworked2VarProxy)
- **Added:** 2026-12-30
- **Wiki:** "Sets a function to be called when the NW2Var changes."
- **Actual:** NW2 keys ignore case, so `Entity:SetNW2Int( "amount", 2 )` also changes what `Entity:GetNW2Int( "Amount" )` returns. A function for `"Amount"` doesn't run for that change. `Entity:SetNWVarProxy` ignores case, so code that's changed from NW to NW2 can stop working.
- **Tests:** `classes/entity/SetNW2VarProxy.lua`: "Does not run for other keys, or for its own key in another case", "Misses a change to its own value when the key is written in another case". `classes/entity/SetNWVarProxy.lua`: "Does not run for other keys, but runs for its own key in any case"
- **Repro:** [public](https://glua.dev/?session=cef76f93-e658-4ed1-8736-15f4ae913121)
- **Fix:** Game. The variable changes but its function doesn't run, because the function is [looked up by the exact key](https://github.com/Facepunch/garrysmod/blob/48bccb31365af42b231b329ad0a53e94a6846790/garrysmod/lua/includes/extensions/entity.lua#L657).
- **Issues:** none found

### Entity:SetNW2VarProxy: runs before the value changes
- **Page:** [Entity:SetNW2VarProxy](https://wiki.facepunch.com/gmod/Entity:SetNW2VarProxy), [Entity:SetNetworked2VarProxy](https://wiki.facepunch.com/gmod/Entity:SetNetworked2VarProxy)
- **Added:** 2026-12-30
- **Wiki:** "Sets a function to be called when the NW2Var changes." Only `GM:EntityNetworkedVarChanged`, which it links to, says that it's "fired before the client value is actually changed".
- **Actual:** `Entity:GetNW2Int` still returns the old value inside of the function, on the server too. A value that the function sets for the same key is overwritten. `Entity:SetNWVarProxy` runs after the change, so there the function's value is kept.
- **Tests:** `classes/entity/SetNW2VarProxy.lua`: "Runs before the value changes, unlike SetNWVarProxy", "Overwrites a value that the callback sets for the same key". `classes/entity/SetNWVarProxy.lua`: "Runs after the value changed, unlike SetNW2VarProxy"
- **Fix:** Wiki. The page of the hook already documents this order, and changing it could break code that relies on it.
- **Issues:** none found

```lua
ent:SetNW2VarProxy( "Amount", function( self, key, old, new )
    if new > 100 then self:SetNW2Int( key, 100 ) end
end )

ent:SetNW2Int( "Amount", 150 )
print( ent:GetNW2Int( "Amount" ) ) --> 150
```

### Entity:SetNWVarProxy: the old value is wrong on older builds
- **Page:** [Entity:SetNWVarProxy](https://wiki.facepunch.com/gmod/Entity:SetNWVarProxy), [Entity:SetNetworkedVarProxy](https://wiki.facepunch.com/gmod/Entity:SetNetworkedVarProxy)
- **Added:** 2026-12-30
- **Wiki:** "any oldval - The old value". The example output is "Key nil Value" and "Key Value Table".
- **Actual:** `public` and `prerelease` (version 261203) pass the new value as the old value too, so the example prints `Key Value Value` and `Key Table Table`. `dev` and `x86-64` (version 261211) pass the right one.
- **Tests:** `classes/entity/SetNWVarProxy.lua`: "Runs the callback with the entity, key, old value and new value (since 2026.12.11)", "Runs the callback with the new value as the old value (before 2026.12.11)", "Passes nil as the old value when the key was never set (since 2026.12.11)", "Passes the new value as the old value when the key was never set (before 2026.12.11)"
- **Repro:** [public](https://glua.dev/?session=ffe527f8-a16f-4250-a2be-01e9ddfa0e2c), [dev](https://glua.dev/?session=9d690f87-15bf-4cab-8dc5-dc3ca2b49555)
- **Fix:** Wiki. The game is already fixed on `dev` and `x86-64` in version 261211.
- **Issues:** none found

## player

### player.CreateNextBot: the bot holds IN_DUCK and crouches
- **Page:** [player.CreateNextBot](https://wiki.facepunch.com/gmod/player.CreateNextBot)
- **Added:** 2026-12-30
- **Wiki:** "Similar to the serverside command "bot", this function creates a new Player bot with the given name." It doesn't mention crouching.
- **Actual:** every command from the bot has `IN_DUCK` set, so a new bot crouches and is 36 units tall instead of 72. It stands after `Player:Spawn`, although the key is still held. Clearing the buttons in `GM:StartCommand` keeps it standing. Bots from the `bot` command hold no keys and stand.
- **Tests:** `libraries/player/CreateNextBot.lua`: "Makes a bot that holds IN_DUCK in every command and crouches", "Makes a bot that only stands while GM:StartCommand clears its buttons", "Makes a bot that stands after Spawn, although it still holds IN_DUCK", "Differs from the bot command, whose bots hold no keys and stand"
- **Repro:** [public](https://glua.dev/?session=12852ace-68a3-4294-99a8-69c03435c15a)
- **Fix:** Game. Nothing told the bot to crouch, and bots from the `bot` command don't.
- **Issues:** none found

```lua
local bot = player.CreateNextBot( "Test" )

timer.Simple( 1, function()
    print( bot:Crouching() ) --> true
end )
```

### player.CreateNextBot: the number goes in front of a name that's already used
- **Page:** [player.CreateNextBot](https://wiki.facepunch.com/gmod/player.CreateNextBot)
- **Added:** 2026-12-30
- **Wiki:** "using an already existing name will append brackets at the end of it with a number pertaining it. Example: "Bot name test", "Bot name test(1)"."
- **Actual:** the second bot is named `(1)Bot name test`. The number is added a tick later, so `Player:Nick` still returns the name without it right after the call.
- **Tests:** `libraries/player/CreateNextBot.lua`: "Puts a number in front of a name that's already used, but not right away"
- **Fix:** Wiki. The names still end up unique, so only the page is wrong.
- **Issues:** none found

```lua
player.CreateNextBot( "Test" )
local bot = player.CreateNextBot( "Test" )
print( bot:Nick() ) --> Test

timer.Simple( 1, function()
    print( bot:Nick() ) --> (1)Test
end )
```

## idk where you'd document this in the wiki

### Bones stay behind for up to 0.1 seconds after an entity moves
On `public` and `prerelease` (version 261203), the server keeps using an entity's old bone and attachment positions for up to 0.1 seconds after the entity moves. On `dev` and `x86-64` (version 261211), they update as soon as it moves. `util.TraceLine` can miss the entity until they update.

This happens once something has read the bones. Some entities, like a `prop_dynamic` with a player model, are already cached when they spawn.

```lua
-- kleiner is a prop_dynamic that spawned at 0 0 0
kleiner:SetPos( Vector( 500, 0, 0 ) )

local headPos = kleiner:GetBonePosition( kleiner:LookupBone( "ValveBiped.Bip01_Head1" ) )
print( math.Round( headPos.x ) ) --> -1 on public and prerelease, 499 on dev and x86-64
```

- **Added:** 2026-12-29
- **Tests:** the "before 2026.12.11" and "since 2026.12.11" cases in `classes/entity/GetBonePosition.lua`
- **Repro:** [public](https://glua.dev/?session=ea67afec-de2a-41e8-847b-7ca36422824a), [prerelease](https://glua.dev/?session=1326593a-872f-4f3b-a6ea-aef58392cfe0), [dev](https://glua.dev/?session=448a3569-c933-4afd-a794-cc8825867bd9), [x86-64](https://glua.dev/?session=75811f7b-fc11-41df-b178-93ac6785a45f)
- **Fix:** Wiki. The game is already fixed on `dev` and `x86-64`.
- **Issues:** [4142](https://github.com/Facepunch/garrysmod-issues/issues/4142) (open) is about line traces missing moving entities because of these old positions. [3507](https://github.com/Facepunch/garrysmod-issues/issues/3507) (closed, intentional) is about `prop_physics` bones updating late
