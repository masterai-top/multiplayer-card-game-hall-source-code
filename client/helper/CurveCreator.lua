-- @Author: ZhuL
-- @Date:   2016-10-20 16:44:33
-- @Last Modified by:   WangZh
-- @Last Modified time: 2016-10-22 15:37:58
-- 曲线生成工具

local M = class("CurveCreator")

local CurveType = {
    PARABOLA = 1,
}
cc.exports.CurveType = CurveType

-- 默认重力加速度
local GRAVITY = -640

function M:ctor()
    self._type = nil
end

-- @args : {
--      startP : 起始点坐标
--      endP : 终点坐标

--      duration : 运行时长
--      veloX : 横向速度
--      veloY : 纵向速度
--      gravity : 重力加速度
-- }
-- @return : {
--      a :
--      b :
--      c :
-- }
-- y = a*(x^2) + b*x + c
function M:parabola(args)
    args.gravity = args.gravity or GRAVITY
    local g = args.gravity

    -- 抛物线三个因数
    local a = g / 2
    local b = 0
    local c = 0
    local x1 = args.startP.x
    local y1 = args.startP.y
    if not args.endP then
        local t = args.duration
        local endX = t*args.veloX + x1
        local endY = (g/2)*t^2 + args.veloY*t + y1
        args.endP = cc.p(endX , endY)
    end
    local x2 = args.endP.x
    local y2 = args.endP.y
    b = (y2^2 - y1^2 - a*(x2^2 - x1^2)) / (x2 - x1)
    c = y1 - a*(x1^2) - b*x
    local ret = {
        a = a,
        b = b,
        c = c
    }
    return ret
end

return M