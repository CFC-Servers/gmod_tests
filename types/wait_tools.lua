--- @meta

--- Halts a test's execution until player.GetCount() returns 0
--- (Must be run in a coroutine=true test case)
function WaitForEmptyServer() end

--- Halts a test's execution for the given number of ticks
--- (Must be run in a coroutine=true test case)
--- @param ticks number
function WaitForTicks( ticks ) end
