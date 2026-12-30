--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:GetBoneFollowers",

    beforeAll = function()
        scripted_ents.Register( { Type = "anim", Base = "base_anim" }, "gmod_tests_bone_follower_parent" )
    end,

    beforeEach = function( state )
        state.kleiner = state.addEntity( "gmod_tests_bone_follower_parent", "models/player/kleiner.mdl" )
    end,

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
                expect( state.kleiner:GetBoneFollowers() ).to.deepEqual( {} )
            end
        },

        {
            name = "Returns the entity and bone of each follower",
            func = function( state )
                state.kleiner:CreateBoneFollowers()

                local first = state.kleiner:GetBoneFollowers()[1]
                expect( first.bone ).to.equal( 0 )
                expect( first.follower ).to.beValid()
            end
        },

        {
            name = "Returns nil for an entity that isn't scripted",
            func = function( state )
                local unscripted = state.addEntity( "prop_dynamic", "models/player/kleiner.mdl" )

                local followers = unscripted:GetBoneFollowers()
                expect( followers ).to.beNil()
            end
        }
    }
} )
