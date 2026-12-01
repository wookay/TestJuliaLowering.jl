using Jive
@If VERSION >= v"1.14.0-DEV.1303" module test_juliasyntax_expr

using Test
using JuliaSyntax: JuliaSyntax as JS
using .JS: SyntaxNode, parsestmt

# from julia/JuliaSyntax/test/expr.jl

n13 = parsestmt(SyntaxNode, "module A end"; version=v"1.13")
n14 = parsestmt(SyntaxNode, "module A end"; version=v"1.14")

@test n13.children[1].data.val === :A
@test n14.children[2].data.val === nothing

ex = Base.parse_input_line("using Jive", mod = Main)
@test ex isa Expr
@test ex.head === :toplevel

end # module test_juliasyntax_expr
