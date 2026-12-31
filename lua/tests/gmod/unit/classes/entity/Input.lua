--- @type GLuaTest_TestGroup
return WithEntityTools( {
    groupName = "Entity:Input",

    beforeAll = function()
        scripted_ents.Register( {
            Type = "anim",
            Base = "base_anim",

            Initialize = function( self )
                self.inputs = {}
            end,

            AcceptInput = function( self, name, activator, caller, value )
                table.insert( self.inputs, {
                    name = name,
                    activator = activator,
                    caller = caller,
                    value = value
                } )

                return self.handlesInputs
            end
        }, "gmod_tests_input" )
    end,

    beforeEach = function( state )
        state.receiver = state.addEntity( "gmod_tests_input", "models/props_c17/oildrum001.mdl" )
        state.oilDrum = state.addEntity( "prop_physics", "models/props_c17/oildrum001.mdl" )
    end,

    cases = {
        {
            name = "Exists on the Entity metatable",
            func = function()
                local meta = FindMetaTable( "Entity" )
                expect( meta.Input ).to.beA( "function" )
            end
        },

        {
            name = "Runs the input right away and returns true",
            func = function( state )
                local handled = state.oilDrum:Input( "Alpha", nil, nil, 100 )
                expect( handled ).to.beTrue()
                expect( state.oilDrum:GetColor().a ).to.equal( 100 )
            end
        },

        {
            name = "Returns false when the entity doesn't have the input",
            func = function( state )
                local handled = state.oilDrum:Input( "NotAnInput" )
                expect( handled ).to.beFalse()
            end
        },

        {
            name = "Ignores the case of the input name",
            func = function( state )
                local handled = state.oilDrum:Input( "aLPHA", nil, nil, 100 )
                expect( handled ).to.beTrue()
                expect( state.oilDrum:GetColor().a ).to.equal( 100 )
            end
        },

        {
            name = "Passes the activator, caller and value to ENT:AcceptInput",
            func = function( state )
                local crate = state.addEntity( "prop_physics", "models/props_junk/wood_crate001a.mdl" )
                state.receiver:Input( "Custom", state.oilDrum, crate, "hello" )

                local input = state.receiver.inputs[1]
                expect( input.name ).to.equal( "Custom" )
                expect( input.activator ).to.equal( state.oilDrum )
                expect( input.caller ).to.equal( crate )
                expect( input.value ).to.equal( "hello" )
            end
        },

        {
            name = "Keeps numbers and booleans as they are",
            func = function( state )
                state.receiver:Input( "Custom", nil, nil, 1.5 )
                expect( state.receiver.inputs[1].value ).to.equal( 1.5 )

                state.receiver:Input( "Custom", nil, nil, false )
                expect( state.receiver.inputs[2].value ).to.equal( false )
            end
        },

        {
            name = "Turns vectors and entities into empty strings",
            func = function( state )
                state.receiver:Input( "Custom", nil, nil, Vector( 1, 2, 3 ) )
                expect( state.receiver.inputs[1].value ).to.equal( "" )

                state.receiver:Input( "Custom", nil, nil, state.oilDrum )
                expect( state.receiver.inputs[2].value ).to.equal( "" )
            end
        },

        {
            name = "Passes NULL entities without an activator and caller",
            func = function( state )
                state.receiver:Input( "Custom" )

                local input = state.receiver.inputs[1]
                expect( input.activator ).to.equal( NULL )
                expect( input.caller ).to.equal( NULL )
            end
        },

        {
            name = "Returns true and skips the engine's input when ENT:AcceptInput returns true",
            func = function( state )
                local alphaBefore = state.receiver:GetColor().a
                state.receiver.handlesInputs = true

                local handled = state.receiver:Input( "Alpha", nil, nil, 100 )
                expect( handled ).to.beTrue()
                expect( state.receiver:GetColor().a ).to.equal( alphaBefore )
            end
        },

        {
            name = "Skips the engine's input when GM:AcceptInput returns true",
            func = function( state )
                hook.Add( "AcceptInput", "gmod_tests", function( ent )
                    if ent == state.oilDrum then return true end
                end )

                state.oilDrum:Input( "Alpha", nil, nil, 100 )
                expect( state.oilDrum:GetColor().a ).to.equal( 255 )
            end
        },

        {
            name = "Marks the entity for deletion right away with Kill",
            func = function( state )
                state.oilDrum:Input( "Kill" )
                expect( state.oilDrum:IsMarkedForDeletion() ).to.beTrue()
            end
        },

        {
            name = "Errors when the value is passed as the second argument, like Entity:Fire takes it",
            func = function( state )
                local subject = function()
                    state.oilDrum:Input( "Alpha", "100" )
                end

                expect( subject ).to.errWith( "bad argument #2 to 'Input' (Entity expected, got string)" )
            end
        },

        {
            name = "Errors without an input name",
            func = function( state )
                local subject = function()
                    state.oilDrum:Input()
                end

                expect( subject ).to.errWith( "bad argument #1 to 'Input' (string expected, got no value)" )
            end
        }
    }
} )
