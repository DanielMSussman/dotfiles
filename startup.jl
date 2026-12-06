ENV["EDITOR"] = "nvim"
if isinteractive()

    using Pkg
    if isfile("Project.toml")
        Pkg.activate(".")
    end

    push!(LOAD_PATH, "@dev") #clearly, I've made the shared env and added these packages
    using Revise
    using BenchmarkTools
end
