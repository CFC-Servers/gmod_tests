return WithFileTestTools( {
    groupName = "file.Rename",

    cases = {
        {
            name = "Exists on the file table",
            func = function()
                expect( file.Rename ).to.beA( "function" )
            end
        },

        {
            name = "Moves the contents to the new name and returns true",
            func = function( state )
                local source = state.dir .. "/source.txt"
                local target = state.dir .. "/target.txt"
                file.Write( source, "Hello World" )

                local success = file.Rename( source, target )
                expect( success ).to.beTrue()

                local sourceExists = file.Exists( source, "DATA" )
                expect( sourceExists ).to.beFalse()

                local contents = file.Read( target, "DATA" )
                expect( contents ).to.equal( "Hello World" )
            end
        },

        {
            name = "Returns false when the original file is missing",
            func = function( state )
                local success = file.Rename( state.dir .. "/missing.txt", state.dir .. "/target.txt" )
                expect( success ).to.beFalse()
            end
        },

        {
            name = "Overwrites an existing target",
            when = system.IsLinux(),
            func = function( state )
                local source = state.dir .. "/source.txt"
                local target = state.dir .. "/target.txt"
                file.Write( source, "Hello World" )
                file.Write( target, "Old contents" )

                local success = file.Rename( source, target )
                expect( success ).to.beTrue()

                local contents = file.Read( target, "DATA" )
                expect( contents ).to.equal( "Hello World" )
            end
        },

        {
            name = "Creates missing directories in the target",
            func = function( state )
                local source = state.dir .. "/source.txt"
                local target = state.dir .. "/new/folder/target.txt"
                file.Write( source, "Hello World" )

                local success = file.Rename( source, target )
                expect( success ).to.beTrue()

                local contents = file.Read( target, "DATA" )
                expect( contents ).to.equal( "Hello World" )
            end
        },

        {
            name = "Renames a directory with its contents",
            func = function( state )
                file.CreateDir( state.dir .. "/old" )
                file.Write( state.dir .. "/old/hello.txt", "Hello World" )

                local success = file.Rename( state.dir .. "/old", state.dir .. "/new" )
                expect( success ).to.beTrue()

                local contents = file.Read( state.dir .. "/new/hello.txt", "DATA" )
                expect( contents ).to.equal( "Hello World" )
            end
        },

        {
            name = "Lowercases both names",
            func = function( state )
                local source = state.dir .. "/source.txt"
                local target = state.dir .. "/target.txt"
                file.Write( source, "Hello World" )

                local success = file.Rename( state.dir .. "/SOURCE.TXT", state.dir .. "/TARGET.TXT" )
                expect( success ).to.beTrue()

                local contents = file.Read( target, "DATA" )
                expect( contents ).to.equal( "Hello World" )
            end
        },

        {
            name = "Returns false for extensions that aren't allowed",
            func = function( state )
                local source = state.dir .. "/source.txt"
                local target = state.dir .. "/target.txt"
                file.Write( source, "Hello World" )

                local success = file.Rename( source, state.dir .. "/target.lua" )
                expect( success ).to.beFalse()

                local sourceExists = file.Exists( source, "DATA" )
                expect( sourceExists ).to.beTrue()
            end
        },

        {
            name = "Returns false when leaving the data folder",
            func = function( state )
                local source = state.dir .. "/source.txt"
                file.Write( source, "Hello World" )

                local success = file.Rename( source, "../gmod_tests_escape.txt" )
                expect( success ).to.beFalse()

                local sourceExists = file.Exists( source, "DATA" )
                expect( sourceExists ).to.beTrue()
            end
        },

        {
            name = "Errors when the original name is nil",
            func = function()
                local subject = function()
                    file.Rename( nil, "hello.txt" )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'Rename' (string expected, got nil)" )
            end
        },

        {
            name = "Errors when the new name is nil",
            func = function()
                local subject = function()
                    file.Rename( "hello.txt", nil )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'Rename' (string expected, got nil)" )
            end
        }
    }
} )
