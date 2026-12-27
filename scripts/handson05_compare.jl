
using Plots

# Fuel consumption over the full WLTC
vehicles = ["Conventional H0", "Operating line", "P2 hybrid"]

raw_fuel = [raw_H0, raw_line, raw_hybrid]
corrected_fuel = [fuel_H0, fuel_line, fuel_hybrid]

# Fuel saving relative to the conventional vehicle
saving = 100 .* (1 .- corrected_fuel ./ fuel_H0)

soc_change = 100 * (soc_end - soc_start)

for i in eachindex(vehicles)
    println(vehicles[i])
    println("  Raw fuel: ", round(raw_fuel[i], digits=3), " L/100 km")
    println("  Corrected fuel: ", round(corrected_fuel[i], digits=3), " L/100 km")
    println("  Fuel saving: ", round(saving[i], digits=2), " %")
end

println("\nBattery charge change: ", round(soc_change, digits=2), " pp")

# Compare corrected fuel consumption
p = bar(
    vehicles,
    corrected_fuel,
    color=[:steelblue, :orange, :seagreen],
    ylabel="Fuel consumption [L/100 km]",
    title="WLTC powertrain comparison",
    legend=false,
    ylims=(0, 1.2 * maximum(corrected_fuel)),
    size=(900, 500)
)

for i in eachindex(vehicles)
    annotate!(
        p,
        i,
        corrected_fuel[i] + 0.15,
        text(round(corrected_fuel[i], digits=3), 10)
    )
end

display(p)
