--[[
多边形工具
]]

polygon_util = {}

local msqrt = math.sqrt

function polygon_util.vec(x, y)
    return {x = x, y = y}
end

function polygon_util.dot(v1, v2)
    return v1.x*v2.x + v1.y*v2.y
end

function polygon_util.normalize(v)
    local mag = msqrt(v.x^2 + v.y^2)
    return polygon_util.vec(v.x/mag, v.y/mag)
end

function polygon_util.perp(v)
    return {x = v.y, y = -v.x}
end

function polygon_util.segment(a, b)
    local obj = {a=a, b=b, dir={x=b.x-a.x, y=b.y-a.y}}
    obj.x = obj.dir.x
    obj.y = obj.dir.y
    return obj
end

function polygon_util.polygon(vertices)
    local obj, count = {}, #vertices
    obj.vertices = vertices
    obj.edges = {}
    for i = 1, count do
        table.insert(obj.edges, polygon_util.segment(vertices[i], vertices[1 + i % count]))
    end
    return obj
end

----------------------------------------
function polygon_util.project(a, axis)
    axis = polygon_util.normalize(axis)
    local min = polygon_util.dot(a.vertices[1], axis)
    local max, proj = min
    for i, v in ipairs(a.vertices) do
        proj = polygon_util.dot(v, axis)
        if proj < min then min = proj end
        if proj > max then max = proj end
    end

    return {min, max}
end

function polygon_util.contains(n, range)
    local a, b = range[1], range[2]
    if b < a then
    	a = b
    	b = range[1]
    end
    return n >= a and n <= b
end

function polygon_util.overlap(a_, b_)
    return (polygon_util.contains(a_[1], b_) or
        	polygon_util.contains(a_[2], b_) or
        	polygon_util.contains(b_[1], a_) or
        	polygon_util.contains(b_[2], a_))
end

---------------------------------
function polygon_util.sat(a, b)
    for i, v in ipairs(a.edges) do
        local axis = polygon_util.perp(v)
        local a_, b_ = polygon_util.project(a, axis), polygon_util.project(b, axis)
        if not polygon_util.overlap(a_, b_) then
        	return false
        end
    end
    for i,v in ipairs(b.edges) do
        local axis = polygon_util.perp(v)
        local a_, b_ = polygon_util.project(a, axis), polygon_util.project(b, axis)
        if not polygon_util.overlap(a_, b_) then
        	return false
        end
    end

    return true
end