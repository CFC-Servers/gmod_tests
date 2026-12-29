return WithFileTestTools( {
    groupName = "file.IsDir",

    cases = {
        {
            name = "Exists on the file table",
            func = function()
                expect( file.IsDir ).to.beA( "function" )
            end
        },

        {
            name = "Returns true for a directory",
            func = function( state )
                local isDir = file.IsDir( state.dir, "DATA" )
                expect( isDir ).to.beTrue()

                local trailingSlash = file.IsDir( state.dir .. "/", "DATA" )
                expect( trailingSlash ).to.beTrue()
            end
        },

        {
            name = "Returns false for a file",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                local isDir = file.IsDir( path, "DATA" )
                expect( isDir ).to.beFalse()
            end
        },

        {
            name = "Returns true for a directory named like a file",
            func = function( state )
                local path = state.dir .. "/folder.txt"
                file.CreateDir( path )

                local isDir = file.IsDir( path, "DATA" )
                expect( isDir ).to.beTrue()
            end
        },

        {
            name = "Returns false when nothing exists at the path",
            func = function( state )
                local isDir = file.IsDir( state.dir .. "/missing", "DATA" )
                expect( isDir ).to.beFalse()
            end
        },

        {
            name = "Tells files and directories apart in LUA",
            func = function()
                local luaDir = file.IsDir( "autorun", "LUA" )
                expect( luaDir ).to.beTrue()

                local luaFile = file.IsDir( "includes/init.lua", "LUA" )
                expect( luaFile ).to.beFalse()
            end
        },

        {
            name = "Tells files and directories apart in mounted game content",
            func = function()
                local modelDir = file.IsDir( "models/props_c17", "GAME" )
                expect( modelDir ).to.beTrue()

                local model = file.IsDir( "models/props_c17/oildrum001.mdl", "GAME" )
                expect( model ).to.beFalse()
            end
        },

        {
            name = "Returns false when the search path is unknown",
            func = function( state )
                local isDir = file.IsDir( state.dir, "NOT_A_PATH" )
                expect( isDir ).to.beFalse()
            end
        },

        {
            name = "Errors when the search path is nil",
            func = function()
                local subject = function()
                    file.IsDir( "hello", nil )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'IsDir' (string expected, got nil)" )
            end
        }
    }
} )
