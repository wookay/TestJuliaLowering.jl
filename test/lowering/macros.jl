module test_julialowering_macros

using Test
using JuliaLowering: JuliaLowering as JL

# from julia/JuliaLowering/test/macros.jl

macro mac_called_in_do_expression(dofunc, arg)
    :($dofunc($arg))
end

@test @mac_called_in_do_expression(9) do x
    x * 10
end == 90

test_mod = @__MODULE__
if VERSION >= v"1.15-DEV"
    # julia commit 3f0f5c9f23
    @test JL.include_string(test_mod, raw"""
    @mac_called_in_do_expression(9) do x
        x * 10
    end
    """) == 90
end

end # module test_julialowering_macros
