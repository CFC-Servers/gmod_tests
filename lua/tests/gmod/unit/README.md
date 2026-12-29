This directory contains one test file for each function or method.

If a function changes something in the game, test that effect as well as the value you can read back. Keep both in that function's file for now.

For example, `CTakeDamageInfo:SetDamage( number )` should make `CTakeDamageInfo:GetDamage()` return `number`, and should also change how much damage an Entity takes.
