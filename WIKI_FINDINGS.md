# Wiki findings

Places where the [Garry's Mod wiki](https://wiki.facepunch.com/gmod/) is wrong or leaves out something that would lead a developer to write broken code. Every entry was seen on a real server.

This file only lists open problems. Delete an entry once the wiki is fixed.

What belongs here, and how to apply an entry to the wiki, is in [LLM_GUIDE.md](LLM_GUIDE.md#wiki-findings).

## Format

```md
### <Page>: <what's wrong, in one line>
- **Page:** [<Page>](https://wiki.facepunch.com/gmod/<Page>)
- **Added:** <YYYY-MM-DD>
- **Wiki:** <the exact words that are wrong, in quotes, or what the page doesn't mention>
- **Actual:** <what happens instead, with real values, and which branches if they differ>
- **Proof:** `<test file>`: "<case name>", "<case name>"
```

- One heading per problem, so `grep '^###' WIKI_FINDINGS.md` lists everything that's open. A page can have several.
- `<Page>` is the page's address on the wiki, like `string.rep` or `Enums/DMG`. If the problem is on several pages, link each one.
- The quote shows whether the page has changed since. If it's gone, read the page again before trusting the entry.
- Test files are relative to `lua/tests/gmod/unit/`, and case names are exact.
- If a problem can't be tested, say why under **Proof** and describe how it was seen.
- Add a Lua snippet when a few lines can show the problem. `-->` marks the result. In snippets, `physObj` is the physics object of a spawned `prop_physics`.
- "32-bit" means `public`, `prerelease` and `dev`. An entry that names no branch applies to all four.
- Keep **Added** when you edit an entry.

## string

### string.NiceSize: the example output is wrong
- **Page:** [string.NiceSize](https://wiki.facepunch.com/gmod/string.NiceSize)
- **Added:** 2026-07-10
- **Wiki:** the example `print(string.NiceSize(64512))` outputs "63 KB"
- **Actual:** it gives `64.51 KB`. Units are 1000-based and rounded to two decimals.
- **Proof:** `libraries/string/NiceSize.lua`: "Scales units by 1000 rather than 1024", "Formats each unit tier with two decimals"

```lua
string.NiceSize( 64512 ) --> "64.51 KB"
string.NiceSize( 1024 ) --> "1.02 KB"
```

### string.ToMinutesSecondsMilliseconds: the example output is outdated, and hours are dropped
- **Page:** [string.ToMinutesSecondsMilliseconds](https://wiki.facepunch.com/gmod/string.ToMinutesSecondsMilliseconds)
- **Added:** 2026-08-14
- **Wiki:** the example `print( string.ToMinutesSecondsMilliseconds( 61.128 ) )` outputs "01:01:13"
- **Actual:** the last field is thousandths, not hundredths. Hours are dropped without a warning.
- **Proof:** `libraries/string/ToMinutesSecondsMilliseconds.lua`: "Expresses the fraction field as thousandths". The dropped hours come from `string.FormattedTime`, covered by `libraries/string/FormattedTime.lua`: "Omits hours from the formatted string form"

```lua
string.ToMinutesSecondsMilliseconds( 61.128 ) --> "01:01:128"
string.ToMinutesSecondsMilliseconds( 3690.5 ) --> "01:30:500"
```

### string.rep: fractional counts aren't rounded on x86-64
- **Page:** [string.rep](https://wiki.facepunch.com/gmod/string.rep)
- **Added:** 2026-08-14
- **Wiki:** "Times to repeat, this value gets rounded internally."
- **Actual:** 32-bit rounds the count, but x86-64 truncates it.
- **Proof:** `libraries/string/rep.lua`: "Truncates fractional repetition counts (x86-64)", "Rounds fractional repetition counts to the nearest integer (base)"

```lua
string.rep( "ab", 2.7 ) --> "abab" on x86-64, "ababab" on 32-bit
```

### string.Trim, string.TrimLeft, string.TrimRight: the character argument is matched literally
- **Page:** [string.Trim](https://wiki.facepunch.com/gmod/string.Trim), [string.TrimLeft](https://wiki.facepunch.com/gmod/string.TrimLeft), [string.TrimRight](https://wiki.facepunch.com/gmod/string.TrimRight)
- **Added:** 2026-07-10
- **Wiki:** the default is "%s", which suggests that patterns work. `string.Trim` says "String to match - can be multiple characters."
- **Actual:** patterns are escaped, so passing `%s` yourself doesn't trim spaces. With several characters, only the last one can repeat. Nothing is trimmed unless the whole argument is present at each trimmed end.
- **Proof:** `libraries/string/Trim.lua`: "Escapes pattern magic in the character argument", "Repeats only the last character of a multi-character argument", "Leaves the string untouched when a multi-character argument is missing from either end". `libraries/string/TrimLeft.lua` and `libraries/string/TrimRight.lua`: "Repeats only the last character of a multi-character argument"

```lua
string.Trim( " hi ", "%s" ) --> " hi "
string.Trim( "aahiaa", "[ab]" ) --> "aahiaa"
string.Trim( "youuu hi youuu", "you" ) --> " hi "
string.Trim( "youyou hi youyou", "you" ) --> "you hi you"
string.Trim( "hi you", "you" ) --> "hi you"
```

### string.format: integer specifiers differ between branches
- **Page:** [string.format](https://wiki.facepunch.com/gmod/string.format)
- **Added:** 2026-08-14
- **Wiki:** doesn't mention fractions. The example shows `%u` of `-100` as "4294967196", which is only right on 32-bit.
- **Actual:** integer specifiers round fractions on 32-bit but truncate them on x86-64. Negative `%u`, `%x` and `%o` wrap at 32 bits on 32-bit and at 64 bits on x86-64.
- **Proof:** `libraries/string/format/integers.lua`: "Truncates fractional numbers toward zero for integer specifiers (x86-64)", "Rounds fractional numbers to the nearest integer for integer specifiers (base)", "Wraps negative numbers to 64 bits for unsigned specifiers (x86-64)", "Wraps negative numbers to 32 bits for unsigned specifiers (base)"

```lua
string.format( "%d", 41.9 ) --> "41" on x86-64, "42" on 32-bit
string.format( "%u", -1 ) --> "18446744073709551615" on x86-64, "4294967295" on 32-bit
string.format( "%x", -1 ) --> "ffffffffffffffff" on x86-64, "ffffffff" on 32-bit
```

### string.FormattedTime: hours are lost when a format is given
- **Page:** [string.FormattedTime](https://wiki.facepunch.com/gmod/string.FormattedTime)
- **Added:** 2026-09-20
- **Wiki:** doesn't say which values the format receives
- **Actual:** it only receives minutes, seconds and milliseconds, in that order.
- **Proof:** `libraries/string/FormattedTime.lua`: "Omits hours from the formatted string form"

```lua
string.FormattedTime( 3725, "%02i:%02i:%02i" ) --> "02:05:00"
```

### Structures/FormattedTime: ms isn't a whole number
- **Page:** [Structures/FormattedTime](https://wiki.facepunch.com/gmod/Structures/FormattedTime)
- **Added:** 2026-12-02
- **Wiki:** only describes `ms` as "milliseconds"
- **Actual:** it's an unrounded float.
- **Proof:** `libraries/string/FormattedTime.lua`: "Leaves the millisecond field as an unrounded float"

```lua
string.FormattedTime( 90.55 ).ms --> 549.9999999999972
```

### string.ToMinutesSeconds: hours are dropped
- **Page:** [string.ToMinutesSeconds](https://wiki.facepunch.com/gmod/string.ToMinutesSeconds)
- **Added:** 2026-07-10
- **Wiki:** only says "Returns given time in "MM:SS" format."
- **Actual:** the minutes wrap at 60, so an hour or more looks like a short time.
- **Proof:** `libraries/string/ToMinutesSeconds.lua`: "Wraps at one hour instead of exceeding 59 minutes"

```lua
string.ToMinutesSeconds( 3690 ) --> "01:30"
```

### string.Left, string.Right: a count of 0 gives opposite results
- **Page:** [string.Left](https://wiki.facepunch.com/gmod/string.Left), [string.Right](https://wiki.facepunch.com/gmod/string.Right)
- **Added:** 2026-07-10
- **Wiki:** neither page mentions a count of `0`
- **Actual:** `string.Left` returns an empty string, but `string.Right` returns the whole string.
- **Proof:** `libraries/string/Left.lua`: "Returns an empty string for a zero count or empty input". `libraries/string/Right.lua`: "Returns the whole string for a zero count"

```lua
string.Left( "abcdef", 0 ) --> ""
string.Right( "abcdef", 0 ) --> "abcdef"
```

### string.SetChar: an index of 0 or below duplicates part of the string
- **Page:** [string.SetChar](https://wiki.facepunch.com/gmod/string.SetChar)
- **Added:** 2026-07-10
- **Wiki:** only says "The character index; 1 is the first from the left."
- **Actual:** it doesn't error. Part of the string ends up on both sides of the replacement.
- **Proof:** `libraries/string/SetChar.lua`: "Duplicates parts of the string for indices at or below zero"

```lua
string.SetChar( "abc", 0, "z" ) --> "abczabc"
string.SetChar( "abc", -1, "z" ) --> "abzabc"
```

### string.Interpolate: some placeholders and values don't work
- **Page:** [string.Interpolate](https://wiki.facepunch.com/gmod/string.Interpolate)
- **Added:** 2026-07-10
- **Wiki:** doesn't mention any limits on placeholder names or values
- **Actual:** numeric placeholders are never replaced, missing keys leave the placeholder in place, and `true` or table values error.
- **Proof:** `libraries/string/Interpolate.lua`: "Never substitutes numeric placeholders even with matching string keys", "Leaves placeholders without a lookup entry untouched", "Errors when the lookup value is a boolean true or a table"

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
- **Proof:** `libraries/string/Comma.lua`: "Errors when the separator is not a string", "Errors when the separator contains a digit"

```lua
string.Comma( 1234, 5 ) --> error: bad argument #2 to 'string.Comma' (string expected, got number)
string.Comma( 1234, "1" ) --> error: bad argument #2 to 'string.Comma' (non-numerical values expected, got 1)
```

### string.JavascriptSafe: doesn't list what it escapes
- **Page:** [string.JavascriptSafe](https://wiki.facepunch.com/gmod/string.JavascriptSafe)
- **Added:** 2026-09-18
- **Wiki:** only says "Escapes special characters for JavaScript in a string"
- **Actual:** backticks, `$`, `{` and `}` are escaped along with quotes, backslashes and control characters, so template literals are safe. `/` isn't escaped, so `</script>` passes through unchanged.
- **Proof:** `libraries/string/JavascriptSafe.lua`: "Escapes the template literal characters", "Leaves plain text and forward slashes unchanged"

```lua
string.JavascriptSafe( "`${a}`" ) --> [[\`\$\{a\}\`]]
string.JavascriptSafe( "</script>" ) --> "</script>"
```

### string.FromColor: fractional components differ between branches
- **Page:** [string.FromColor](https://wiki.facepunch.com/gmod/string.FromColor)
- **Added:** 2026-09-18
- **Wiki:** doesn't mention fractional components
- **Actual:** they're rounded on 32-bit but truncated on x86-64.
- **Proof:** `libraries/string/FromColor.lua`: "Truncates fractional components (x86-64)", "Rounds fractional components to the nearest integer (base)"

```lua
string.FromColor( Color( 1.9, 2.2, 3.1, 4.7 ) ) --> "1 2 3 4" on x86-64, "2 2 3 5" on 32-bit
```

### string.NiceTime: always rounds down, and negative times aren't converted
- **Page:** [string.NiceTime](https://wiki.facepunch.com/gmod/string.NiceTime)
- **Added:** 2026-09-18
- **Wiki:** only says "Formats the supplied number (in seconds) to the highest possible time unit."
- **Actual:** partial units are cut off, and negative times always stay in seconds.
- **Proof:** `libraries/string/NiceTime.lua`: "Truncates partial units instead of rounding", "Formats negative durations as negative seconds"

```lua
string.NiceTime( 659 ) --> "10 minutes"
string.NiceTime( -600 ) --> "-600 seconds"
```

### string.gmatch: a leading ^ isn't an anchor
- **Page:** [string.gmatch](https://wiki.facepunch.com/gmod/string.gmatch)
- **Added:** 2026-09-18
- **Wiki:** doesn't mention anchors
- **Actual:** a leading `^` matches a literal caret, unlike in `string.match` and `string.find`.
- **Proof:** `libraries/string/gmatch.lua`: "Treats a leading caret as a literal character rather than an anchor"

```lua
string.gmatch( "aaa", "^a" )() --> nil
string.gmatch( "x^a", "^a" )() --> "^a"
```

## file

### file.Size: a missing file returns 0
- **Page:** [file.Size](https://wiki.facepunch.com/gmod/file.Size)
- **Added:** 2026-12-29
- **Wiki:** "The file size in bytes, or `-1` if the file is not found."
- **Actual:** a missing file or unknown search path returns `0`, the same as an empty file.
- **Proof:** `libraries/file/Size.lua`: "Returns 0 for a missing file", "Returns 0 when the search path is unknown", "Returns 0 for an empty file"

```lua
file.Size( "missing.txt", "DATA" ) --> 0
```

### file.Find: most invalid paths return empty tables
- **Page:** [file.Find](https://wiki.facepunch.com/gmod/file.Find)
- **Added:** 2026-12-29
- **Wiki:** "A table of found files, or `nil` if the path is invalid."
- **Actual:** an unknown search path or missing folder returns two empty tables. Both results are `nil` only when the name contains `?` or leaves the search path with `../`.
- **Proof:** `libraries/file/Find.lua`: "Returns empty tables when the search path is unknown", "Returns empty tables when the directory is missing", "Returns nil when the name contains a question mark", "Returns nil when leaving the search path"

```lua
file.Find( "*", "NOT_A_PATH" ) --> {}, {}
file.Find( "missing/*", "DATA" ) --> {}, {}
file.Find( "?.txt", "DATA" ) --> nil, nil
file.Find( "../*", "DATA" ) --> nil, nil
```

### file.Read: case is ignored in DATA on Linux
- **Page:** [file.Read](https://wiki.facepunch.com/gmod/file.Read)
- **Added:** 2026-12-29
- **Wiki:** "SRCDS on Linux seems to force file/directory creation to lowercase, but will not modify read operations."
- **Actual:** reading `HELLO.TXT` from `DATA` on Linux returns the contents of `hello.txt`.
- **Proof:** `libraries/file/Read.lua`: "Ignores case in DATA"

```lua
file.Write( "hello.txt", "Hello World" )
file.Read( "HELLO.TXT", "DATA" ) --> "Hello World"
```

### file.AsyncRead: an empty file is reported as a failure
- **Page:** [file.AsyncRead](https://wiki.facepunch.com/gmod/file.AsyncRead)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention empty files
- **Actual:** an empty file that exists gives the callback `FSASYNC_ERR_FILEOPEN`, the same as a missing file.
- **Proof:** `libraries/file/AsyncRead.lua`: "Reports FSASYNC_ERR_FILEOPEN for an empty file that exists"

### file.AsyncRead: the callback can run before or after the function returns
- **Page:** [file.AsyncRead](https://wiki.facepunch.com/gmod/file.AsyncRead)
- **Added:** 2026-12-29
- **Wiki:** "If `true` the file will be read synchronously." It doesn't say when the callback runs.
- **Actual:** with `sync = true`, the callback still runs after the function returns. For a missing file without `sync`, it runs before the function returns.
- **Proof:** `libraries/file/AsyncRead.lua`: "Still calls the callback after returning when sync is true", "Calls the callback before returning when the file is missing"

### file.AsyncRead: passing nil for sync errors
- **Page:** [file.AsyncRead](https://wiki.facepunch.com/gmod/file.AsyncRead)
- **Added:** 2026-12-29
- **Wiki:** says `sync` defaults to "false"
- **Actual:** the default only applies when the argument is left out.
- **Proof:** `libraries/file/AsyncRead.lua`: "Errors when sync is explicitly nil"

```lua
file.AsyncRead( "hello.txt", "DATA", function() end, nil ) --> error: bad argument #4 to 'AsyncRead' (bool expected, got nil)
```

### file.AsyncRead: sync inside another read's callback freezes the server
- **Page:** [file.AsyncRead](https://wiki.facepunch.com/gmod/file.AsyncRead)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention it
- **Actual:** calling it with `sync = true` from inside another `file.AsyncRead` callback hangs the server for good.
- **Proof:** not tested, because it would hang the suite. Reported in [garrysmod-issues 5394](https://github.com/Facepunch/garrysmod-issues/issues/5394). The `sync` cases in `libraries/file/AsyncRead.lua` start from a timer to avoid it.

### file.Write: nil contents empty the file
- **Page:** [file.Write](https://wiki.facepunch.com/gmod/file.Write)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention `nil` contents
- **Actual:** the existing contents are erased, and it still returns `true`.
- **Proof:** `libraries/file/Write.lua`: "Empties the file and returns true when the contents are nil"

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
- **Proof:** `libraries/file/Rename.lua`: "Overwrites an existing target", "Creates missing directories in the target"

### file.Delete: the name isn't lowercased
- **Page:** [file.Delete](https://wiki.facepunch.com/gmod/file.Delete)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention case
- **Actual:** `file.Write` lowercases names but `file.Delete` doesn't, so on Linux a file written as `HELLO.TXT` can only be deleted as `hello.txt`.
- **Proof:** `libraries/file/Delete.lua`: "Doesn't lowercase the file name". `libraries/file/Write.lua`: "Lowercases the file name"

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
- **Proof:** `classes/physobj/AlignAngles.lua`: "Doesn't rotate the object", "Returns the object's angles turned by the difference between the given angles"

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
- **Proof:** `classes/physobj/GetAABB.lua`: "Returns the corners of a box", "Returns nil for a sphere". `classes/physobj/GetVolume.lua`: "Returns the volume of a box", "Returns nil for a sphere". `classes/physobj/GetSurfaceArea.lua`: "Returns the surface area of a box", "Returns nil for a sphere"

### PhysObj:GetEnergy: the example errors
- **Page:** [PhysObj:GetEnergy](https://wiki.facepunch.com/gmod/PhysObj:GetEnergy)
- **Added:** 2026-12-29
- **Wiki:** "local linear_kenergy = 0.5 * phys:GetMass() * phys:GetVelocity() ^ 2"
- **Actual:** a Vector can't be raised to a power, so the example errors on that line.
- **Proof:** no test, because this is about the example and not the function. Run the snippet.

```lua
physObj:GetVelocity() ^ 2 --> error: attempt to perform arithmetic on a userdata value
```

### PhysObj:GetEnergy: ignores SetVelocity until the next tick
- **Page:** [PhysObj:GetEnergy](https://wiki.facepunch.com/gmod/PhysObj:GetEnergy)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention it
- **Actual:** a velocity from `PhysObj:SetVelocity` isn't counted until the next tick. One from `PhysObj:SetVelocityInstantaneous` is counted right away.
- **Proof:** `classes/physobj/GetEnergy.lua`: "Ignores a velocity from SetVelocity until the next tick", "Returns half of the mass times the speed squared"

### PhysObj:SetDragCoefficient: negative values do nothing
- **Page:** [PhysObj:SetDragCoefficient](https://wiki.facepunch.com/gmod/PhysObj:SetDragCoefficient)
- **Added:** 2026-12-29
- **Wiki:** "It can be positive or negative."
- **Actual:** a negative coefficient has the same effect as `0`. It doesn't speed the object up.
- **Proof:** `classes/physobj/SetDragCoefficient.lua`: "Doesn't speed the object up with a negative coefficient", "Doesn't slow the object down with a coefficient of 0"

### PhysObj:SetAngleDragCoefficient: ignored on 32-bit
- **Page:** [PhysObj:SetAngleDragCoefficient](https://wiki.facepunch.com/gmod/PhysObj:SetAngleDragCoefficient)
- **Added:** 2026-12-29
- **Wiki:** "The bigger this value is, the slower the angles will change."
- **Actual:** true on x86-64. On 32-bit, a spin of `1000` drops to between `700` and `800` after 20 ticks whether the coefficient is `1000`, `0` or `-5`.
- **Proof:** `classes/physobj/SetAngleDragCoefficient.lua`: "Ignores a very high coefficient (base)", "Slows the object down even with a coefficient of 0 (base)", "Slows the object down even with a negative coefficient (base)", "Stops the object with a very high coefficient (x86-64)"

### PhysObj:SetDamping: does nothing while gravity is disabled
- **Page:** [PhysObj:SetDamping](https://wiki.facepunch.com/gmod/PhysObj:SetDamping)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention it
- **Actual:** damping has no effect on an object after `PhysObj:EnableGravity( false )`.
- **Proof:** `classes/physobj/SetDamping.lua`: "Does nothing to a moving object when gravity is disabled", "Slows a moving object down when gravity is enabled"

### PhysObj:SetContents: can crash the server without RecheckCollisionFilter
- **Page:** [PhysObj:SetContents](https://wiki.facepunch.com/gmod/PhysObj:SetContents)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention `PhysObj:RecheckCollisionFilter`
- **Actual:** without calling it right after `PhysObj:SetContents`, the server can crash when the object hits something it was already close to.
- **Proof:** the crash isn't tested, because it would stop the suite. It was only seen on x86-64, by changing the contents of a box falling onto another one. `classes/physobj/RecheckCollisionFilter.lua`: "Applies new contents to an object that is already falling towards another" is the same setup with the recheck. Remove the `RecheckCollisionFilter` call from it to see the crash.

### PhysObj:ApplyForceOffset, PhysObj:CalculateForceOffset: use the position from the previous tick
- **Page:** [PhysObj:ApplyForceOffset](https://wiki.facepunch.com/gmod/PhysObj:ApplyForceOffset), [PhysObj:CalculateForceOffset](https://wiki.facepunch.com/gmod/PhysObj:CalculateForceOffset)
- **Added:** 2026-12-29
- **Wiki:** neither page mentions it
- **Actual:** a moving object spins even when it's pushed exactly at its center of mass. Reported in [garrysmod-issues 5159](https://github.com/Facepunch/garrysmod-issues/issues/5159).
- **Proof:** `classes/physobj/ApplyForceOffset.lua`: "Spins a moving object when applied at its center of mass". `classes/physobj/CalculateForceOffset.lua`: "Treats a moving object as if it was still at its position from the previous tick"

### PhysObj:SetVelocity: the speed is limited
- **Page:** [PhysObj:SetVelocity](https://wiki.facepunch.com/gmod/PhysObj:SetVelocity)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention a limit
- **Actual:** the total speed is limited to `MaxVelocity` from `physenv.GetPerformanceSettings`.
- **Proof:** `classes/physobj/SetVelocity.lua`: "Limits the total speed to the MaxVelocity performance setting"

```lua
physObj:SetVelocity( Vector( 1000000, 1000000, 0 ) )
physObj:GetVelocity():Length() --> about physenv.GetPerformanceSettings().MaxVelocity
```

### PhysObj:EnableMotion: disabling motion discards the velocity
- **Page:** [PhysObj:EnableMotion](https://wiki.facepunch.com/gmod/PhysObj:EnableMotion)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention the velocity
- **Actual:** enabling motion again doesn't bring the velocity back.
- **Proof:** `classes/physobj/EnableMotion.lua`: "Discards the velocity when disabled"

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
- **Proof:** `classes/physobj/SetMaterial.lua`: "Keeps the current material when the name doesn't exist"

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
- **Proof:** `classes/physobj/UpdateShadow.lua`: "Does nothing to an object that isn't a shadow", "Moves a physics shadow right away when the time is 0"

### PhysObj: comparing with a destroyed object errors
- **Page:** [PhysObj](https://wiki.facepunch.com/gmod/PhysObj)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention it
- **Actual:** `==` errors with `Tried to use a NULL physics object!` when either side has been destroyed.
- **Proof:** `classes/physobj/__eq.lua`: "Errors when either physics object has been destroyed"

## Damage

### util.BlastDamage: damageType is ignored on older builds
- **Page:** [util.BlastDamage](https://wiki.facepunch.com/gmod/util.BlastDamage)
- **Added:** 2026-12-29
- **Wiki:** says `damageType` was added in "2026.11.02"
- **Actual:** `public` and `prerelease` still ignored it on version 261203 and always dealt `DMG_BLAST`. It works on `dev` and `x86-64` from version 261211.
- **Proof:** `libraries/util/BlastDamage.lua`: "Ignores the given damage type (before 2026.12.11)", "Deals the given damage type"

### util.BlastDamage: distance to the inflictor is measured to their eyes
- **Page:** [util.BlastDamage](https://wiki.facepunch.com/gmod/util.BlastDamage)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention how distance is measured
- **Actual:** the distance is measured from 1 unit above the origin to the inflictor's eyes, so a player who is the inflictor can take less damage than expected.
- **Proof:** `libraries/util/BlastDamage.lua`: "Hurts the inflictor based on the distance from 1 unit above the origin to their eyes"

### Entity:GetVelocity: doesn't include base velocity
- **Page:** [Entity:GetVelocity](https://wiki.facepunch.com/gmod/Entity:GetVelocity)
- **Added:** 2026-12-29
- **Wiki:** "This returns the total velocity of the entity and is equal to local velocity + base velocity."
- **Actual:** right after `Entity:SetVelocity( Vector( 100, 0, 0 ) )` on a player, it returns `0 0 0` while `Entity:GetBaseVelocity` returns `100 0 0`.
- **Proof:** `classes/entity/SetVelocity.lua`: "Does not change a player's velocity until they next move"

### Entity:SetVelocity: on players, only the last call in a tick counts
- **Page:** [Entity:SetVelocity](https://wiki.facepunch.com/gmod/Entity:SetVelocity)
- **Added:** 2026-12-29
- **Wiki:** "If applied to a player, this will actually **ADD** velocity, not set it."
- **Actual:** the push is added to the player's velocity when they next move. A second call in the same tick replaces the first one instead of adding to it.
- **Proof:** `classes/entity/SetVelocity.lua`: "Replaces an earlier call from the same tick instead of adding to it", "Adds to the velocity a player already has"

### Entity:DispatchTraceAttack: dir doesn't default to HitNormal
- **Page:** [Entity:DispatchTraceAttack](https://wiki.facepunch.com/gmod/Entity:DispatchTraceAttack)
- **Added:** 2026-12-29
- **Wiki:** says `dir` defaults to "traceRes.HitNormal"
- **Actual:** it defaults to the direction from `StartPos` to `HitPos`.
- **Proof:** `hooks/entity/OnTraceAttack.lua`: "Gets the direction from the trace's positions when none is given"

### Entity:TakeDamageInfo: jeep drivers can be hurt directly
- **Page:** [Entity:TakeDamageInfo](https://wiki.facepunch.com/gmod/Entity:TakeDamageInfo)
- **Added:** 2026-12-29
- **Wiki:** "This function does not seem to do any damage if you apply it to a player who is driving a prop_vehicle_jeep or prop_vehicle_jeep_old vehicle."
- **Actual:** `DMG_VEHICLE` hurts them. The other types tested don't: `DMG_GENERIC`, `DMG_CRUSH`, `DMG_BULLET`, `DMG_BLAST`, `DMG_ENERGYBEAM` and `DMG_DIRECT`.
- **Proof:** `classes/entity/TakeDamageInfo.lua`: "Only hurts the driver of a jeep with DMG_VEHICLE"

### Entity:TakeDamage: fractions are saved up on players and NPCs, but dropped on props
- **Page:** [Entity:TakeDamage](https://wiki.facepunch.com/gmod/Entity:TakeDamage)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention fractions
- **Actual:** two hits of `0.5` take 1 health from a player or NPC, and players keep a saved fraction after respawning. Props lose the fraction of every hit, so `1.5` and then `0.5` only take 1 health.
- **Proof:** `classes/entity/TakeDamage.lua`: "Saves up fractions of damage on players until they add up to a whole point", "Keeps a player's saved fractions of damage after they respawn", "Saves up fractions of damage on NPCs until they add up to a whole point", "Drops fractions of damage on props"

### Entity:TakeDamage: props can't be hurt in the tick they spawn
- **Page:** [Entity:TakeDamage](https://wiki.facepunch.com/gmod/Entity:TakeDamage)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention it
- **Actual:** a crate with 30 health survives 500 damage in the tick it spawned.
- **Proof:** `classes/entity/TakeDamage.lua`: "Does not hurt a prop in the tick it spawned"

### Enums/DMG: DMG_DIRECT and DMG_PARALYZE don't bypass armor
- **Page:** [Enums/DMG](https://wiki.facepunch.com/gmod/Enums/DMG)
- **Added:** 2026-12-29
- **Wiki:** `DMG_DIRECT` is "Direct damage to the entity that does not go through any damage value modifications", and `DMG_PARALYZE` is "Same as DMG_POISON"
- **Actual:** armor absorbs 80% of both by default. It ignores `DMG_POISON` completely.
- **Proof:** `hooks/gm/HandlePlayerArmorReduction.lua`: "Does not ignore armor for DMG_DIRECT or DMG_PARALYZE by default", "Ignores armor for fall, drown, poison and radiation damage by default"

### CTakeDamageInfo:SetDamageForce: some damage types don't push props
- **Page:** [CTakeDamageInfo:SetDamageForce](https://wiki.facepunch.com/gmod/CTakeDamageInfo:SetDamageForce)
- **Added:** 2026-12-29
- **Wiki:** "This function only affects entities using the VPHYSICS movetype." It doesn't mention damage types.
- **Actual:** props aren't pushed by the default `DMG_GENERIC`, or by types like `DMG_CRUSH` and `DMG_BURN`. The test has the full list. Adding `DMG_PREVENT_PHYSICS_FORCE` also stops the types that normally push.
- **Proof:** `classes/ctakedamageinfo/SetDamageType.lua`: "Decides whether the damage force pushes a prop", "Stops the damage force when DMG_PREVENT_PHYSICS_FORCE is added to another type". `classes/ctakedamageinfo/SetDamageForce.lua`: "Does not push a prop when no damage type is set"

### GM:ScalePlayerDamage: isn't tied to bullet damage
- **Page:** [GM:ScalePlayerDamage](https://wiki.facepunch.com/gmod/GM:ScalePlayerDamage)
- **Added:** 2026-12-29
- **Wiki:** "This is called only for bullet damage a player receives"
- **Actual:** it runs for any damage type from `Entity:DispatchTraceAttack`, and doesn't run for `DMG_BULLET` from `Entity:TakeDamageInfo`.
- **Proof:** `hooks/gm/ScalePlayerDamage.lua`: "Runs for trace attacks that aren't bullets", "Does not run for bullet damage from TakeDamageInfo"

### GM:ScalePlayerDamage, GM:ScaleNPCDamage: hook order and returning false
- **Page:** [GM:ScalePlayerDamage](https://wiki.facepunch.com/gmod/GM:ScalePlayerDamage), [GM:ScaleNPCDamage](https://wiki.facepunch.com/gmod/GM:ScaleNPCDamage)
- **Added:** 2026-12-29
- **Wiki:** neither page mentions the order or what `false` does
- **Actual:** both run before `GM:EntityTakeDamage`. Returning `false` skips the gamemode's own scaling, such as double damage to the head.
- **Proof:** `hooks/gm/ScalePlayerDamage.lua` and `hooks/gm/ScaleNPCDamage.lua`: "Runs before EntityTakeDamage", "Skips the default scaling when a hook returns false"

### GM:ScaleNPCDamage: returning true doesn't block the damage
- **Page:** [GM:ScaleNPCDamage](https://wiki.facepunch.com/gmod/GM:ScaleNPCDamage)
- **Added:** 2026-12-29
- **Wiki:** doesn't list a return value. `GM:ScalePlayerDamage` does block damage on `true`, so it's easy to expect the same here.
- **Actual:** the NPC still takes the damage.
- **Proof:** `hooks/gm/ScaleNPCDamage.lua`: "Does not block the damage when it returns true". `hooks/gm/ScalePlayerDamage.lua`: "Blocks the damage and the other damage hooks when it returns true"

### GM:PlayerHurt: damageTaken is from before armor
- **Page:** [GM:PlayerHurt](https://wiki.facepunch.com/gmod/GM:PlayerHurt)
- **Added:** 2026-12-29
- **Wiki:** only says "Damage Taken"
- **Actual:** a player with 100 armor who takes 50 damage loses 10 health, but `damageTaken` is `50`.
- **Proof:** `hooks/gm/PlayerHurt.lua`: "Reports the damage from before armor absorbed any"

### GM:PlayerHurt: doesn't always run
- **Page:** [GM:PlayerHurt](https://wiki.facepunch.com/gmod/GM:PlayerHurt)
- **Added:** 2026-12-29
- **Wiki:** "Called when a player gets hurt."
- **Actual:** it doesn't run when the damage has no attacker, even though the player loses health. It also doesn't run until a whole point of health is lost.
- **Proof:** `hooks/gm/PlayerHurt.lua`: "Does not run when a player is hurt without an attacker", "Does not run until the player has lost a whole point of health"

### GM:PostEntityTakeDamage: the damage is from before armor
- **Page:** [GM:PostEntityTakeDamage](https://wiki.facepunch.com/gmod/GM:PostEntityTakeDamage)
- **Added:** 2026-12-29
- **Wiki:** only describes `dmginfo` as "Detailed information about the damage event."
- **Actual:** a player with 100 armor who takes 50 damage loses 10 health, but `dmginfo:GetDamage()` returns `50`.
- **Proof:** `hooks/gm/PostEntityTakeDamage.lua`: "Reports the damage from before armor absorbed any"

### GM:PostEntityTakeDamage: wasDamageTaken can be wrong
- **Page:** [GM:PostEntityTakeDamage](https://wiki.facepunch.com/gmod/GM:PostEntityTakeDamage)
- **Added:** 2026-12-29
- **Wiki:** "Whether the entity actually took the damage."
- **Actual:** it's `false` when a player is hurt without an attacker, even though they lose health. It's `true` for props that can't break.
- **Proof:** `hooks/gm/PostEntityTakeDamage.lua`: "Says no damage was taken when a player is hurt without an attacker", "Says damage was taken by props that can't break"

## Entity bones and parenting

### Entity:GetBonePosition, Entity:GetBoneMatrix, Entity:GetAttachment: positions are cached for 0.1 seconds on the server
- **Page:** [Entity:GetBonePosition](https://wiki.facepunch.com/gmod/Entity:GetBonePosition), [Entity:GetBoneMatrix](https://wiki.facepunch.com/gmod/Entity:GetBoneMatrix), [Entity:GetAttachment](https://wiki.facepunch.com/gmod/Entity:GetAttachment)
- **Added:** 2026-12-29
- **Wiki:** "This function returns the bone position from the last tick", and "You can fix this by using the bone's matrix instead"
- **Actual:** on `public` and `prerelease` (version 261203), all three keep returning the old position for 0.1 seconds after the entity moves, and the matrix is just as old. The positions are cached when the entity spawns, so this happens even if nothing has read them yet. From version 261211 (`dev` and `x86-64`), they update immediately when the entity moves, rotates, or has its parent moved. Changing the model scale or sequence still takes up to 0.1 seconds on every branch.
- **Proof:** `classes/entity/GetBonePosition.lua`: "Returns the old position for 0.1 seconds after the entity moves (before 2026.12.11)", "Returns the new position in the tick the entity moves (since 2026.12.11)". The same file has pairs for rotating, for the parent moving and for bones that nothing has read yet, and cases for the model scale and sequence. `classes/entity/GetBoneMatrix.lua` and `classes/entity/GetAttachment.lua` have the pair for moving

### Entity:ManipulateBonePosition: bones move up to 0.1 seconds later on the server
- **Page:** [Entity:ManipulateBonePosition](https://wiki.facepunch.com/gmod/Entity:ManipulateBonePosition), [Entity:ManipulateBoneAngles](https://wiki.facepunch.com/gmod/Entity:ManipulateBoneAngles), [Entity:ManipulateBoneScale](https://wiki.facepunch.com/gmod/Entity:ManipulateBoneScale)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention a delay
- **Actual:** `Entity:GetBonePosition`, `Entity:GetBoneMatrix` and `Entity:GetAttachment` keep returning the original position until the cached bones are 0.1 seconds old. This happens on every branch.
- **Proof:** `classes/entity/ManipulateBonePosition.lua`: "Does not move the bone until its position is recalculated 0.1 seconds later", `classes/entity/ManipulateBoneAngles.lua`: "Does not rotate the bone until its position is recalculated 0.1 seconds later", `classes/entity/ManipulateBoneScale.lua`: "Does not scale the bone until its position is recalculated 0.1 seconds later"

### Entity:ManipulateBonePosition, Entity:ManipulateBoneScale: long vectors are shortened
- **Page:** [Entity:ManipulateBonePosition](https://wiki.facepunch.com/gmod/Entity:ManipulateBonePosition), [Entity:ManipulateBoneScale](https://wiki.facepunch.com/gmod/Entity:ManipulateBoneScale)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention a limit
- **Actual:** positions are shortened to a length of 128, and scales to a length of 512. The whole vector is scaled down, so `Vector( 10, 0, -300 )` also loses most of its `x`.
- **Proof:** `classes/entity/ManipulateBonePosition.lua`: "Shortens offsets to a length of 128", `classes/entity/ManipulateBoneScale.lua`: "Shortens scales to a length of 512"

### Entity:BoneLength: returns 0 for bones attached to the root bone
- **Page:** [Entity:BoneLength](https://wiki.facepunch.com/gmod/Entity:BoneLength)
- **Added:** 2026-12-29
- **Wiki:** "Returns the length between given bone's position and the position of given bone's parent."
- **Actual:** it returns 0 for every bone whose parent is bone 0. On Kleiner's player model, the first spine bone is 4.48 units from the pelvis but has a length of 0. The page's example prints 0 for this reason.
- **Proof:** `classes/entity/BoneLength.lua`: "Returns 0 for bones attached to the root bone, even though they are apart"

### Entity:GetBoneSurfaceProp: a missing bone returns the number 0
- **Page:** [Entity:GetBoneSurfaceProp](https://wiki.facepunch.com/gmod/Entity:GetBoneSurfaceProp)
- **Added:** 2026-12-29
- **Wiki:** "or an empty string on failure"
- **Actual:** a bone that doesn't exist returns the number `0`. Only an entity without a model returns an empty string.
- **Proof:** `classes/entity/GetBoneSurfaceProp.lua`: "Returns the number 0 for a bone that doesn't exist", "Returns an empty string for an entity without a model"

### Entity:TranslatePhysBoneToBone: returns -1 for ordinary props
- **Page:** [Entity:TranslatePhysBoneToBone](https://wiki.facepunch.com/gmod/Entity:TranslatePhysBoneToBone)
- **Added:** 2026-12-29
- **Wiki:** "The boneID of the bone the PhysObj is attached to."
- **Actual:** physics object 0 of an ordinary prop, like an oil drum, returns `-1`, even though `Entity:TranslateBoneToPhysBone( 0 )` returns `0`. `models/headcrabclassic.mdl` returns the bone, even though it also has one physics object. The first number past the last physics object returns `0`, which looks like a real bone.
- **Proof:** `classes/entity/TranslatePhysBoneToBone.lua`: "Returns -1 for a prop with one physics object", "Returns the bone for a character model with one physics object", "Returns 0 for the first physics object past the end"

### Entity:GetManipulateBonePosition and the other getters: arguments aren't checked at first
- **Page:** [Entity:GetManipulateBonePosition](https://wiki.facepunch.com/gmod/Entity:GetManipulateBonePosition), [Entity:GetManipulateBoneAngles](https://wiki.facepunch.com/gmod/Entity:GetManipulateBoneAngles), [Entity:GetManipulateBoneScale](https://wiki.facepunch.com/gmod/Entity:GetManipulateBoneScale), [Entity:GetManipulateBoneJiggle](https://wiki.facepunch.com/gmod/Entity:GetManipulateBoneJiggle)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention it
- **Actual:** a missing or `nil` bone, such as a failed `Entity:LookupBone`, returns the default value until any bone on the entity is manipulated. After that, the same call errors.
- **Proof:** `classes/entity/GetManipulateBonePosition.lua`: "Ignores a missing argument until a bone is manipulated", "Errors when given no argument after a bone is manipulated". The other three files have the same cases

### Entity:CreateBoneFollowers: unknown bone names still add an entry
- **Page:** [Entity:CreateBoneFollowers](https://wiki.facepunch.com/gmod/Entity:CreateBoneFollowers)
- **Added:** 2026-12-29
- **Wiki:** "If set, a whitelist of bone names to create bone followers for."
- **Actual:** a name the model doesn't have adds an entry with a bone of `-1` and a `NULL` follower to `Entity:GetBoneFollowers`. An empty table creates every follower, the same as no table.
- **Proof:** `classes/entity/CreateBoneFollowers.lua`: "Adds an entry with a NULL follower for a bone name that doesn't exist", "Creates every follower when the list is empty"

### Entity:GetBoneFollowers: has no page
- **Page:** [Entity:GetBoneFollowers](https://wiki.facepunch.com/gmod/Entity:GetBoneFollowers)
- **Added:** 2026-12-29
- **Wiki:** the page doesn't exist
- **Actual:** it returns a list of tables with a `follower` entity and a `bone` number. The list is empty before `Entity:CreateBoneFollowers` is called. Entities that aren't scripted, like `prop_dynamic`, return nothing.
- **Proof:** `classes/entity/GetBoneFollowers.lua`: "Returns the entity and bone of each follower", "Returns an empty table before any are created", "Returns nil for an entity that isn't scripted"

### Entity:SetParent: not every child is hidden from line traces
- **Page:** [Entity:SetParent](https://wiki.facepunch.com/gmod/Entity:SetParent)
- **Added:** 2026-12-29
- **Wiki:** "This will make the child entity non solid, nothing can interact with them, including traces (but util.TraceHull will work)."
- **Actual:** this depends on the entity. `util.TraceLine` stops hitting a parented `npc_kleiner`, as the page says, but it still hits a parented `prop_physics`. `Entity:IsSolid` still returns `true` for the prop.
- **Proof:** `classes/entity/SetParent.lua`: "Leaves a prop solid to traces", "Hides npc_kleiner from line traces, but not from hull traces"

### Entity:SetParent: attachments work without MOVETYPE_NONE
- **Page:** [Entity:SetParent](https://wiki.facepunch.com/gmod/Entity:SetParent)
- **Added:** 2026-12-29
- **Wiki:** "You must call Entity:SetMoveType( MOVETYPE_NONE ) on the child for this argument to have any effect!"
- **Actual:** a `prop_physics` with `MOVETYPE_VPHYSICS` follows the attachment. It keeps its world position when it's parented, so it doesn't snap to the attachment until `Entity:SetLocalPos( Vector( 0, 0, 0 ) )` is called.
- **Proof:** `classes/entity/SetParent.lua`: "Follows an attachment without changing the child's move type", "Makes the position relative to an attachment"

### Entity:SetParent: the offset from an attachment is wrong just after the parent moves
- **Page:** [Entity:SetParent](https://wiki.facepunch.com/gmod/Entity:SetParent)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention it
- **Actual:** on `public` and `prerelease` (version 261203), the child's offset is measured from where the attachment was before the parent moved, because attachment positions are cached for 0.1 seconds. The child stays in place at first, but jumps by the missed distance the next time the parent moves. From version 261211 (`dev` and `x86-64`), the offset is correct.
- **Proof:** `classes/entity/SetParent.lua`: "Uses the attachment's old position just after the parent moves (before 2026.12.11)", "Uses the attachment's new position just after the parent moves (since 2026.12.11)"

### Entity:GetParentAttachment: keeps the old value after unparenting
- **Page:** [Entity:GetParentAttachment](https://wiki.facepunch.com/gmod/Entity:GetParentAttachment)
- **Added:** 2026-12-29
- **Wiki:** "Returns 0 if the entity is not parented to an attachment/bone or if it isn't parented at all."
- **Actual:** it keeps returning the last attachment after `Entity:SetParent( nil )`. The next `Entity:SetParent` without an attachment uses it again.
- **Proof:** `classes/entity/GetParentAttachment.lua`: "Keeps returning the old attachment after the parent is cleared", "Uses the old attachment again when SetParent isn't given one"

### Entity:FollowBone: moves the entity
- **Page:** [Entity:FollowBone](https://wiki.facepunch.com/gmod/Entity:FollowBone)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention it
- **Actual:** the entity's offset is measured from the attachment with the same number as the bone, and then applied to the bone. It doesn't keep its world position or snap to the bone. A prop at `150 0 1000` jumped to about `109 49 1120`. Set the local position and angles afterwards to place it.
- **Proof:** `classes/entity/FollowBone.lua`: "Moves the entity, unlike SetParent", "Moves the entity because its offset is from the attachment with the same number", "Makes the position and angles relative to the bone"

### Entity:SetMoveParent: can't be cleared with nil or NULL
- **Page:** [Entity:SetMoveParent](https://wiki.facepunch.com/gmod/Entity:SetMoveParent)
- **Added:** 2026-12-29
- **Wiki:** doesn't mention how to clear it, or that `Entity:GetPos` is out of date afterwards
- **Actual:** both `nil` and `NULL` error. `Entity:SetParent( nil )` clears it. After it's set, `Entity:GetPos` returns the old position until the parent moves or `Entity:SetLocalPos` is called on the child.
- **Proof:** `classes/entity/SetMoveParent.lua`: "Errors when given nil", "Errors when given NULL", "Is cleared by SetParent( nil )", "Does not update GetPos right away", "Updates GetPos when the child's local position is set"

### Entity:GetParentPhysNum: always returns nil on the server
- **Page:** [Entity:GetParentPhysNum](https://wiki.facepunch.com/gmod/Entity:GetParentPhysNum)
- **Added:** 2026-12-29
- **Wiki:** "The physics object id, or nil if the entity has no parent"
- **Actual:** it also returns nothing on the server when the entity has a parent, even after `Entity:SetParentPhysNum`.
- **Proof:** `classes/entity/GetParentPhysNum.lua`: "Returns nil on the server for an entity with a parent", `classes/entity/SetParentPhysNum.lua`: "Does nothing on the server"

### Entity:SetBoneController, Entity:GetBoneController: work on some Half-Life 2 models
- **Page:** [Entity:SetBoneController](https://wiki.facepunch.com/gmod/Entity:SetBoneController), [Entity:GetBoneController](https://wiki.facepunch.com/gmod/Entity:GetBoneController)
- **Added:** 2026-12-29
- **Wiki:** "only works for Half Life 1: Source models supporting it"
- **Actual:** they also work on `models/manhack.mdl` and `models/barnacle.mdl`. `-45` reads back as `315` on the manhack, but as `-45` on the barnacle.
- **Proof:** `classes/entity/SetBoneController.lua`: "Sets the value for a Half-Life 2 model with bone controllers", "Wraps negative values for a controller that turns all the way around", "Keeps negative values for a controller with a limited range", `classes/entity/GetBoneController.lua`: "Only returns the value of the given controller"

### Entity:LookupAttachment: returns 0 without a model
- **Page:** [Entity:LookupAttachment](https://wiki.facepunch.com/gmod/Entity:LookupAttachment)
- **Added:** 2026-12-29
- **Wiki:** "0 if the attachment does not exist and -1 if the model is invalid"
- **Actual:** an entity without a model returns `0`, and so does one whose model file doesn't exist. `-1` was never seen.
- **Proof:** `classes/entity/LookupAttachment.lua`: "Returns 0 for an entity without a model". The missing model file was checked by hand

## idk where you'd document this in the wiki

### Bones stay behind for up to 0.1 seconds after an entity moves
On `public` and `prerelease` (version 261203), the server keeps using an entity's old bone and attachment positions for up to 0.1 seconds after the entity moves. On `dev` and `x86-64` (version 261211), they update as soon as it moves.

```lua
-- Kleiner spawns at 0 0 0
kleiner:SetPos( Vector( 500, 0, 0 ) )

local headPos = kleiner:GetBonePosition( kleiner:LookupBone( "ValveBiped.Bip01_Head1" ) )
print( math.Round( headPos.x ) ) --> -1 on public and prerelease, 499 on dev and x86-64
```

- **Added:** 2026-12-29
- **Proof:** the same script on [public](https://glua.dev/?session=ea67afec-de2a-41e8-847b-7ca36422824a), [prerelease](https://glua.dev/?session=1326593a-872f-4f3b-a6ea-aef58392cfe0), [dev](https://glua.dev/?session=448a3569-c933-4afd-a794-cc8825867bd9) and [x86-64](https://glua.dev/?session=75811f7b-fc11-41df-b178-93ac6785a45f), and the "before 2026.12.11" and "since 2026.12.11" cases in `classes/entity/GetBonePosition.lua`
