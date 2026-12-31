return WithFileTestTools( {
    groupName = "file.AsyncRead",

    cases = {
        {
            name = "Exists on the file table",
            func = function()
                expect( file.AsyncRead ).to.beA( "function" )
            end
        },

        {
            name = "Passes the file name, search path, status and contents to the callback",
            async = true,
            timeout = 1,
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                file.AsyncRead( path, "DATA", function( fileName, gamePath, status, data )
                    expect( fileName ).to.equal( path )
                    expect( gamePath ).to.equal( "DATA" )
                    expect( status ).to.equal( FSASYNC_OK )
                    expect( data ).to.equal( "Hello World" )

                    done()
                end )
            end
        },

        {
            name = "Returns FSASYNC_OK when the read is queued",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                local status = file.AsyncRead( path, "DATA", function() end )
                expect( status ).to.equal( FSASYNC_OK )
            end
        },

        {
            name = "Calls the callback after returning",
            async = true,
            timeout = 1,
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                local returned = false

                file.AsyncRead( path, "DATA", function()
                    expect( returned ).to.beTrue()

                    done()
                end )

                returned = true
            end
        },

        {
            name = "Still calls the callback after returning when sync is true",
            async = true,
            timeout = 1,
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                local returned = false

                -- Sync reads freeze the server when started inside another read's callback
                timer.Simple( 0, function()
                    file.AsyncRead( path, "DATA", function( _, _, status, data )
                        expect( returned ).to.beTrue()
                        expect( status ).to.equal( FSASYNC_OK )
                        expect( data ).to.equal( "Hello World" )

                        done()
                    end, true )

                    returned = true
                end )
            end
        },

        {
            name = "Calls the callback with FSASYNC_ERR_FILEOPEN when the file is missing",
            async = true,
            timeout = 1,
            func = function( state )
                local path = state.dir .. "/missing.txt"

                file.AsyncRead( path, "DATA", function( fileName, gamePath, status, data )
                    expect( fileName ).to.equal( path )
                    expect( gamePath ).to.equal( "DATA" )
                    expect( status ).to.equal( FSASYNC_ERR_FILEOPEN )
                    expect( data ).to.equal( "" )

                    done()
                end )
            end
        },

        {
            name = "Calls the callback with FSASYNC_ERR_FILEOPEN when the file is missing and sync is true",
            async = true,
            timeout = 1,
            func = function( state )
                local path = state.dir .. "/missing.txt"

                -- Sync reads freeze the server when started inside another read's callback
                timer.Simple( 0, function()
                    file.AsyncRead( path, "DATA", function( _, _, status, data )
                        expect( status ).to.equal( FSASYNC_ERR_FILEOPEN )
                        expect( data ).to.equal( "" )

                        done()
                    end, true )
                end )
            end
        },

        {
            name = "Returns FSASYNC_ERR_FILEOPEN when the file is missing",
            func = function( state )
                local path = state.dir .. "/missing.txt"

                local status = file.AsyncRead( path, "DATA", function() end )
                expect( status ).to.equal( FSASYNC_ERR_FILEOPEN )
            end
        },

        {
            name = "Calls the callback before returning when the file is missing",
            func = function( state )
                local path = state.dir .. "/missing.txt"
                local called = false

                file.AsyncRead( path, "DATA", function()
                    called = true
                end )

                expect( called ).to.beTrue()
            end
        },

        {
            name = "Calls the callback before returning for a missing or empty file, even when sync is true",
            func = function( state )
                local emptyPath = state.dir .. "/empty.txt"
                file.Write( emptyPath, "" )

                for _, path in ipairs( { state.dir .. "/missing.txt", emptyPath } ) do
                    local called = false

                    file.AsyncRead( path, "DATA", function()
                        called = true
                    end, true )

                    expect( called ).to.beTrue()
                end
            end
        },

        {
            name = "Calls the callback with FSASYNC_ERR_FILEOPEN when the search path is unknown",
            async = true,
            timeout = 1,
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                file.AsyncRead( path, "NOT_A_PATH", function( _, _, status, data )
                    expect( status ).to.equal( FSASYNC_ERR_FILEOPEN )
                    expect( data ).to.equal( "" )

                    done()
                end )
            end
        },

        {
            name = "Calls the callback with FSASYNC_ERR_FILEOPEN when leaving the search path",
            async = true,
            timeout = 1,
            func = function()
                local existsOutside = file.Exists( "garrysmod.ver", "MOD" )
                expect( existsOutside ).to.beTrue()

                file.AsyncRead( "../garrysmod.ver", "DATA", function( _, _, status, data )
                    expect( status ).to.equal( FSASYNC_ERR_FILEOPEN )
                    expect( data ).to.equal( "" )

                    done()
                end )
            end
        },

        {
            name = "Passes an empty string for an empty file",
            async = true,
            timeout = 1,
            func = function( state )
                local path = state.dir .. "/empty.txt"
                file.Write( path, "" )

                file.AsyncRead( path, "DATA", function( _, _, _, data )
                    expect( data ).to.equal( "" )

                    done()
                end )
            end
        },

        {
            name = "Reports FSASYNC_ERR_FILEOPEN for an empty file that exists",
            async = true,
            timeout = 1,
            func = function( state )
                local path = state.dir .. "/empty.txt"
                file.Write( path, "" )

                local exists = file.Exists( path, "DATA" )
                expect( exists ).to.beTrue()

                file.AsyncRead( path, "DATA", function( _, _, status )
                    expect( status ).to.equal( FSASYNC_ERR_FILEOPEN )

                    done()
                end )
            end
        },

        {
            name = "Reports FSASYNC_ERR_READING for a directory",
            when = system.IsLinux(),
            async = true,
            timeout = 1,
            func = function( state )
                file.AsyncRead( state.dir, "DATA", function( _, _, status, data )
                    expect( status ).to.equal( FSASYNC_ERR_READING )
                    expect( data ).to.equal( "" )

                    done()
                end )
            end
        },

        {
            name = "Preserves null bytes, high bytes and line endings",
            async = true,
            timeout = 1,
            func = function( state )
                local path = state.dir .. "/binary.txt"
                local contents = "a\0b\255\r\n\0"
                file.Write( path, contents )

                file.AsyncRead( path, "DATA", function( _, _, _, data )
                    expect( data ).to.equal( contents )

                    done()
                end )
            end
        },

        {
            name = "Reads a large file completely",
            async = true,
            timeout = 2,
            func = function( state )
                local path = state.dir .. "/large.txt"
                local contents = string.rep( "0123456789abcde\0", 65536 )
                file.Write( path, contents )

                file.AsyncRead( path, "DATA", function( _, _, status, data )
                    local matches = data == contents

                    expect( status ).to.equal( FSASYNC_OK )
                    expect( #data ).to.equal( 1048576 )
                    expect( matches ).to.beTrue()

                    done()
                end )
            end
        },

        {
            name = "Reads mounted game content",
            async = true,
            timeout = 1,
            func = function()
                local path = "models/props_c17/oildrum001.mdl"
                local contents = file.Read( path, "GAME" )
                expect( contents ).to.beA( "string" )

                file.AsyncRead( path, "GAME", function( _, _, status, data )
                    local matches = data == contents

                    expect( status ).to.equal( FSASYNC_OK )
                    expect( matches ).to.beTrue()

                    done()
                end )
            end
        },

        {
            name = "Passes lsv as the search path when reading from LUA",
            async = true,
            timeout = 1,
            func = function()
                file.AsyncRead( "includes/init.lua", "LUA", function( _, gamePath, status )
                    expect( gamePath ).to.equal( "lsv" )
                    expect( status ).to.equal( FSASYNC_OK )

                    done()
                end )
            end
        },

        {
            name = "Calls every callback when the same file is queued twice",
            async = true,
            timeout = 1,
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                local firstData

                file.AsyncRead( path, "DATA", function( _, _, _, data )
                    firstData = data
                end )

                file.AsyncRead( path, "DATA", function( _, _, _, data )
                    expect( firstData ).to.equal( "Hello World" )
                    expect( data ).to.equal( "Hello World" )

                    done()
                end )
            end
        },

        {
            name = "Gives each callback the contents of its own file",
            async = true,
            timeout = 1,
            func = function( state )
                local firstPath = state.dir .. "/first.txt"
                local secondPath = state.dir .. "/second.txt"
                file.Write( firstPath, "first" )
                file.Write( secondPath, "second" )

                local firstData

                file.AsyncRead( firstPath, "DATA", function( _, _, _, data )
                    firstData = data
                end )

                file.AsyncRead( secondPath, "DATA", function( _, _, _, data )
                    expect( firstData ).to.equal( "first" )
                    expect( data ).to.equal( "second" )

                    done()
                end )
            end
        },

        {
            name = "Can queue another read from inside a callback",
            async = true,
            timeout = 1,
            func = function( state )
                local outerPath = state.dir .. "/outer.txt"
                local innerPath = state.dir .. "/inner.txt"
                file.Write( outerPath, "outer" )
                file.Write( innerPath, "inner" )

                file.AsyncRead( outerPath, "DATA", function()
                    file.AsyncRead( innerPath, "DATA", function( _, _, status, data )
                        expect( status ).to.equal( FSASYNC_OK )
                        expect( data ).to.equal( "inner" )

                        done()
                    end )
                end )
            end
        },

        {
            name = "Reports a missing file from inside a callback",
            async = true,
            timeout = 1,
            func = function( state )
                local outerPath = state.dir .. "/outer.txt"
                local missingPath = state.dir .. "/missing.txt"
                file.Write( outerPath, "outer" )

                file.AsyncRead( outerPath, "DATA", function()
                    file.AsyncRead( missingPath, "DATA", function( _, _, status )
                        expect( status ).to.equal( FSASYNC_ERR_FILEOPEN )

                        done()
                    end )
                end )
            end
        },

        {
            name = "Errors when sync is explicitly nil",
            func = function()
                local subject = function()
                    file.AsyncRead( "hello.txt", "DATA", function() end, nil )
                end

                expect( subject ).to.errWith( "bad argument #4 to 'AsyncRead' (bool expected, got nil)" )
            end
        },

        {
            name = "Errors when sync is a number",
            func = function()
                local subject = function()
                    file.AsyncRead( "hello.txt", "DATA", function() end, 1 )
                end

                expect( subject ).to.errWith( "bad argument #4 to 'AsyncRead' (bool expected, got number)" )
            end
        },

        {
            name = "Errors when the callback is missing",
            func = function()
                local subject = function()
                    file.AsyncRead( "hello.txt", "DATA" )
                end

                expect( subject ).to.errWith( "bad argument #3 to 'AsyncRead' (function expected, got no value)" )
            end
        },

        {
            name = "Errors when the file name is nil",
            func = function()
                local subject = function()
                    file.AsyncRead( nil, "DATA", function() end )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'AsyncRead' (string expected, got nil)" )
            end
        },

        {
            name = "Errors when the search path is nil",
            func = function()
                local subject = function()
                    file.AsyncRead( "hello.txt", nil, function() end )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'AsyncRead' (string expected, got nil)" )
            end
        }
    }
} )
