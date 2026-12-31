return WithFileTestTools( {
    groupName = "file.Find",

    cases = {
        {
            name = "Exists on the file table",
            func = function()
                expect( file.Find ).to.beA( "function" )
            end
        },

        {
            name = "Returns files and directories separately, sorted by name",
            func = function( state )
                file.Write( state.dir .. "/b.txt", "" )
                file.Write( state.dir .. "/a.txt", "" )
                file.Write( state.dir .. "/c.json", "" )
                file.CreateDir( state.dir .. "/folder_b" )
                file.CreateDir( state.dir .. "/folder_a" )

                local files, folders = file.Find( state.dir .. "/*", "DATA" )
                expect( files ).to.deepEqual( { "a.txt", "b.txt", "c.json" } )
                expect( folders ).to.deepEqual( { "folder_a", "folder_b" } )
            end
        },

        {
            name = "Sorts files and directories in descending order with namedesc",
            func = function( state )
                file.Write( state.dir .. "/b.txt", "" )
                file.Write( state.dir .. "/a.txt", "" )
                file.Write( state.dir .. "/c.json", "" )
                file.CreateDir( state.dir .. "/folder_b" )
                file.CreateDir( state.dir .. "/folder_a" )

                local files, folders = file.Find( state.dir .. "/*", "DATA", "namedesc" )
                expect( files ).to.deepEqual( { "c.json", "b.txt", "a.txt" } )
                expect( folders ).to.deepEqual( { "folder_b", "folder_a" } )
            end
        },

        {
            name = "Sorts by modification time with dateasc and datedesc",
            async = true,
            timeout = 3,
            func = function( state )
                file.Write( state.dir .. "/z_older.txt", "" )

                timer.Simple( 1.2, function()
                    file.Write( state.dir .. "/a_newer.txt", "" )

                    local ascending = file.Find( state.dir .. "/*", "DATA", "dateasc" )
                    expect( ascending ).to.deepEqual( { "z_older.txt", "a_newer.txt" } )

                    local descending = file.Find( state.dir .. "/*", "DATA", "datedesc" )
                    expect( descending ).to.deepEqual( { "a_newer.txt", "z_older.txt" } )

                    done()
                end )
            end
        },

        {
            name = "Sorts by name when the sorting is unknown",
            func = function( state )
                file.Write( state.dir .. "/b.txt", "" )
                file.Write( state.dir .. "/a.txt", "" )
                file.Write( state.dir .. "/c.json", "" )

                local files = file.Find( state.dir .. "/*", "DATA", "unknown" )
                expect( files ).to.deepEqual( { "a.txt", "b.txt", "c.json" } )
            end
        },

        {
            name = "Filters by extension",
            func = function( state )
                file.Write( state.dir .. "/b.txt", "" )
                file.Write( state.dir .. "/a.txt", "" )
                file.Write( state.dir .. "/c.json", "" )

                local files = file.Find( state.dir .. "/*.txt", "DATA" )
                expect( files ).to.deepEqual( { "a.txt", "b.txt" } )
            end
        },

        {
            name = "Applies the wildcard to directories too",
            func = function( state )
                file.CreateDir( state.dir .. "/folder" )
                file.CreateDir( state.dir .. "/folder.txt" )

                local _, folders = file.Find( state.dir .. "/*.txt", "DATA" )
                expect( folders ).to.deepEqual( { "folder.txt" } )
            end
        },

        {
            name = "Supports wildcards in the middle of the name",
            func = function( state )
                file.Write( state.dir .. "/item_1.txt", "" )
                file.Write( state.dir .. "/item_1.json", "" )
                file.Write( state.dir .. "/other.txt", "" )

                local files = file.Find( state.dir .. "/item*.txt", "DATA" )
                expect( files ).to.deepEqual( { "item_1.txt" } )
            end
        },

        {
            name = "Returns nil when the name contains a question mark",
            func = function( state )
                file.Write( state.dir .. "/b.txt", "" )
                file.Write( state.dir .. "/a.txt", "" )
                file.Write( state.dir .. "/c.json", "" )

                local files, folders = file.Find( state.dir .. "/?.txt", "DATA" )
                expect( files ).to.beNil()
                expect( folders ).to.beNil()
            end
        },

        {
            name = "Returns nil when leaving the search path",
            func = function()
                local files, folders = file.Find( "../*", "DATA" )
                expect( files ).to.beNil()
                expect( folders ).to.beNil()
            end
        },

        {
            name = "Returns nil for names that the game rejects",
            func = function()
                for _, name in ipairs( { "/*", "./*", "a..b*", "a|b*", "a:b*", "\195\169*" } ) do
                    local files, folders = file.Find( name, "DATA" )
                    expect( files ).to.beNil()
                    expect( folders ).to.beNil()
                end
            end
        },

        {
            name = "Returns the directory itself without a wildcard",
            func = function( state )
                file.Write( state.dir .. "/b.txt", "" )
                file.Write( state.dir .. "/a.txt", "" )
                file.Write( state.dir .. "/c.json", "" )

                local files, folders = file.Find( state.dir, "DATA" )
                local dirName = string.GetFileFromFilename( state.dir )

                expect( files ).to.deepEqual( {} )
                expect( folders ).to.deepEqual( { dirName } )
            end
        },

        {
            name = "Doesn't search inside subdirectories",
            func = function( state )
                file.CreateDir( state.dir .. "/folder" )
                file.Write( state.dir .. "/folder/inner.txt", "" )

                local files = file.Find( state.dir .. "/*", "DATA" )
                expect( files ).to.deepEqual( {} )
            end
        },

        {
            name = "Returns empty tables when the directory is missing",
            func = function( state )
                local files, folders = file.Find( state.dir .. "/missing/*", "DATA" )
                expect( files ).to.deepEqual( {} )
                expect( folders ).to.deepEqual( {} )
            end
        },

        {
            name = "Returns empty tables when the search path is unknown",
            func = function()
                local files, folders = file.Find( "*", "NOT_A_PATH" )
                expect( files ).to.deepEqual( {} )
                expect( folders ).to.deepEqual( {} )
            end
        },

        {
            name = "Lists file names with parentheses",
            func = function( state )
                file.Write( state.dir .. "/copy.txt", "" )
                file.Write( state.dir .. "/copy (1).txt", "" )

                local files = file.Find( state.dir .. "/*", "DATA" )
                expect( files ).to.deepEqual( { "copy (1).txt", "copy.txt" } )
            end
        },

        {
            name = "Skips file names that start with a dot",
            func = function( state )
                state.hiddenPath = state.dir .. "/.hidden.txt"
                file.Write( state.hiddenPath, "" )

                local exists = file.Exists( state.hiddenPath, "DATA" )
                expect( exists ).to.beTrue()

                local files = file.Find( state.dir .. "/*", "DATA" )
                expect( files ).to.deepEqual( {} )
            end,

            cleanup = function( state )
                file.Delete( state.hiddenPath )
            end
        },

        {
            name = "Treats repeated slashes as one",
            func = function( state )
                file.Write( state.dir .. "/b.txt", "" )
                file.Write( state.dir .. "/a.txt", "" )
                file.Write( state.dir .. "/c.json", "" )

                local double = file.Find( state.dir .. "//*", "DATA" )
                expect( double ).to.deepEqual( { "a.txt", "b.txt", "c.json" } )

                local triple = file.Find( state.dir .. "///*", "DATA" )
                expect( triple ).to.deepEqual( { "a.txt", "b.txt", "c.json" } )
            end
        },

        {
            name = "Doesn't list a slash as a directory in GAME",
            when = VERSION >= 261211,
            func = function()
                local _, folders = file.Find( "*", "GAME" )
                local hasLua = table.HasValue( folders, "lua" )
                local hasSlash = table.HasValue( folders, "/" )

                expect( hasLua ).to.beTrue()
                expect( hasSlash ).to.beFalse()
            end
        },

        {
            -- https://github.com/Facepunch/garrysmod-issues/issues/7123
            name = "Lists a slash as a directory in GAME",
            when = VERSION < 261211,
            func = function()
                local _, folders = file.Find( "*", "GAME" )
                local hasLua = table.HasValue( folders, "lua" )
                local hasSlash = table.HasValue( folders, "/" )

                expect( hasLua ).to.beTrue()
                expect( hasSlash ).to.beTrue()
            end
        },

        {
            name = "Lists text files in LUA as files",
            func = function()
                local files, folders = file.Find( "*", "LUA" )
                local inFiles = table.HasValue( files, "send.txt" )
                local inFolders = table.HasValue( folders, "send.txt" )

                expect( inFiles ).to.beTrue()
                expect( inFolders ).to.beFalse()
            end
        },

        {
            name = "Errors when the name is nil",
            func = function()
                local subject = function()
                    file.Find( nil, "DATA" )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'Find' (string expected, got nil)" )
            end
        },

        {
            name = "Errors when the search path is nil",
            func = function()
                local subject = function()
                    file.Find( "*", nil )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'Find' (string expected, got nil)" )
            end
        }
    }
} )
