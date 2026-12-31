return WithFileTestTools( {
    groupName = "file.Write",

    cases = {
        {
            name = "Exists on the file table",
            func = function()
                expect( file.Write ).to.beA( "function" )
            end
        },

        {
            name = "Creates a file with the given contents and returns true",
            func = function( state )
                local path = state.dir .. "/hello.txt"

                local success = file.Write( path, "Hello World" )
                expect( success ).to.beTrue()

                local contents = file.Read( path, "DATA" )
                expect( contents ).to.equal( "Hello World" )
            end
        },

        {
            name = "Replaces longer existing contents completely",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )
                file.Write( path, "Hi" )

                local contents = file.Read( path, "DATA" )
                expect( contents ).to.equal( "Hi" )
            end
        },

        {
            name = "Preserves null bytes, high bytes and line endings",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                local expected = "a\0b\255\r\n\0"
                file.Write( path, expected )

                local contents = file.Read( path, "DATA" )
                expect( contents ).to.equal( expected )
            end
        },

        {
            name = "Lowercases the file name",
            func = function( state )
                file.Write( state.dir .. "/HELLO.TXT", "Hello World" )

                local files = file.Find( state.dir .. "/*", "DATA" )
                expect( files ).to.deepEqual( { "hello.txt" } )
            end
        },

        {
            name = "Returns false for extensions that aren't allowed",
            func = function( state )
                local lua = file.Write( state.dir .. "/hello.lua", "" )
                expect( lua ).to.beFalse()

                local exe = file.Write( state.dir .. "/hello.exe", "" )
                expect( exe ).to.beFalse()

                local cfg = file.Write( state.dir .. "/hello.cfg", "" )
                expect( cfg ).to.beFalse()

                local noExtension = file.Write( state.dir .. "/hello", "" )
                expect( noExtension ).to.beFalse()

                local files = file.Find( state.dir .. "/*", "DATA" )
                expect( files ).to.deepEqual( {} )
            end
        },

        {
            name = "Only checks the last extension",
            func = function( state )
                local success = file.Write( state.dir .. "/hello.lua.txt", "" )
                expect( success ).to.beTrue()
            end
        },

        {
            name = "Returns false for restricted characters",
            func = function( state )
                local colon = file.Write( state.dir .. "/a:b.txt", "" )
                expect( colon ).to.beFalse()

                local consecutiveSpaces = file.Write( state.dir .. "/a  b.txt", "" )
                expect( consecutiveSpaces ).to.beFalse()

                local nonLatin = file.Write( state.dir .. "/g\196\153\197\155.txt", "" )
                expect( nonLatin ).to.beFalse()
            end
        },

        {
            name = "Allows quotes, parentheses and single spaces",
            func = function( state )
                local path = state.dir .. "/it's (1).txt"

                local success = file.Write( path, "Hello World" )
                expect( success ).to.beTrue()

                local contents = file.Read( path, "DATA" )
                expect( contents ).to.equal( "Hello World" )
            end
        },

        {
            name = "Returns false instead of creating a missing directory",
            func = function( state )
                local success = file.Write( state.dir .. "/missing/hello.txt", "" )
                expect( success ).to.beFalse()

                local exists = file.Exists( state.dir .. "/missing", "DATA" )
                expect( exists ).to.beFalse()
            end
        },

        {
            name = "Returns false when leaving the data folder",
            func = function()
                local success = file.Write( "../gmod_tests_escape.txt", "" )
                expect( success ).to.beFalse()

                local exists = file.Exists( "gmod_tests_escape.txt", "MOD" )
                expect( exists ).to.beFalse()
            end
        },

        {
            name = "Empties the file and returns true when the contents are nil",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                local success = file.Write( path, nil )
                expect( success ).to.beTrue()

                local contents = file.Read( path, "DATA" )
                expect( contents ).to.equal( "" )
            end
        },

        {
            name = "Empties the file and returns true when the contents are a table or a boolean",
            func = function( state )
                local path = state.dir .. "/hello.txt"

                for _, invalidContents in ipairs( { {}, true } ) do
                    file.Write( path, "Hello World" )

                    local success = file.Write( path, invalidContents )
                    expect( success ).to.beTrue()

                    local contents = file.Read( path, "DATA" )
                    expect( contents ).to.equal( "" )
                end
            end
        },

        {
            name = "Converts numbers to strings",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, 12.5 )

                local contents = file.Read( path, "DATA" )
                expect( contents ).to.equal( "12.5" )
            end
        },

        {
            name = "Errors when the file name is nil",
            func = function()
                expect( file.Write, nil, "Hello World" ).to.err()
            end
        }
    }
} )
