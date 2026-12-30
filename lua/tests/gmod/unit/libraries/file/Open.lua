return WithFileTestTools( {
    groupName = "file.Open",

    cases = {
        {
            name = "Exists on the file table",
            func = function()
                expect( file.Open ).to.beA( "function" )
            end
        },

        {
            name = "Returns a File for an existing file",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                state.file = file.Open( path, "rb", "DATA" )
                expect( state.file ).to.beA( "File" )
            end,

            cleanup = function( state )
                if IsValid( state.file ) then
                    state.file:Close()
                end
            end
        },

        {
            name = "Returns nil when reading a missing file",
            func = function( state )
                local missing = file.Open( state.dir .. "/missing.txt", "rb", "DATA" )
                expect( missing ).to.beNil()
            end
        },

        {
            name = "Returns nil for unsupported modes without changing the file",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                local errors = {}
                hook.Add( "OnLuaError", "GmodTests", function( err ) table.insert( errors, err ) end )

                local unknown = file.Open( path, "zz", "DATA" )
                expect( unknown ).to.beNil()

                local empty = file.Open( path, "", "DATA" )
                expect( empty ).to.beNil()

                local readWrite = file.Open( path, "rw", "DATA" )
                expect( readWrite ).to.beNil()

                local readPlus = file.Open( path, "r+", "DATA" )
                expect( readPlus ).to.beNil()

                expect( errors ).to.deepEqual( {
                    "file.Open: Invalid file open mode 'zz'!",
                    "file.Open: Invalid file open mode ''!",
                    "file.Open: Invalid file open mode 'rw'!",
                    "file.Open: Invalid file open mode 'r+'!"
                } )

                local contents = file.Read( path, "DATA" )
                expect( contents ).to.equal( "Hello World" )
            end
        },

        {
            name = "Empties an existing file in write mode",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                state.file = file.Open( path, "wb", "DATA" )
                state.file:Close()

                local size = file.Size( path, "DATA" )
                expect( size ).to.equal( 0 )
            end,

            cleanup = function( state )
                if IsValid( state.file ) then
                    state.file:Close()
                end
            end
        },

        {
            name = "Writes after the existing contents in append mode",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello" )

                state.file = file.Open( path, "ab", "DATA" )
                state.file:Write( " World" )
                state.file:Close()

                local contents = file.Read( path, "DATA" )
                expect( contents ).to.equal( "Hello World" )
            end,

            cleanup = function( state )
                if IsValid( state.file ) then
                    state.file:Close()
                end
            end
        },

        {
            name = "Returns nil when writing outside of DATA",
            func = function()
                local game = file.Open( "gmod_tests_open.txt", "wb", "GAME" )
                expect( game ).to.beNil()

                local mod = file.Open( "gmod_tests_open.txt", "wb", "MOD" )
                expect( mod ).to.beNil()

                local exists = file.Exists( "gmod_tests_open.txt", "GAME" )
                expect( exists ).to.beFalse()
            end
        },

        {
            name = "Errors when the file name is nil",
            func = function()
                local subject = function()
                    file.Open( nil, "rb", "DATA" )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'Open' (string expected, got nil)" )
            end
        },

        {
            name = "Errors when the mode is nil",
            func = function()
                local subject = function()
                    file.Open( "hello.txt", nil, "DATA" )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'Open' (string expected, got nil)" )
            end
        },

        {
            name = "Errors when the search path is nil",
            func = function()
                local subject = function()
                    file.Open( "hello.txt", "rb", nil )
                end

                expect( subject ).to.errWith( "bad argument #3 to 'Open' (string expected, got nil)" )
            end
        }
    }
} )
