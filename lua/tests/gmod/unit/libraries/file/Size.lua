return WithFileTestTools( {
    groupName = "file.Size",

    cases = {
        {
            name = "Exists on the file table",
            func = function()
                expect( file.Size ).to.beA( "function" )
            end
        },

        {
            name = "Returns the size in bytes",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "a\0b\r\n" )

                local size = file.Size( path, "DATA" )
                expect( size ).to.equal( 5 )
            end
        },

        {
            name = "Returns 0 for an empty file",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "" )

                local size = file.Size( path, "DATA" )
                expect( size ).to.equal( 0 )
            end
        },

        {
            name = "Returns 0 for a missing file",
            func = function( state )
                local size = file.Size( state.dir .. "/missing.txt", "DATA" )
                expect( size ).to.equal( 0 )
            end
        },

        {
            name = "Returns 0 when the search path is unknown",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                local size = file.Size( path, "NOT_A_PATH" )
                expect( size ).to.equal( 0 )
            end
        },

        {
            name = "Returns nil for names that the game rejects",
            func = function()
                local questionMark = file.Size( "?.txt", "DATA" )
                expect( questionMark ).to.beNil()

                local outside = file.Size( "../garrysmod.ver", "DATA" )
                expect( outside ).to.beNil()
            end
        },

        {
            name = "Handles quotes and parentheses in the file name",
            func = function( state )
                local path = state.dir .. "/it's (1).txt"
                file.Write( path, "Hello World" )

                local size = file.Size( path, "DATA" )
                expect( size ).to.equal( 11 )
            end
        },

        {
            name = "Matches the length of mounted game content",
            func = function()
                local path = "models/props_c17/oildrum001.mdl"
                local contents = file.Read( path, "GAME" )

                local size = file.Size( path, "GAME" )
                expect( size ).to.equal( #contents )
            end
        },

        {
            name = "Errors when the search path is nil",
            func = function()
                local subject = function()
                    file.Size( "hello.txt", nil )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'Size' (string expected, got nil)" )
            end
        }
    }
} )
