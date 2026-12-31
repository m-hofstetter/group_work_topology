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

function show_slices(room::Room, times=0:period(room)-1)
    columns = min(length(times), 6)
    rows = cld(length(times), 6)
    border = [(0, 0), (room.a, 0), (room.a, room.b), (0, room.b)]
    unit_corners = [(-1, -1), (1, -1), (1, 1), (-1, 1)]
    plt = plot(size=(200columns, 400rows), axis=false, grid=false, legend=false)
    for (n, t) in enumerate(times)
        row, column = divrem(n - 1, 6)
        left = 0.7room.a * column
        bottom = -1.1 * (room.b + 0.5room.a) * row
        project(x, y) = (left + 0.5x, bottom + y - 0.5x)
        plot!(plt, [project(x, y) for (x, y) in border], seriestype=:shape, fillalpha=0)
        annotate!(plt, project(room.a / 2, room.b + room.a / 4)..., "$t")
        for (k, s) in enumerate(room.sensors)
            corners = [sensor_position(s, t) .+ c for c in unit_corners]
            square = [project(clamp(x, 0, room.a), clamp(y, 0, room.b)) for (x, y) in corners]
            plot!(plt, square, seriestype=:shape, color=k, fillalpha=0.5)
        end
    end
    return plt
end
