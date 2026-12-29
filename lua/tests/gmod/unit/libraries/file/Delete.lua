return WithFileTestTools( {
    groupName = "file.Delete",

    cases = {
        {
            name = "Exists on the file table",
            func = function()
                expect( file.Delete ).to.beA( "function" )
            end
        },

        {
            name = "Deletes a file and returns true",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                local success = file.Delete( path )
                expect( success ).to.beTrue()

                local exists = file.Exists( path, "DATA" )
                expect( exists ).to.beFalse()
            end
        },

        {
            name = "Returns false for a missing file",
            func = function( state )
                local success = file.Delete( state.dir .. "/missing.txt" )
                expect( success ).to.beFalse()
            end
        },

        {
            name = "Deletes an empty directory",
            func = function( state )
                local path = state.dir .. "/folder"
                file.CreateDir( path )

                local success = file.Delete( path )
                expect( success ).to.beTrue()

                local isDir = file.IsDir( path, "DATA" )
                expect( isDir ).to.beFalse()
            end
        },

        {
            name = "Returns false for a directory with contents and keeps them",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                local success = file.Delete( state.dir )
                expect( success ).to.beFalse()

                local contents = file.Read( path, "DATA" )
                expect( contents ).to.equal( "Hello World" )
            end
        },

        {
            name = "Doesn't support wildcards",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                local success = file.Delete( state.dir .. "/*.txt" )
                expect( success ).to.beFalse()

                local exists = file.Exists( path, "DATA" )
                expect( exists ).to.beTrue()
            end
        },

        {
            name = "Doesn't lowercase the file name",
            when = system.IsLinux(),
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                local success = file.Delete( state.dir .. "/HELLO.TXT" )
                expect( success ).to.beFalse()

                local exists = file.Exists( path, "DATA" )
                expect( exists ).to.beTrue()
            end
        },

        {
            name = "Errors when the name is nil",
            func = function()
                local subject = function()
                    file.Delete( nil )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'Delete' (string expected, got nil)" )
            end
        }
    }
} )
