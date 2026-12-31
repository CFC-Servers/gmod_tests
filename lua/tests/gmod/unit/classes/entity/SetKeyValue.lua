--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:SetKeyValue",

    beforeAll = function()
        scripted_ents.Register( {
            Type = "anim",
            Base = "base_anim",

            KeyValue = function( self, key, value )
                self.keyValues = self.keyValues or {}
                self.keyValues[key] = value

                return true
            end
        }, "gmod_tests_set_key_value" )

        weapons.Register( {
            Base = "weapon_base",

            KeyValue = function( self, key, value )
                self.keyValues = self.keyValues or {}
                self.keyValues[key] = value

                return true
            end
        }, "gmod_tests_set_key_value_weapon" )
    end,

    beforeEach = function( state )
        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl", { origin = "0 0 1000" } )
        state.oilDrum:GetPhysicsObject():EnableMotion( false )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.SetKeyValue ).to.beA( "function" )
            end
        },

        {
            name = "Changes the entity right away and returns nothing",
            func = function( state )
                local returnCount = select( "#", state.oilDrum:SetKeyValue( "rendercolor", "255 100 0" ) )
                expect( returnCount ).to.equal( 0 )

                local color = state.oilDrum:GetColor()
                expect( color.r ).to.equal( 255 )
                expect( color.g ).to.equal( 100 )
                expect( color.b ).to.equal( 0 )
            end
        },

        {
            name = "Ignores the case of the key and accepts numbers",
            func = function( state )
                state.oilDrum:SetKeyValue( "RenderAmt", 100 )
                expect( state.oilDrum:GetColor().a ).to.equal( 100 )
            end
        },

        {
            name = "Ignores a key that the entity doesn't have",
            func = function( state )
                local subject = function()
                    state.oilDrum:SetKeyValue( "not_a_key", "1" )
                end

                expect( subject ).to.succeed()
            end
        },

        {
            name = "Sets the missing numbers of a vector to 0",
            func = function( state )
                state.oilDrum:SetKeyValue( "origin", "10 20" )
                expect( state.oilDrum:GetPos() ).to.equal( Vector( 10, 20, 0 ) )
            end
        },

        {
            name = "Points an entity up or down with an angle of -1 or -2",
            func = function( state )
                state.oilDrum:SetKeyValue( "angle", "-1" )
                expect( state.oilDrum:GetAngles().p ).to.equal( -90 )

                state.oilDrum:SetKeyValue( "angle", "-2" )
                expect( state.oilDrum:GetAngles().p ).to.equal( 90 )
            end
        },

        {
            name = "Only moves an awake prop for a moment with origin, because its physics object stays behind",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.oilDrum:GetPhysicsObject()
                physObj:EnableMotion( true )
                physObj:EnableGravity( false )
                physObj:Wake()

                state.oilDrum:SetKeyValue( "origin", "500 0 1000" )
                expect( state.oilDrum:GetPos().x ).to.equal( 500 )
                expect( physObj:GetPos().x ).to.equal( 0 )

                WaitForTicks( 5 )
                expect( state.oilDrum:GetPos().x ).to.aboutEqual( 0, 1 )

                done()
            end
        },

        {
            name = "Moves a sleeping prop away from its physics object with origin until it wakes up",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.oilDrum:GetPhysicsObject()
                physObj:EnableMotion( true )
                physObj:EnableGravity( false )
                physObj:Sleep()

                state.oilDrum:SetKeyValue( "origin", "500 0 1000" )

                WaitForTicks( 30 )
                expect( state.oilDrum:GetPos().x ).to.equal( 500 )
                expect( physObj:GetPos().x ).to.aboutEqual( 0, 1 )

                physObj:Wake()

                WaitForTicks( 5 )
                expect( state.oilDrum:GetPos().x ).to.aboutEqual( 0, 1 )

                done()
            end
        },

        {
            name = "Only turns an awake prop for a moment with angles, because its physics object stays behind",
            async = true,
            coroutine = true,
            func = function( state )
                local physObj = state.oilDrum:GetPhysicsObject()
                physObj:EnableMotion( true )
                physObj:EnableGravity( false )
                physObj:Wake()

                state.oilDrum:SetKeyValue( "angles", "0 90 0" )
                expect( state.oilDrum:GetAngles().y ).to.aboutEqual( 90, 0.01 )
                expect( physObj:GetAngles().y ).to.aboutEqual( 0, 0.01 )

                WaitForTicks( 5 )
                expect( state.oilDrum:GetAngles().y ).to.aboutEqual( 0, 1 )

                done()
            end
        },

        {
            name = "Leaves the physics object of a prop_dynamic behind with origin, where props still land on it",
            async = true,
            coroutine = true,
            func = function( state )
                local barrel = state.addEntity( "prop_dynamic", "models/props_c17/oildrum001.mdl", { origin = "0 300 1000", solid = "6" } )
                barrel:SetKeyValue( "origin", "500 300 1000" )

                local box = MakePhysicsBox( Vector( 0, 300, 1060 ), Vector( 5, 5, 5 ), "metal" )
                table.insert( state.addedEntities, box )
                box:GetPhysicsObject():Wake()

                WaitForTicks( 60 )
                expect( barrel:GetPos().x ).to.equal( 500 )
                expect( barrel:GetPhysicsObject():GetPos().x ).to.aboutEqual( 0, 1 )
                expect( box:GetPos().z ).to.aboutEqual( 1050, 2 )

                done()
            end
        },

        {
            name = "Passes the key and the value as text to ENT:KeyValue",
            func = function( state )
                local receiver = state.addEntity( "gmod_tests_set_key_value", "models/props_c17/oildrum001.mdl" )
                receiver:SetKeyValue( "MyKey", 5 )

                expect( receiver.keyValues.MyKey ).to.equal( "5" )
            end
        },

        {
            name = "Still changes the entity when ENT:KeyValue returns true",
            func = function( state )
                local receiver = state.addEntity( "gmod_tests_set_key_value", "models/props_c17/oildrum001.mdl" )
                receiver:SetKeyValue( "renderamt", "100" )

                expect( receiver.keyValues.renderamt ).to.equal( "100" )
                expect( receiver:GetColor().a ).to.equal( 100 )
            end
        },

        {
            name = "Still changes a weapon when SWEP:KeyValue returns true",
            func = function( state )
                local weapon = state.addEntity( "gmod_tests_set_key_value_weapon" )
                weapon:SetKeyValue( "renderamt", "100" )

                expect( weapon.keyValues.renderamt ).to.equal( "100" )
                expect( weapon:GetColor().a ).to.equal( 100 )
            end
        },

        {
            name = "Does not run GM:EntityKeyValue",
            func = function( state )
                local callCount = 0
                hook.Add( "EntityKeyValue", "gmod_tests", function()
                    callCount = callCount + 1
                end )

                state.oilDrum:SetKeyValue( "renderamt", "100" )
                expect( callCount ).to.equal( 0 )
            end
        },

        {
            name = "Errors when the value is a boolean",
            func = function( state )
                local subject = function()
                    state.oilDrum:SetKeyValue( "renderamt", true )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'SetKeyValue' (string expected, got boolean)" )
            end
        },

        {
            name = "Errors when the value is a vector",
            func = function( state )
                local subject = function()
                    state.oilDrum:SetKeyValue( "origin", Vector( 1, 2, 3 ) )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'SetKeyValue' (string expected, got userdata)" )
            end
        }
    }
} )
