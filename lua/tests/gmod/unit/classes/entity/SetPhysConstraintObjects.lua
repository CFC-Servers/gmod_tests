--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:SetPhysConstraintObjects",

    beforeEach = function( state )
        state.anchor = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
        state.anchor:GetPhysicsObject():EnableMotion( false )

        state.weight = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "100 0 1000" } )
        state.weight:GetPhysicsObject():Wake()

        state.weld = ents.Create( "phys_constraint" )
        table.insert( state.addedEntities, state.weld )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.SetPhysConstraintObjects ).to.beA( "function" )
            end
        },

        {
            name = "Returns nothing",
            func = function( state )
                local anchorPhys = state.anchor:GetPhysicsObject()
                local weightPhys = state.weight:GetPhysicsObject()

                local returnCount = select( "#", state.weld:SetPhysConstraintObjects( anchorPhys, weightPhys ) )
                expect( returnCount ).to.equal( 0 )
            end
        },

        {
            name = "Sets the entities once the constraint is spawned and activated",
            func = function( state )
                state.weld:SetPhysConstraintObjects( state.anchor:GetPhysicsObject(), state.weight:GetPhysicsObject() )
                state.weld:Spawn()
                state.weld:Activate()

                local first, second = state.weld:GetConstrainedEntities()
                expect( first ).to.equal( state.anchor )
                expect( second ).to.equal( state.weight )
            end
        },

        {
            name = "Holds a prop in place until the constraint is removed",
            async = true,
            coroutine = true,
            func = function( state )
                state.weld:SetPhysConstraintObjects( state.anchor:GetPhysicsObject(), state.weight:GetPhysicsObject() )
                state.weld:Spawn()
                state.weld:Activate()

                WaitForTicks( 30 )
                expect( state.weight:GetPos().z ).to.aboutEqual( 1000, 5 )

                state.weld:Remove()
                state.weight:GetPhysicsObject():Wake()

                WaitForTicks( 30 )
                expect( state.weight:GetPos().z ).to.beLessThan( 980 )

                done()
            end
        },

        {
            name = "Can attach a prop to the world",
            async = true,
            coroutine = true,
            func = function( state )
                state.weld:SetPhysConstraintObjects( game.GetWorld():GetPhysicsObject(), state.weight:GetPhysicsObject() )
                state.weld:Spawn()
                state.weld:Activate()

                WaitForTicks( 30 )
                expect( state.weight:GetPos().z ).to.aboutEqual( 1000, 5 )

                done()
            end
        },

        {
            name = "Still works between Spawn and Activate",
            async = true,
            coroutine = true,
            func = function( state )
                state.weld:Spawn()
                state.weld:SetPhysConstraintObjects( state.anchor:GetPhysicsObject(), state.weight:GetPhysicsObject() )
                state.weld:Activate()

                WaitForTicks( 30 )
                expect( state.weight:GetPos().z ).to.aboutEqual( 1000, 5 )

                done()
            end
        },

        {
            name = "Does not hold anything when it's called after Spawn and Activate",
            async = true,
            coroutine = true,
            func = function( state )
                state.weld:Spawn()
                state.weld:Activate()
                state.weld:SetPhysConstraintObjects( state.anchor:GetPhysicsObject(), state.weight:GetPhysicsObject() )

                WaitForTicks( 30 )
                expect( state.weight:GetPos().z ).to.beLessThan( 980 )

                done()
            end
        },

        {
            name = "Is too late after Activate, because that removes a constraint without physics objects",
            async = true,
            coroutine = true,
            func = function( state )
                state.weld:Spawn()
                expect( state.weld:IsMarkedForDeletion() ).to.beFalse()

                state.weld:Activate()
                expect( state.weld:IsMarkedForDeletion() ).to.beTrue()

                WaitForTicks( 2 )
                expect( state.weld ).to.beInvalid()

                local subject = function()
                    state.weld:SetPhysConstraintObjects( state.anchor:GetPhysicsObject(), state.weight:GetPhysicsObject() )
                end

                expect( subject ).to.errWith( "Tried to use a NULL entity!" )

                done()
            end
        },

        {
            name = "Does nothing on an entity that isn't a constraint",
            func = function( state )
                local anchorPhys = state.anchor:GetPhysicsObject()
                local weightPhys = state.weight:GetPhysicsObject()

                local subject = function()
                    state.anchor:SetPhysConstraintObjects( anchorPhys, weightPhys )
                end

                expect( subject ).to.succeed()
            end
        },

        {
            name = "Errors without a second physics object",
            func = function( state )
                local subject = function()
                    state.weld:SetPhysConstraintObjects( state.anchor:GetPhysicsObject() )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'SetPhysConstraintObjects' (PhysObj expected, got no value)" )
            end
        }
    }
} )
