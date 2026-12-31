return WithFileTestTools( {
    groupName = "file.Read",

    cases = {
        {
            name = "Exists on the file table",
            func = function()
                expect( file.Read ).to.beA( "function" )
            end
        },

        {
            name = "Returns the contents of the file",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                local contents = file.Read( path, "DATA" )
                expect( contents ).to.equal( "Hello World" )
            end
        },

        {
            name = "Reads from DATA when the search path is missing or false",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                local missing = file.Read( path )
                expect( missing ).to.equal( "Hello World" )

                local falsePath = file.Read( path, false )
                expect( falsePath ).to.equal( "Hello World" )
            end
        },

        {
            name = "Reads from GAME when the search path is true",
            func = function()
                local expected = file.Read( "garrysmod.ver", "GAME" )
                expect( expected ).to.beA( "string" )

                local contents = file.Read( "garrysmod.ver", true )
                expect( contents ).to.equal( expected )
            end
        },

        {
            name = "Returns an empty string for an empty file",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "" )

                local contents = file.Read( path, "DATA" )
                expect( contents ).to.equal( "" )
            end
        },

        {
            name = "Returns nil when the file is missing",
            func = function( state )
                local contents = file.Read( state.dir .. "/missing.txt", "DATA" )
                expect( contents ).to.beNil()
            end
        },

        {
            name = "Returns nil when the search path is unknown",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                local contents = file.Read( path, "NOT_A_PATH" )
                expect( contents ).to.beNil()
            end
        },

        {
            name = "Returns nil when leaving the search path",
            func = function()
                local contents = file.Read( "../garrysmod.ver", "DATA" )
                expect( contents ).to.beNil()
            end
        },

        {
            name = "Returns an empty string for a directory",
            when = system.IsLinux(),
            func = function( state )
                local contents = file.Read( state.dir, "DATA" )
                expect( contents ).to.equal( "" )
            end
        },

        {
            name = "Returns every byte of a UTF-16 file",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                local utf16 = "\255\254H\0i\0"
                file.Write( path, utf16 )

                local contents = file.Read( path, "DATA" )
                expect( contents ).to.equal( utf16 )
            end
        },

        {
            name = "Ignores case in DATA",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                local contents = file.Read( state.dir .. "/HELLO.TXT", "DATA" )
                expect( contents ).to.equal( "Hello World" )
            end
        },

        {
            name = "Ignores case in GAME and LUA",
            func = function()
                local version = file.Read( "GARRYSMOD.VER", "GAME" )
                expect( version ).to.beA( "string" )

                local init = file.Read( "INCLUDES/INIT.LUA", "LUA" )
                expect( init ).to.beA( "string" )
            end
        },

        {
            name = "Accepts repeated slashes and backslashes",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                local repeated = file.Read( state.dir .. "//hello.txt", "DATA" )
                expect( repeated ).to.equal( "Hello World" )

                local backslash = file.Read( state.dir .. "\\hello.txt", "DATA" )
                expect( backslash ).to.equal( "Hello World" )
            end
        },

        {
            name = "Errors when the file name is nil",
            func = function()
                expect( file.Read, nil ).to.err()
            end
        }
    }
} )
