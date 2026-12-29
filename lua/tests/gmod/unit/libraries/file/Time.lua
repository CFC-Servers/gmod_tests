return WithFileTestTools( {
    groupName = "file.Time",

    cases = {
        {
            name = "Exists on the file table",
            func = function()
                expect( file.Time ).to.beA( "function" )
            end
        },

        {
            name = "Returns when the file was written as a Unix timestamp",
            func = function( state )
                local path = state.dir .. "/hello.txt"
                local before = os.time() - 1
                file.Write( path, "Hello World" )
                local after = os.time() + 1

                local modified = file.Time( path, "DATA" )
                expect( modified ).to.beBetween( before, after )
            end
        },

        {
            name = "Returns when the directory was modified",
            func = function( state )
                local modified = file.Time( state.dir, "DATA" )
                expect( modified ).to.beBetween( os.time() - 5, os.time() + 1 )
            end
        },

        {
            name = "Increases when the file is written again",
            async = true,
            timeout = 3,
            func = function( state )
                local path = state.dir .. "/hello.txt"
                file.Write( path, "Hello World" )
                local before = file.Time( path, "DATA" )

                timer.Simple( 1.2, function()
                    file.Write( path, "Hello again" )

                    local after = file.Time( path, "DATA" )
                    expect( after ).to.beGreaterThan( before )

                    done()
                end )
            end
        },

        {
            name = "Returns 0 for a missing file",
            func = function( state )
                local modified = file.Time( state.dir .. "/missing.txt", "DATA" )
                expect( modified ).to.equal( 0 )
            end
        },

        {
            name = "Returns 0 for content inside a VPK",
            func = function()
                local modified = file.Time( "models/props_c17/oildrum001.mdl", "GAME" )
                expect( modified ).to.equal( 0 )
            end
        },

        {
            name = "Errors when the search path is nil",
            func = function()
                local subject = function()
                    file.Time( "hello.txt", nil )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'Time' (string expected, got nil)" )
            end
        }
    }
} )
