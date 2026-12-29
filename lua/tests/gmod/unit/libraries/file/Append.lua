return WithFileTestTools( {
    groupName = "file.Append",

    cases = {
        {
            name = "Exists on the file table",
            func = function()
                expect( file.Append ).to.beA( "function" )
            end
        },

        {
            name = "Adds to the end of an existing file and returns true",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello" )

                local success = file.Append( path, " World" )
                expect( success ).to.beTrue()

                local contents = file.Read( path, "DATA" )
                expect( contents ).to.equal( "Hello World" )
            end
        },

        {
            name = "Creates the file when it is missing",
            func = function( state )
                local path = state.dir .. "/hello.txt"

                local success = file.Append( path, "Hello World" )
                expect( success ).to.beTrue()

                local contents = file.Read( path, "DATA" )
                expect( contents ).to.equal( "Hello World" )
            end
        },

        {
            name = "Preserves newlines and null bytes",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Append( path, "one\n" )
                file.Append( path, "\ntwo\0three\r\n" )

                local contents = file.Read( path, "DATA" )
                expect( contents ).to.equal( "one\n\ntwo\0three\r\n" )
            end
        },

        {
            name = "Returns false for extensions that aren't allowed",
            func = function( state )
                local success = file.Append( state.dir .. "/hello.lua", "" )
                expect( success ).to.beFalse()
            end
        },

        {
            name = "Returns false when the directory is missing",
            func = function( state )
                local success = file.Append( state.dir .. "/missing/hello.txt", "" )
                expect( success ).to.beFalse()
            end
        },

        {
            name = "Leaves the file unchanged and returns true when the contents are nil",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                local success = file.Append( path, nil )
                expect( success ).to.beTrue()

                local contents = file.Read( path, "DATA" )
                expect( contents ).to.equal( "Hello World" )
            end
        },

        {
            name = "Errors when the file name is nil",
            func = function()
                expect( file.Append, nil, "Hello World" ).to.err()
            end
        }
    }
} )
