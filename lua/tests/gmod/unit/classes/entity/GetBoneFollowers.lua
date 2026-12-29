--- @type GLuaTest_TestGroup
return WithBoneFollowerEntity( {
    groupName = "Entity:GetBoneFollowers",

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.GetBoneFollowers ).to.beA( "function" )
            end
        },

        {
            name = "Returns an empty table before any are created",
            func = function( state )
                expect( state.ent:GetBoneFollowers() ).to.deepEqual( {} )
            end
        },

        {
            name = "Returns the entity and bone of each follower",
            func = function( state )
                state.ent:CreateBoneFollowers()

                local first = state.ent:GetBoneFollowers()[1]
                expect( first.bone ).to.equal( 0 )
                expect( first.follower ).to.beValid()
            end
        },

        {
            name = "Returns nil for an entity that isn't scripted",
            func = function( state )
                state.prop = MakeTestEntity( "prop_dynamic", "models/player/kleiner.mdl", true )

                local followers = state.prop:GetBoneFollowers()
                expect( followers ).to.beNil()
            end,

            cleanup = function( state )
                SafeRemoveEntity( state.prop )
            end
        }
    }
} )
