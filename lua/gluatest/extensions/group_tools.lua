AddCSLuaFile()

--- Runs `setup` before and `teardown` after each test, around the group's own `beforeEach` and `afterEach`
--- @param testGroup table The test group to modify
--- @param setup fun( state: table ): nil Runs before the group's own `beforeEach`
--- @param teardown fun( state: table ): nil Runs after the group's own `afterEach`
--- @return table testGroup The modified test group
WrapTestGroup = function( testGroup, setup, teardown )
    local groupBeforeEach = testGroup.beforeEach
    local groupAfterEach = testGroup.afterEach

    testGroup.beforeEach = function( state )
        -- GLuaTest only cleans up hooks, timers and stubs that are made from the test's environment
        local testEnv = getfenv( 1 )

        setfenv( setup, testEnv )
        setup( state )

        if groupBeforeEach then
            setfenv( groupBeforeEach, testEnv )
            groupBeforeEach( state )
        end
    end

    testGroup.afterEach = function( state )
        if not groupAfterEach then
            teardown( state )
            return
        end

        local callbackSucceeded, callbackError = pcall( groupAfterEach, state )
        local teardownSucceeded, teardownError = pcall( teardown, state )

        if not callbackSucceeded and not teardownSucceeded then
            error( tostring( callbackError ) .. "\nHelper teardown failed: " .. tostring( teardownError ), 0 )
        end

        if not callbackSucceeded then error( callbackError, 0 ) end
        if not teardownSucceeded then error( teardownError, 0 ) end
    end

    return testGroup
end
