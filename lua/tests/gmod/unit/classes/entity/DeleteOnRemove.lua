--- @type GLuaTest_TestGroup
return WithBotTestTools( WithEntityTools( {
    groupName = "Entity:DeleteOnRemove",

    beforeEach = function( state )
        state.owner = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
        state.attachment = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.DeleteOnRemove ).to.beA( "function" )
            end
        },

        {
            name = "Removes the given entity along with this one, and returns nothing",
            async = true,
            coroutine = true,
            func = function( state )
                local returnCount = select( "#", state.owner:DeleteOnRemove( state.attachment ) )
                expect( returnCount ).to.equal( 0 )

                WaitForTicks( 2 )
                expect( state.attachment ).to.beValid()

                state.owner:Remove()

                WaitForTicks( 3 )
                expect( state.attachment ).to.beInvalid()

                done()
            end
        },

        {
            name = "Does not remove this entity when the given one is removed",
            async = true,
            coroutine = true,
            func = function( state )
                state.owner:DeleteOnRemove( state.attachment )
                state.attachment:Remove()

                WaitForTicks( 3 )
                expect( state.attachment ).to.beInvalid()
                expect( state.owner ).to.beValid()

                done()
            end
        },

        {
            name = "Does not mark the given entity for deletion until this one is gone",
            func = function( state )
                state.owner:DeleteOnRemove( state.attachment )
                state.owner:Remove()

                expect( state.owner:IsMarkedForDeletion() ).to.beTrue()
                expect( state.attachment:IsMarkedForDeletion() ).to.beFalse()
            end
        },

        {
            name = "Removes a chain of entities",
            async = true,
            coroutine = true,
            func = function( state )
                local last = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
                state.owner:DeleteOnRemove( state.attachment )
                state.attachment:DeleteOnRemove( last )

                state.owner:Remove()

                WaitForTicks( 5 )
                expect( last ).to.beInvalid()

                done()
            end
        },

        {
            name = "Works for two entities that remove each other",
            async = true,
            coroutine = true,
            func = function( state )
                state.owner:DeleteOnRemove( state.attachment )
                state.attachment:DeleteOnRemove( state.owner )

                state.attachment:Remove()

                WaitForTicks( 5 )
                expect( state.owner ).to.beInvalid()
                expect( state.attachment ).to.beInvalid()

                done()
            end
        },

        {
            name = "Does not remove players",
            async = true,
            coroutine = true,
            func = function( state )
                local bot = state.addBot()
                state.owner:DeleteOnRemove( bot )
                state.owner:Remove()

                WaitForTicks( 5 )
                expect( state.owner ).to.beInvalid()
                expect( bot ).to.beValid()

                done()
            end
        },

        {
            name = "Errors when given a NULL entity",
            func = function( state )
                local subject = function()
                    state.owner:DeleteOnRemove( NULL )
                end

                expect( subject ).to.errWith( "Tried to use a NULL entity!" )
            end
        }
    }
} ) )
