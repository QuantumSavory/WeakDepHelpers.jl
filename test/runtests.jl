using ParallelTestRunner
using Pkg

args = isempty(ARGS) ? ["general"] : ARGS
if any(startswith("jet"), args)
    length(args) == 1 || error("Run JET separately with Pkg.test(; test_args=[\"jet\"])")
    project = joinpath(@__DIR__, "projects", "jet")
    @info "Routing to direct JET test execution." args project
    Pkg.activate(project)
    Pkg.instantiate()
    include("jet_tests.jl")
else
    @info "Routing to ParallelTestRunner." args
    testsuite = find_tests(@__DIR__)
    filter!(testsuite) do (name, _)
        startswith(name, "general/") && endswith(name, "_tests")
    end

    Pkg.precompile()
    using WeakDepHelpers
    runtests(WeakDepHelpers, args; testsuite)
end
