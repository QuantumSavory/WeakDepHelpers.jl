using ParallelTestRunner
using Pkg

args = isempty(ARGS) ? ["general"] : ARGS
@info "Routing to ParallelTestRunner." args
testsuite = find_tests(@__DIR__)
filter!(testsuite) do (name, _)
    startswith(name, "general/") && endswith(name, "_tests")
end

Pkg.precompile()
using WeakDepHelpers
runtests(WeakDepHelpers, args; testsuite)
