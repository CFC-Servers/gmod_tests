return WithFileTestTools( {
    groupName = "file.CreateDir",

    cases = {
        {
            name = "Exists on the file table",
            func = function()
                expect( file.CreateDir ).to.beA( "function" )
            end
        },

        {
            name = "Creates a directory",
            func = function( state )
                local path = state.dir .. "/folder"

                local before = file.IsDir( path, "DATA" )
                expect( before ).to.beFalse()

                file.CreateDir( path )

                local after = file.IsDir( path, "DATA" )
                expect( after ).to.beTrue()
            end
        },

        {
            name = "Creates every missing parent directory",
            func = function( state )
                file.CreateDir( state.dir .. "/a/b/c" )

                local isDir = file.IsDir( state.dir .. "/a/b/c", "DATA" )
                expect( isDir ).to.beTrue()
            end
        },

        {
            name = "Keeps the contents of a directory that already exists",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                file.CreateDir( state.dir )

                local contents = file.Read( path, "DATA" )
                expect( contents ).to.equal( "Hello World" )
            end
        },

        {
            name = "Doesn't replace a file with the same name",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                file.CreateDir( path )

                local contents = file.Read( path, "DATA" )
                expect( contents ).to.equal( "Hello World" )
            end
        },

        {
            name = "Lowercases the directory name",
            func = function( state )
                file.CreateDir( state.dir .. "/FOLDER" )

                local _, folders = file.Find( state.dir .. "/*", "DATA" )
                expect( folders ).to.deepEqual( { "folder" } )
            end
        },

        {
            name = "Doesn't create directories outside of the data folder",
            func = function()
                file.CreateDir( "../gmod_tests_escape" )

                local isDir = file.IsDir( "gmod_tests_escape", "MOD" )
                expect( isDir ).to.beFalse()
            end
        },

        {
            name = "Errors when the name is nil",
            func = function()
                local subject = function()
                    file.CreateDir( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'CreateDir' (string expected, got nil)" )
            end
        }
    }
} )
