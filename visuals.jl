using Plots

function show_room(room::Room)
    plt = plot(xlims=(0, room.a), ylims=(0, room.b), aspect_ratio=:equal, legend=false)
    for s in room.sensors
        (; from, to) = s.rail
        unit = sign.(to .- from)
        next = s.offset + s.dir
        if !(0 <= next <= raillength(s.rail))
            next = s.offset - s.dir
        end
        position = from .+ s.offset .* unit
        plot!(plt, [from, to])
        plot!(plt, [position, from .+ next .* unit], arrow=true)
        scatter!(plt, [position])
        corners = [(-1, -1), (1, -1), (1, 1), (-1, 1)]
        plot!(plt, [position .+ c for c in corners], seriestype=:shape, fillalpha=0.3)
    end
    return plt
end
