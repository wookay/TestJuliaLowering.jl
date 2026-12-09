using Jive
@If VERSION >= v"1.15.0-DEV.1140" module test_juliasyntax_operator_queries
# julia commit 3f91f07590

using Test
using JuliaSyntax: JuliaSyntax as JS

JS.OperatorInfo

Meta.isoperator
@test Meta.isoperator(:+)

Base.operator_precedence
@test Base.operator_precedence(:+) == 11
@test Base.operator_precedence(:*) == 12

@test JS.operator_info(:+) == JS.OperatorInfo(true, true, true, false, 11)

# from julia/JuliaSyntax/src/integration/operator_queries.jl
#=
struct OperatorInfo
    isop::Bool
    unary::Bool
    unary_binary::Bool
    syntactic::Bool
    prec::Cint
end
=#

end # module test_juliasyntax_operator_queries
