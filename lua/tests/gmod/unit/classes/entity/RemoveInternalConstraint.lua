--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:RemoveInternalConstraint",

    beforeEach = function( state )
        state.ragdoll = state.addEntity( "prop_ragdoll", "models/player/kleiner.mdl", { origin = "0 0 1000" } )
        state.ragdoll:GetPhysicsObjectNum( 0 ):EnableMotion( false )

        -- The other parts of a ragdoll hang from the first one while it's frozen
        state.countDetachedParts = function()
            local pelvisPos = state.ragdoll:GetPhysicsObjectNum( 0 ):GetPos()
            local detached = 0

            for i = 1, state.ragdoll:GetPhysicsObjectCount() - 1 do
                local distance = state.ragdoll:GetPhysicsObjectNum( i ):GetPos():Distance( pelvisPos )
                if distance > 100 then detached = detached + 1 end
            end

            return detached
        end

        for i = 1, state.ragdoll:GetPhysicsObjectCount() - 1 do
            state.ragdoll:GetPhysicsObjectNum( i ):Wake()
        end
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.RemoveInternalConstraint ).to.beA( "function" )
            end
        },

        {
            name = "Returns nothing",
            func = function( state )
                local returnCount = select( "#", state.ragdoll:RemoveInternalConstraint() )
                expect( returnCount ).to.equal( 0 )
            end
        },

        {
            name = "Detaches every part of a ragdoll without a number",
            async = true,
            coroutine = true,
            func = function( state )
                state.ragdoll:RemoveInternalConstraint()

                WaitForTicks( 60 )
                expect( state.countDetachedParts() ).to.equal( 14 )

                done()
            end
        },

        {
            name = "Detaches every part for any number below 0",
            async = true,
            coroutine = true,
            func = function( state )
                state.ragdoll:RemoveInternalConstraint( -5 )

                WaitForTicks( 60 )
                expect( state.countDetachedParts() ).to.equal( 14 )

                done()
            end
        },

        {
            name = "Keeps the ragdoll in one piece when it isn't called",
            async = true,
            coroutine = true,
            func = function( state )
                WaitForTicks( 60 )
                expect( state.countDetachedParts() ).to.equal( 0 )

                done()
            end
        },

        {
            name = "Detaches the part with the given physics object number",
            async = true,
            coroutine = true,
            func = function( state )
                local headBone = state.ragdoll:LookupBone( "ValveBiped.Bip01_Head1" )
                local headPhysNum = state.ragdoll:TranslateBoneToPhysBone( headBone )

                state.ragdoll:RemoveInternalConstraint( headPhysNum )

                WaitForTicks( 60 )

                local headPhys = state.ragdoll:GetPhysicsObjectNum( headPhysNum )
                expect( headPhys:GetPos().z ).to.beLessThan( 900 )
                expect( state.countDetachedParts() ).to.equal( 1 )

                done()
            end
        },

        {
            name = "Keeps the parts below the detached one attached to it",
            async = true,
            coroutine = true,
            func = function( state )
                local armBone = state.ragdoll:LookupBone( "ValveBiped.Bip01_R_UpperArm" )
                local armPhysNum = state.ragdoll:TranslateBoneToPhysBone( armBone )
                local handBone = state.ragdoll:LookupBone( "ValveBiped.Bip01_R_Hand" )
                local handPhysNum = state.ragdoll:TranslateBoneToPhysBone( handBone )

                state.ragdoll:RemoveInternalConstraint( armPhysNum )

                WaitForTicks( 60 )
                expect( state.countDetachedParts() ).to.equal( 3 )

                local armPos = state.ragdoll:GetPhysicsObjectNum( armPhysNum ):GetPos()
                local handPos = state.ragdoll:GetPhysicsObjectNum( handPhysNum ):GetPos()
                expect( handPos:Distance( armPos ) ).to.beLessThan( 40 )

                done()
            end
        },

        {
            name = "Detaches nothing for 0, because the first part has no parent",
            async = true,
            coroutine = true,
            func = function( state )
                state.ragdoll:RemoveInternalConstraint( 0 )

                WaitForTicks( 60 )
                expect( state.countDetachedParts() ).to.equal( 0 )

                done()
            end
        },

        {
            name = "Detaches nothing for a number past the last part",
            async = true,
            coroutine = true,
            func = function( state )
                state.ragdoll:RemoveInternalConstraint( 15 )

                WaitForTicks( 60 )
                expect( state.countDetachedParts() ).to.equal( 0 )

                done()
            end
        },

        {
            name = "Does nothing to a prop",
            func = function( state )
                local oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
                oilDrum:RemoveInternalConstraint()

                expect( oilDrum:GetPhysicsObject() ).to.beValid()
            end
        }
    }
} )
