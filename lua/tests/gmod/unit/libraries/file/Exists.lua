return WithFileTestTools( {
    groupName = "file.Exists",

    cases = {
        {
            name = "Exists on the file table",
            func = function()
                expect( file.Exists ).to.beA( "function" )
            end
        },

        {
            name = "Returns true for files and directories",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                local fileExists = file.Exists( path, "DATA" )
                expect( fileExists ).to.beTrue()

                local dirExists = file.Exists( state.dir, "DATA" )
                expect( dirExists ).to.beTrue()
            end
        },

        {
            name = "Returns true for an empty file",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "" )

                local exists = file.Exists( path, "DATA" )
                expect( exists ).to.beTrue()
            end
        },

        {
            name = "Returns false for a missing file",
            func = function( state )
                local exists = file.Exists( state.dir .. "/missing.txt", "DATA" )
                expect( exists ).to.beFalse()
            end
        },

        {
            name = "Doesn't support wildcards",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                local exists = file.Exists( state.dir .. "/*.txt", "DATA" )
                expect( exists ).to.beFalse()
            end
        },

        {
            name = "Finds files and directories in LUA",
            func = function()
                local luaFile = file.Exists( "includes/init.lua", "LUA" )
                expect( luaFile ).to.beTrue()

                local luaDir = file.Exists( "autorun", "LUA" )
                expect( luaDir ).to.beTrue()
            end
        },

        {
            name = "Finds mounted game content",
            func = function()
                local model = file.Exists( "models/props_c17/oildrum001.mdl", "GAME" )
                expect( model ).to.beTrue()

                local modelDir = file.Exists( "models/props_c17", "GAME" )
                expect( modelDir ).to.beTrue()
            end
        },

        {
            name = "Returns false when the search path is unknown",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )

                local exists = file.Exists( path, "NOT_A_PATH" )
                expect( exists ).to.beFalse()
            end
        },

        {
            name = "Returns false when leaving the search path",
            func = function()
                local exists = file.Exists( "../garrysmod.ver", "DATA" )
                expect( exists ).to.beFalse()
            end
        },

        {
            name = "Errors when the file name is nil",
            func = function()
                local subject = function()
                    file.Exists( nil, "DATA" )
                end

                expect( subject ).to.errWith( "bad argument #1 to 'Exists' (string expected, got nil)" )
            end
        },

        {
            name = "Errors when the search path is nil",
            func = function()
                local subject = function()
                    file.Exists( "hello.txt", nil )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'Exists' (string expected, got nil)" )
            end
        }
    }
} )
