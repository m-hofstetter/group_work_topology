const Point = NTuple{2,Int}

struct Rail
    from::Point
    to::Point
    function Rail(from, to)
        dx, dy = to .- from
        (dx == 0) != (dy == 0) || error("a rail must be horizontal or vertical, with length ≥ 1")
        new(from, to)
    end
end

struct Sensor
    rail::Rail
    offset::Int
    dir::Int
    function Sensor(rail, offset, dir)
        0 <= offset <= raillength(rail) || error("the sensor is not on its rail")
        dir in (-1, 1) || error("dir must be +1 or -1")
        new(rail, offset, dir)
    end
end

struct Room
    a::Int
    b::Int
    sensors::Vector{Sensor}
end

struct Cell
    x::Int
    y::Int
    t::Int
end

struct CubicalComplex
    cells::NTuple{4,Vector{Cell}}
    p::Int
end

raillength(r::Rail) = sum(abs.(r.to .- r.from))
period(room::Room) = 2 * lcm([raillength(s.rail) for s in room.sensors])
dim(c::Cell) = isodd(c.x) + isodd(c.y) + isodd(c.t)

figure2 = Room(8, 8, [
    Sensor(Rail((1, 2), (1, 7)), 5, -1),
    Sensor(Rail((2, 7), (7, 7)), 4, +1),
    Sensor(Rail((3, 3), (3, 5)), 0, +1),
    Sensor(Rail((5, 3), (5, 5)), 1, -1),
    Sensor(Rail((7, 1), (7, 5)), 2, -1),
    Sensor(Rail((1, 1), (5, 1)), 3, -1),
])
