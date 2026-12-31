using JET
using Test
using WeakDepHelpers

@testset "JET checks" begin
    rep = JET.report_package(WeakDepHelpers; target_modules=(WeakDepHelpers,))
    println(rep)
    @test isempty(JET.get_reports(rep))
end
