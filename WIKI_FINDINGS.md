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

## Entity physics and collisions

The entries in this section were only seen on `x86-64` so far.

### Entity:PhysicsInit: also changes the move type
- **Page:** [Entity:PhysicsInit](https://wiki.facepunch.com/gmod/Entity:PhysicsInit)
- **Added:** 2026-12-30
- **Wiki:** "If successful, this function will automatically call Entity:SetSolid( solidType ) and Entity:SetSolidFlags( 0 )."
- **Actual:** it also sets the move type to `MOVETYPE_VPHYSICS`, so a move type that was set earlier is lost.
- **Proof:** `classes/entity/PhysicsInit.lua`: "Also sets the move type to MOVETYPE_VPHYSICS"

### Entity:PhysicsInitStatic: the previous physics object is removed even when it fails
- **Page:** [Entity:PhysicsInitStatic](https://wiki.facepunch.com/gmod/Entity:PhysicsInitStatic)
- **Added:** 2026-12-30
- **Wiki:** "If successful, the previous physics object is removed."
- **Actual:** when the model has no physics mesh, it returns `false` and the entity is left without a physics object. `Entity:PhysicsInit` keeps the previous one in that case.
- **Proof:** `classes/entity/PhysicsInitStatic.lua`: "Destroys the previous physics object even when it fails", `classes/entity/PhysicsInit.lua`: "Returns false and changes nothing when the model has no physics mesh"

### Entity:PhysicsInitStatic: the physics object doesn't follow an entity with MOVETYPE_NONE
- **Page:** [Entity:PhysicsInitStatic](https://wiki.facepunch.com/gmod/Entity:PhysicsInitStatic)
- **Added:** 2026-12-30
- **Wiki:** doesn't mention it
- **Actual:** an `anim` entity starts with `MOVETYPE_NONE`, and `Entity:PhysicsInitStatic` doesn't change that. After `Entity:SetPos`, the physics object stays at the old position, so other physics objects still collide with it there. `PhysObj:SetPos` moves it. With `MOVETYPE_VPHYSICS`, it follows the entity.
- **Proof:** `classes/entity/PhysicsInitStatic.lua`: "Leaves the physics object behind when an entity with MOVETYPE_NONE moves", "Still stops things at its old position after an entity with MOVETYPE_NONE moves", "Follows the entity when it has MOVETYPE_VPHYSICS"

### Entity:PhysicsInitBox: line traces still hit the model
- **Page:** [Entity:PhysicsInitBox](https://wiki.facepunch.com/gmod/Entity:PhysicsInitBox)
- **Added:** 2026-12-30
- **Wiki:** doesn't mention it
- **Actual:** `util.TraceLine` keeps hitting the shape of the model until `Entity:EnableCustomCollisions` is called. Hull traces hit the new box right away.
- **Proof:** `classes/entity/PhysicsInitBox.lua`: "Leaves line traces hitting the model until EnableCustomCollisions is called", "Changes what hull traces hit right away"

### Entity:PhysicsInitSphere: sets SOLID_VPHYSICS, not SOLID_BBOX
- **Page:** [Entity:PhysicsInitSphere](https://wiki.facepunch.com/gmod/Entity:PhysicsInitSphere)
- **Added:** 2026-12-30
- **Wiki:** "Entity:SetSolid( `SOLID_BBOX` )"
- **Actual:** the solid type is `SOLID_VPHYSICS` afterwards.
- **Proof:** `classes/entity/PhysicsInitSphere.lua`: "Sets the solid type to SOLID_VPHYSICS"

### Entity:PhysicsInitMultiConvex, Entity:PhysicsFromMesh: return false on failure, not nil
- **Page:** [Entity:PhysicsInitMultiConvex](https://wiki.facepunch.com/gmod/Entity:PhysicsInitMultiConvex), [Entity:PhysicsFromMesh](https://wiki.facepunch.com/gmod/Entity:PhysicsFromMesh)
- **Added:** 2026-12-30
- **Wiki:** "Returns `true` on success, `nil` otherwise."
- **Actual:** both return `false`, so a check like `== nil` never sees the failure.
- **Proof:** `classes/entity/PhysicsInitMultiConvex.lua`: "Returns false and keeps the previous physics object without a solid shape", `classes/entity/PhysicsFromMesh.lua`: "Returns false and keeps the previous physics object without a whole triangle"

### Entity:PhysicsInitConvex, Entity:PhysicsInitMultiConvex, Entity:PhysicsFromMesh: ignore everything after a bad value
- **Page:** [Entity:PhysicsInitConvex](https://wiki.facepunch.com/gmod/Entity:PhysicsInitConvex), [Entity:PhysicsInitMultiConvex](https://wiki.facepunch.com/gmod/Entity:PhysicsInitMultiConvex), [Entity:PhysicsFromMesh](https://wiki.facepunch.com/gmod/Entity:PhysicsFromMesh)
- **Added:** 2026-12-30
- **Wiki:** doesn't mention it
- **Actual:** the list ends at the first value with the wrong type, such as a string between the points. The rest is dropped without an error. If what's left still makes a shape, the function returns `true` for a physics object that's missing a part. A cube with a string before its last point has a volume of `6667` instead of `8000`.
- **Proof:** `classes/entity/PhysicsInitConvex.lua`: "Silently ignores every point after a value that isn't a vector", `classes/entity/PhysicsInitMultiConvex.lua`: "Silently ignores every shape after a value that isn't a table", `classes/entity/PhysicsFromMesh.lua`: "Silently ignores every triangle after a value that isn't a vector"

### Entity:PhysicsInitShadow, Entity:MakePhysicsObjectAShadow: both arguments default to false
- **Page:** [Entity:PhysicsInitShadow](https://wiki.facepunch.com/gmod/Entity:PhysicsInitShadow), [Entity:MakePhysicsObjectAShadow](https://wiki.facepunch.com/gmod/Entity:MakePhysicsObjectAShadow)
- **Added:** 2026-12-30
- **Wiki:** the default for `allowPhysicsMovement` and `allowPhysicsRotation` is "true"
- **Actual:** without arguments, a crate that hits the shadow can't push or turn it. With only `true`, it's pushed but doesn't turn. Pass `true, true` for a shadow that reacts to both.
- **Proof:** `classes/entity/PhysicsInitShadow.lua`: "Can't be pushed or turned without arguments", "Can be pushed but not turned with only allowPhysicsMovement", "Can be pushed and turned with both arguments, and returns to the entity", `classes/entity/MakePhysicsObjectAShadow.lua`: "Can't be pushed or turned without arguments", "Can be pushed but not turned with only allowPhysicsMovement", "Can be pushed and turned with both arguments"

### Entity:PhysicsInitShadow: doesn't copy the previous physics object
- **Page:** [Entity:PhysicsInitShadow](https://wiki.facepunch.com/gmod/Entity:PhysicsInitShadow)
- **Added:** 2026-12-30
- **Wiki:** "copies the properties of the current physics object to it if one exists"
- **Actual:** a mass from `PhysObj:SetMass` and a material from `PhysObj:SetMaterial` are lost. The material is always `$MATERIAL_INDEX_SHADOW`. The mass is `50000`, or the normal mass of the model when `allowPhysicsMovement` is `true`. `Entity:MakePhysicsObjectAShadow( true )` keeps a custom mass.
- **Proof:** `classes/entity/PhysicsInitShadow.lua`: "Does not keep the mass or material of the previous physics object", "Has the mass of the model with allowPhysicsMovement, but not a custom mass", `classes/entity/MakePhysicsObjectAShadow.lua`: "Keeps a custom mass with allowPhysicsMovement"

### Entity:PhysicsInitShadow: doesn't follow an entity with MOVETYPE_NONE
- **Page:** [Entity:PhysicsInitShadow](https://wiki.facepunch.com/gmod/Entity:PhysicsInitShadow)
- **Added:** 2026-12-30
- **Wiki:** "the physics object will attempt to return to the entity's coordinates every simulation tick"
- **Actual:** an `anim` entity starts with `MOVETYPE_NONE`, and the physics object stays behind when it moves. It follows the entity with other move types like `MOVETYPE_VPHYSICS` or `MOVETYPE_FLY`, but `Entity:PhysicsInitShadow` doesn't change the move type.
- **Proof:** `classes/entity/PhysicsInitShadow.lua`: "Stays behind when an entity with MOVETYPE_NONE moves", "Follows the entity when it has MOVETYPE_VPHYSICS or MOVETYPE_FLY"

### Entity:SetModelScale: Activate makes a new physics object
- **Page:** [Entity:SetModelScale](https://wiki.facepunch.com/gmod/Entity:SetModelScale)
- **Added:** 2026-12-30
- **Wiki:** "calling Entity:Activate after this will scale the collision bounds and PhysObj as well"
- **Actual:** `Entity:Activate` replaces the physics object, so variables that hold the old one are invalid and a mass from `PhysObj:SetMass` is lost. The collision bounds are already scaled before it's called, but line traces still hit the old size until then. A later `Entity:PhysicsInit` makes a physics object without the scale.
- **Proof:** `classes/entity/SetModelScale.lua`: "Changes the scale and the collision bounds right away, and returns nothing", "Does not change the physics object until Activate makes a new one", "Does not change what line traces hit until Activate", "Keeps a prop frozen through Activate, but loses its custom mass", "Is ignored by a later PhysicsInit"

### Entity:SetCollisionGroup, Entity:CollisionRulesChanged: don't separate entities that already touch
- **Page:** [Entity:SetCollisionGroup](https://wiki.facepunch.com/gmod/Entity:SetCollisionGroup), [Entity:CollisionRulesChanged](https://wiki.facepunch.com/gmod/Entity:CollisionRulesChanged)
- **Added:** 2026-12-30
- **Wiki:** doesn't mention it
- **Actual:** a box that rests on another prop stays on it after the change, even when it's woken up. It only falls through once the two have moved apart.
- **Proof:** `classes/entity/SetCollisionGroup.lua`: "Does not separate entities that are already touching", `classes/entity/CollisionRulesChanged.lua`: "Does not separate entities that are already touching until they move apart"

### Entity:SetCollisionGroup: a player's own collision group doesn't let them through others
- **Page:** [Entity:SetCollisionGroup](https://wiki.facepunch.com/gmod/Entity:SetCollisionGroup)
- **Added:** 2026-12-30
- **Wiki:** the example "produces reliable player-player nocollision" by giving one player `COLLISION_GROUP_PASSABLE_DOOR`
- **Actual:** only the collision group of the player or prop that's in the way matters. Others can move through that player, but the player is still blocked by everyone with the default group. It's also reset when the player respawns.
- **Proof:** `classes/entity/SetCollisionGroup.lua`: "Lets other players fall through a player with COLLISION_GROUP_PASSABLE_DOOR", "Does not let a player with COLLISION_GROUP_PASSABLE_DOOR fall through other players", "Is reset when a player respawns"

### Entity:SetModelScale: a scale of 0 leaves an invisible physics object
- **Page:** [Entity:SetModelScale](https://wiki.facepunch.com/gmod/Entity:SetModelScale)
- **Added:** 2026-12-30
- **Wiki:** "0 will not draw anything."
- **Actual:** traces go through the entity, but its physics object keeps its full size, so props still land on it. `Entity:Activate` doesn't change that, unlike for other scales.
- **Proof:** `classes/entity/SetModelScale.lua`: "Lets traces through with a scale of 0, but still stops props, even after Activate"

### Entity:RemoveInternalConstraint: the number is a physics object, not a constraint
- **Page:** [Entity:RemoveInternalConstraint](https://wiki.facepunch.com/gmod/Entity:RemoveInternalConstraint)
- **Added:** 2026-12-30
- **Wiki:** "Which constraint to break, values below 0 mean break them all"
- **Actual:** the number is the physics object to detach from its parent, like the one from `Entity:TranslateBoneToPhysBone`. `0` does nothing, because the first physics object has no parent.
- **Proof:** `classes/entity/RemoveInternalConstraint.lua`: "Detaches the part with the given physics object number", "Detaches nothing for 0, because the first part has no parent"

### Entity:SetPhysConstraintObjects: has to be called before Activate
- **Page:** [Entity:SetPhysConstraintObjects](https://wiki.facepunch.com/gmod/Entity:SetPhysConstraintObjects)
- **Added:** 2026-12-30
- **Wiki:** doesn't mention the order, although the example uses the right one
- **Actual:** after `Entity:Activate`, it has no effect and doesn't error. The constraint never holds anything. It still works between `Entity:Spawn` and `Entity:Activate`.
- **Proof:** `classes/entity/SetPhysConstraintObjects.lua`: "Does not hold anything when it's called after Spawn and Activate", "Still works between Spawn and Activate"

### Entity:DropToFloor: ignores the angles of the entity
- **Page:** [Entity:DropToFloor](https://wiki.facepunch.com/gmod/Entity:DropToFloor)
- **Added:** 2026-12-30
- **Wiki:** "Move an entity down until it collides with something."
- **Actual:** the entity is dropped as if its angles were `0 0 0`. An oil drum that's upside down ends up completely below the floor, and one that lies on its side sinks about 14 units into it.
- **Proof:** `classes/entity/DropToFloor.lua`: "Ignores the angles of the entity, so an upside down prop ends up below the floor". The drum on its side was checked by hand

### Entity:DropToFloor: doesn't move when nothing is close enough
- **Page:** [Entity:DropToFloor](https://wiki.facepunch.com/gmod/Entity:DropToFloor)
- **Added:** 2026-12-30
- **Wiki:** "Max trace dist."
- **Actual:** an entity that's higher than `maxDist` above the floor stays exactly where it is. An entity outside of the world never moves, even right above another entity. Nothing is returned, so compare the position to see whether it worked.
- **Proof:** `classes/entity/DropToFloor.lua`: "Does not move the entity at all when the floor is past the maximum distance", "Does nothing for an entity that is outside of the world, even above something that traces can hit"

### Entity:SetPhysicsAttacker: the time limit is ignored
- **Page:** [Entity:SetPhysicsAttacker](https://wiki.facepunch.com/gmod/Entity:SetPhysicsAttacker)
- **Added:** 2026-12-30
- **Wiki:** "Time in seconds until the entity forgets its physics attacker and prevents it from getting the kill credit."
- **Actual:** the attacker is always kept for 5 seconds. With `0.1`, `Entity:GetPhysicsAttacker( 0 )` still returns the player 1.5 seconds later.
- **Proof:** `classes/entity/SetPhysicsAttacker.lua`: "Always sets the time limit to 5 seconds", "Still has the attacker after a short time limit"

### ENTITY:EndTouch: doesn't run when the trigger is removed
- **Page:** [ENTITY:EndTouch](https://wiki.facepunch.com/gmod/ENTITY:EndTouch)
- **Added:** 2026-12-30
- **Wiki:** "Called when the entity stops touching another entity."
- **Actual:** it doesn't run when the trigger itself is removed, so clean up in `ENTITY:OnRemove` as well. It does run when the other entity is removed, or after `Entity:SetTrigger( false )`.
- **Proof:** `classes/entity/SetTrigger.lua`: "Does not run EndTouch when the trigger itself is removed", "Runs EndTouch when a prop is removed while it's inside", "Runs EndTouch for the props inside when it's turned off"

## Entity inputs, key values and save values

The entries in this section were only seen on `x86-64` so far.

### Entity:AddCallback: errors when the callback isn't a function
- **Page:** [Entity:AddCallback](https://wiki.facepunch.com/gmod/Entity:AddCallback)
- **Added:** 2026-12-30
- **Wiki:** "Returns nothing if the passed callback function was invalid or when asking for a non-existent hook."
- **Actual:** it errors with `bad argument #2 to 'AddCallback' (function expected, got string)`. It only returns nothing for a hook that doesn't exist, which includes a hook name in the wrong case.
- **Proof:** `classes/entity/AddCallback.lua`: "Errors when the callback isn't a function", "Returns nothing for a hook that doesn't exist or has the wrong case"

### Entity:ClearAllOutputs: the name is case-sensitive
- **Page:** [Entity:ClearAllOutputs](https://wiki.facepunch.com/gmod/Entity:ClearAllOutputs)
- **Added:** 2026-12-30
- **Wiki:** doesn't mention it
- **Actual:** `"onuser1"` clears nothing and doesn't error, although `Entity:Input` and `Entity:SetKeyValue` ignore case.
- **Proof:** `classes/entity/ClearAllOutputs.lua`: "Clears nothing when the case of the name is wrong"

### Entity:SetKeyValue: origin doesn't move a prop
- **Page:** [Entity:SetKeyValue](https://wiki.facepunch.com/gmod/Entity:SetKeyValue)
- **Added:** 2026-12-30
- **Wiki:** doesn't mention it
- **Actual:** after a prop has spawned, `origin` moves the entity but not its physics object. The entity goes back to the physics object a moment later, or once the physics object wakes up if it's asleep. Use `Entity:SetPos`.
- **Proof:** `classes/entity/SetKeyValue.lua`: "Only moves an awake prop for a moment with origin, because its physics object stays behind", "Moves a sleeping prop away from its physics object with origin until it wakes up"

### ENTITY:KeyValue: returning true doesn't suppress the key value
- **Page:** [ENTITY:KeyValue](https://wiki.facepunch.com/gmod/ENTITY:KeyValue)
- **Added:** 2026-12-30
- **Wiki:** "Return true to suppress this KeyValue or return false or nothing to apply this key value."
- **Actual:** the key value is applied either way when it comes from `Entity:SetKeyValue`. With a hook that returns `true`, `renderamt` still changes the alpha of the entity.
- **Proof:** `classes/entity/SetKeyValue.lua`: "Still changes the entity when ENT:KeyValue returns true"

### Entity:SetSaveValue: most fields that hold an entity can't be set
- **Page:** [Entity:SetSaveValue](https://wiki.facepunch.com/gmod/Entity:SetSaveValue)
- **Added:** 2026-12-30
- **Wiki:** "Value to set", with the type `any`
- **Actual:** it returns `false` and changes nothing for fields like `m_hOwnerEntity`, `m_hTargetEnt` and `m_hPhysicsAttacker`. Only a few can be set, such as `m_hDamageFilter`, `m_hFilter` and `m_hEnemyFilter`. Check the return value.
- **Proof:** `classes/entity/SetSaveValue.lua`: "Returns false and changes nothing for the owner of an entity", "Can set an entity as the damage filter". The other fields were checked by hand

### Entity:SetSaveValue, Entity:GetInternalVariable: angles are vectors, and times are relative
- **Page:** [Entity:SetSaveValue](https://wiki.facepunch.com/gmod/Entity:SetSaveValue), [Entity:GetInternalVariable](https://wiki.facepunch.com/gmod/Entity:GetInternalVariable)
- **Added:** 2026-12-30
- **Wiki:** doesn't mention it
- **Actual:** a field like `m_angRotation` reads as a `Vector`, and setting it to an `Angle` errors with `bad argument #2 to 'SetSaveValue' (Vector expected, got userdata)`. Setting it to a `Vector` returns `true`, but only `Entity:GetLocalAngles` changes and `Entity:GetAngles` doesn't, so use `Entity:SetAngles`. Fields that hold a time are relative to `CurTime()`, so set them to `10` for 10 seconds from now.
- **Proof:** `classes/entity/SetSaveValue.lua`: "Errors when an angle is given for m_angRotation instead of a vector", "Changes the result of GetLocalAngles for m_angRotation, but not of GetAngles", "Takes times relative to the current time", `classes/entity/GetInternalVariable.lua`: "Returns angles as a vector", "Returns times relative to the current time, so a time that was never set is negative"

## Entity use, thinking and removal

The entries in this section were only seen on `x86-64` so far.

### Entity:Use: the caller defaults to the activator
- **Page:** [Entity:Use](https://wiki.facepunch.com/gmod/Entity:Use(function))
- **Added:** 2026-12-30
- **Wiki:** the default for `caller` is "NULL"
- **Actual:** without a caller, `ENTITY:Use` gets the activator as its caller.
- **Proof:** `classes/entity/Use.lua`: "Uses the activator as the caller without one, with USE_ON and a value of 0"

### Entity:Use: skips GM:PlayerUse and the use type
- **Page:** [Entity:Use](https://wiki.facepunch.com/gmod/Entity:Use(function))
- **Added:** 2026-12-30
- **Wiki:** "Simulates a `+use` action on an entity."
- **Actual:** `GM:PlayerUse` doesn't run, so a hook that returns `false` can't stop it. `ENTITY:Use` runs for every call, even with `SIMPLE_USE`.
- **Proof:** `classes/entity/Use.lua`: "Can't be stopped with GM:PlayerUse", "Runs ENT:Use every time, even with SIMPLE_USE"

### Enums/_USE: DIRECTIONAL_USE stops ENTITY:Use from running
- **Page:** [Enums/_USE](https://wiki.facepunch.com/gmod/Enums/_USE)
- **Added:** 2026-12-30
- **Wiki:** "Like a wheel turning."
- **Actual:** `ENTITY:Use` never runs when a player presses, holds or releases their use key.
- **Proof:** `classes/entity/SetUseType.lua`: "Never runs ENT:Use for a normal key press with DIRECTIONAL_USE"

### Entity:NextThink: the time isn't relative, and 0 stops the entity from thinking
- **Page:** [Entity:NextThink](https://wiki.facepunch.com/gmod/Entity:NextThink)
- **Added:** 2026-12-30
- **Wiki:** "The timestamp, relative to Global.CurTime, when the next think should occur."
- **Actual:** it takes a time like `CurTime() + 1`. A time that already passed runs `ENTITY:Think` on the next tick, but `0` and `-1` stop it from running at all.
- **Proof:** `classes/entity/NextThink.lua`: "Decides when ENT:Think runs next when it's called from outside", "Runs ENT:Think on the next tick for a time that already passed", "Stops ENT:Think from running for -1 and 0"

### Entity:CallOnRemove: errors don't stop other EntityRemoved hooks
- **Page:** [Entity:CallOnRemove](https://wiki.facepunch.com/gmod/Entity:CallOnRemove)
- **Added:** 2026-12-30
- **Wiki:** "An error being thrown inside `removeFunc` will stop other `EntityRemoved` hooks from executing."
- **Actual:** the error is printed, and the other functions and `GM:EntityRemoved` hooks still run.
- **Proof:** `classes/entity/CallOnRemove.lua`: "Keeps running the other functions and EntityRemoved hooks when each function throws an error"

### Entity:DeleteOnRemove: doesn't remove players
- **Page:** [Entity:DeleteOnRemove](https://wiki.facepunch.com/gmod/Entity:DeleteOnRemove)
- **Added:** 2026-12-30
- **Wiki:** "Whenever the entity is removed, entityToRemove will be removed also."
- **Actual:** a player stays on the server, and nothing errors.
- **Proof:** `classes/entity/DeleteOnRemove.lua`: "Does not remove players"

### Entity:DontDeleteOnRemove: only undoes one call
- **Page:** [Entity:DontDeleteOnRemove](https://wiki.facepunch.com/gmod/Entity:DontDeleteOnRemove)
- **Added:** 2026-12-30
- **Wiki:** "This removes the argument entity from an ent's list of entities to 'delete on remove'"
- **Actual:** an entity that was given to `Entity:DeleteOnRemove` twice is on the list twice, and is still removed after one call.
- **Proof:** `classes/entity/DontDeleteOnRemove.lua`: "Only undoes one DeleteOnRemove at a time"

### Entity:Ignite: the length isn't exact, and can't be extended
- **Page:** [Entity:Ignite](https://wiki.facepunch.com/gmod/Entity:Ignite)
- **Added:** 2026-12-30
- **Wiki:** "How long to keep the entity ignited, in seconds."
- **Actual:** the fire lasts about half a second longer, so a length of `0` still burns for about 0.6 seconds. Igniting an entity that's already on fire doesn't change how long it burns. Call `Entity:Extinguish` first.
- **Proof:** `classes/entity/Ignite.lua`: "Burns for longer than the given length, even when it's 0", "Does not burn for longer when it's ignited again", "Burns for longer when it's extinguished before it's ignited again"

### Entity:Ignite: the radius reaches half as far, and doesn't ignite players
- **Page:** [Entity:Ignite](https://wiki.facepunch.com/gmod/Entity:Ignite)
- **Added:** 2026-12-30
- **Wiki:** "The radius of the ignition, will ignite everything around the entity that is in this radius."
- **Actual:** the fire only reaches things within half of the radius. With a radius of `200`, a crate 90 units away is hurt and catches fire, and nothing happens to one 110 units away. Players in reach are hurt but don't catch fire.
- **Proof:** `classes/entity/Ignite.lua`: "Only hurts and ignites things within half of the radius", "Hurts a player in the radius without setting them on fire"

### Entity:AddGesture: returns -1 when the model doesn't have the activity
- **Page:** [Entity:AddGesture](https://wiki.facepunch.com/gmod/Entity:AddGesture)
- **Added:** 2026-12-30
- **Wiki:** "Layer ID of the started gesture, used to manipulate the played gesture by other functions."
- **Actual:** nothing is played and `-1` is returned when the model has no animation for the activity. Check for it before using the ID.
- **Proof:** `classes/entity/AddGesture.lua`: "Returns -1 when the model doesn't have the activity"

### Structures/Bullet: the inflictor defaults to the shooter
- **Page:** [Structures/Bullet](https://wiki.facepunch.com/gmod/Structures/Bullet)
- **Added:** 2026-12-30
- **Wiki:** the default for `Inflictor` is "NULL"
- **Actual:** without one, the inflictor in `GM:EntityTakeDamage` is the entity that `Entity:FireBullets` was called on.
- **Proof:** `classes/entity/FireBullets.lua`: "Hurts what it hits right away, with 1 damage by default"

## Entity networking

The entries in this section were only seen on `x86-64` so far.

### Entity:NetworkVar, Entity:NetworkVarElement: KeyName doesn't work with SetKeyValue on its own
- **Page:** [Entity:NetworkVar](https://wiki.facepunch.com/gmod/Entity:NetworkVar), [Entity:NetworkVarElement](https://wiki.facepunch.com/gmod/Entity:NetworkVarElement)
- **Added:** 2026-12-30
- **Wiki:** "Allows the NetworkVar to be set using Entity:SetKeyValue."
- **Actual:** `Entity:SetKeyValue` leaves the variable at its old value, unless the entity passes the key to `SetNetworkKeyValue` in `ENTITY:KeyValue`.
- **Proof:** `classes/entity/NetworkVar.lua`: "Does not let SetKeyValue change a variable with a KeyName on its own", "Lets SetKeyValue change a variable when ENT:KeyValue calls SetNetworkKeyValue", `classes/entity/NetworkVarElement.lua`: "Lets SetKeyValue change one number by its KeyName, but only when ENT:KeyValue calls SetNetworkKeyValue"

```lua
function ENT:KeyValue( key, value )
    self:SetNetworkKeyValue( key, value )
end
```

### Entity:NetworkVarElement: automatic slots use a whole vector for each number
- **Page:** [Entity:NetworkVarElement](https://wiki.facepunch.com/gmod/Entity:NetworkVarElement)
- **Added:** 2026-12-30
- **Wiki:** "This can be omitted entirely (arguments will shift) and it will use the next available slot."
- **Actual:** each call takes a new `Vector` or `Angle`, so `x` and `y` end up in two different vectors. Numbers only share one when they're given the same slot.
- **Proof:** `classes/entity/NetworkVarElement.lua`: "Uses up a whole vector for each number without a slot", "Keeps several numbers in one vector"

### Entity:NetworkVarNotify: never runs for NetworkVarElement
- **Page:** [Entity:NetworkVarNotify](https://wiki.facepunch.com/gmod/Entity:NetworkVarNotify)
- **Added:** 2026-12-30
- **Wiki:** "Creates a callback that will execute when the given network variable changes - that is, when the `Set<name>()` function is run."
- **Actual:** the callback is accepted for a variable from `Entity:NetworkVarElement`, but it never runs.
- **Proof:** `classes/entity/NetworkVarNotify.lua`: "Never runs for a variable from NetworkVarElement"

### Entity:SetNW2VarProxy: the key is case-sensitive
- **Page:** [Entity:SetNW2VarProxy](https://wiki.facepunch.com/gmod/Entity:SetNW2VarProxy)
- **Added:** 2026-12-30
- **Wiki:** doesn't mention it
- **Actual:** a function for `"Amount"` doesn't run for `Entity:SetNW2Int( "amount", 5 )`. `Entity:SetNWVarProxy` ignores case, so code that's changed from NW to NW2 can stop working.
- **Proof:** `classes/entity/SetNW2VarProxy.lua`: "Does not run for other keys, or for its own key in another case", `classes/entity/SetNWVarProxy.lua`: "Does not run for other keys, but runs for its own key in any case"

### Entity:SetNW2VarProxy: runs before the value changes
- **Page:** [Entity:SetNW2VarProxy](https://wiki.facepunch.com/gmod/Entity:SetNW2VarProxy)
- **Added:** 2026-12-30
- **Wiki:** "Sets a function to be called when the NW2Var changes."
- **Actual:** `Entity:GetNW2Int` still returns the old value inside of the function, and a value that the function sets for the same key is overwritten. `Entity:SetNWVarProxy` runs after the change.
- **Proof:** `classes/entity/SetNW2VarProxy.lua`: "Runs before the value changes, unlike SetNWVarProxy", "Overwrites a value that the callback sets for the same key", `classes/entity/SetNWVarProxy.lua`: "Runs after the value changed, unlike SetNW2VarProxy"

## player

The entries in this section were only seen on `x86-64` so far.

### player.CreateNextBot: the bot holds IN_DUCK and crouches
- **Page:** [player.CreateNextBot](https://wiki.facepunch.com/gmod/player.CreateNextBot)
- **Added:** 2026-12-30
- **Wiki:** "Similar to the serverside command "bot", this function creates a new Player bot with the given name." It doesn't mention crouching.
- **Actual:** every command from the bot has `IN_DUCK` set, so a new bot crouches and is 36 units tall instead of 72. It stands after `Player:Spawn` while the key is still held, and crouches again the next time the key goes from released to held. Clearing the buttons in `GM:StartCommand` keeps it standing. Bots from the `bot` command hold no keys and stand.
- **Proof:** `libraries/player/CreateNextBot.lua`: "Makes a bot that holds IN_DUCK in every command and crouches", "Makes a bot that only stands while GM:StartCommand clears its buttons", "Makes a bot that stands after Spawn, although it still holds IN_DUCK", "Differs from the bot command, whose bots hold no keys and stand"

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
- **Proof:** `libraries/player/CreateNextBot.lua`: "Puts a number in front of a name that's already used, but not right away"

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
On `public` and `prerelease` (version 261203), the server keeps using an entity's old bone and attachment positions for up to 0.1 seconds after the entity moves. On `dev` and `x86-64` (version 261211), they update as soon as it moves.

```lua
-- Kleiner spawns at 0 0 0
kleiner:SetPos( Vector( 500, 0, 0 ) )

local headPos = kleiner:GetBonePosition( kleiner:LookupBone( "ValveBiped.Bip01_Head1" ) )
print( math.Round( headPos.x ) ) --> -1 on public and prerelease, 499 on dev and x86-64
```

- **Added:** 2026-12-29
- **Proof:** the same script on [public](https://glua.dev/?session=ea67afec-de2a-41e8-847b-7ca36422824a), [prerelease](https://glua.dev/?session=1326593a-872f-4f3b-a6ea-aef58392cfe0), [dev](https://glua.dev/?session=448a3569-c933-4afd-a794-cc8825867bd9) and [x86-64](https://glua.dev/?session=75811f7b-fc11-41df-b178-93ac6785a45f), and the "before 2026.12.11" and "since 2026.12.11" cases in `classes/entity/GetBonePosition.lua`
