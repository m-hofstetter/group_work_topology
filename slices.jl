function sensor_position(s::Sensor, t)
    (; from, to) = s.rail
    len = raillength(s.rail)
    start = s.dir == 1 ? s.offset : 2len - s.offset
    phase = mod(start + t, 2len)
    offset = min(phase, 2len - phase)
    return from .+ offset .* sign.(to .- from)
end

function slice(room::Room, t)
    covered = falses(room.a, room.b)
    for s in room.sensors
        x, y = sensor_position(s, t)
        columns = max(x, 1):min(x + 1, room.a)
        rows = max(y, 1):min(y + 1, room.b)
        covered[columns, rows] .= true
    end
    return covered
end

slices(room::Room) = stack(slice(room, t) for t in 0:period(room)-1)
