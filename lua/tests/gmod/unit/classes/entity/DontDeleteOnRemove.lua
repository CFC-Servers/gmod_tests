--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:DontDeleteOnRemove",

    beforeEach = function( state )
        state.owner = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
        state.attachment = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl" )
        state.owner:DeleteOnRemove( state.attachment )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.DontDeleteOnRemove ).to.beA( "function" )
            end
        },

        {
            name = "Keeps the given entity but still removes the others, and returns nothing",
            async = true,
            coroutine = true,
            func = function( state )
                local other = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
                state.owner:DeleteOnRemove( other )

                local returnCount = select( "#", state.owner:DontDeleteOnRemove( state.attachment ) )
                expect( returnCount ).to.equal( 0 )

                state.owner:Remove()

                WaitForTicks( 3 )
                expect( state.attachment ).to.beValid()
                expect( other ).to.beInvalid()

                done()
            end
        },

        {
            name = "Still works after Remove was called in the same tick",
            async = true,
            coroutine = true,
            func = function( state )
                state.owner:Remove()
                state.owner:DontDeleteOnRemove( state.attachment )

                WaitForTicks( 3 )
                expect( state.owner ).to.beInvalid()
                expect( state.attachment ).to.beValid()

                done()
            end
        },

        {
            name = "Still removes an entity that was added twice in a row",
            async = true,
            coroutine = true,
            func = function( state )
                state.owner:DeleteOnRemove( state.attachment )
                state.owner:DontDeleteOnRemove( state.attachment )
                state.owner:Remove()

                WaitForTicks( 3 )
                expect( state.attachment ).to.beInvalid()

                done()
            end
        },

        {
            name = "Only keeps an entity that was added four times in a row after three calls",
            async = true,
            coroutine = true,
            func = function( state )
                for _ = 1, 3 do
                    state.owner:DeleteOnRemove( state.attachment )
                end

                local owner = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
                local removed = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
                for _ = 1, 4 do
                    owner:DeleteOnRemove( removed )
                end

                for _ = 1, 3 do
                    state.owner:DontDeleteOnRemove( state.attachment )
                end

                for _ = 1, 2 do
                    owner:DontDeleteOnRemove( removed )
                end

                state.owner:Remove()
                owner:Remove()

                WaitForTicks( 3 )
                expect( state.attachment ).to.beValid()
                expect( removed ).to.beInvalid()

                done()
            end
        },

        {
            name = "Keeps an entity that was added twice with another one in between",
            async = true,
            coroutine = true,
            func = function( state )
                local other = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
                state.owner:DeleteOnRemove( other )
                state.owner:DeleteOnRemove( state.attachment )

                state.owner:DontDeleteOnRemove( state.attachment )
                state.owner:Remove()

                WaitForTicks( 3 )
                expect( state.attachment ).to.beValid()
                expect( other ).to.beInvalid()

                done()
            end
        },

        {
            name = "Does nothing for an entity that was never given to DeleteOnRemove",
            async = true,
            coroutine = true,
            func = function( state )
                local other = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
                state.owner:DontDeleteOnRemove( other )
                state.owner:Remove()

                WaitForTicks( 3 )
                expect( state.attachment ).to.beInvalid()
                expect( other ).to.beValid()

                done()
            end
        },

        {
            name = "Errors without an entity",
            func = function( state )
                local subject = function()
                    state.owner:DontDeleteOnRemove()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'DontDeleteOnRemove' (Entity expected, got no value)" )
            end
        }
    }
} )
