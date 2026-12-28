-- @Author: ZhuL
-- @Date:   2016-10-12 16:30:57
-- @Last Modified by:   ZhuL
-- @Last Modified time: 2016-12-15 22:18:17
-- 用于构建移动物体数学模型的类，例如跑马灯，转盘等各种物体的运动
-- 用于处理变速运动
-- 构建V-T图（速度与时间的关系图）速度单位为N个单位/s

local M = class("VeloTimeModel")

-- V-T图的顶点列表元素样例，每个类的V-T图顶点列表由策划配置
-- local vertList = {
--     {
--         velo = 2,        速度V(每秒N个Step)
--         time = 0,        当前点时间
--         step = 0,        当前时间点的总Step
--         deltaTime = 0,   上个时间点到这个时间点变化的时间，如果为"unkown"，表示可变
--         deltaStep = 0    上个时间点到这个时间点变化的Step
--     },
--     {
--         velo = 2,
--         deltaTime = 1.5,
--     },
--     {
--         velo = 50,
--         deltaTime = 1,
--     },
--     {
--         velo = 50,
--         deltaTime = "unkown",
--     },
--     {
--         velo = 4,
--         deltaTime = 1.5,
--     },
--     {
--         velo = 2,
--         deltaTime = 1,
--     },
--     {
--         velo = 2,
--         deltaTime = 1,
--     }
-- }


function M:ctor()
    -- 顶点列表
    self.vertList = nil

    -- 物体移动持续的总时间
    self.duration = nil

    self._curTime = 0

    self._preTime = 0
end

-- 获取两个顶点时间变化的路程
function M:_getDeltaStep(vertFrom , vertTo)
    return (vertFrom.velo + vertTo.velo) * vertTo.deltaTime / 2
end

-- @vertList:V-T图顶点坐标列表
-- @duration:物体运动持续的总时间
function M:init(vertList , duration)
    self.vertList = vertList
    self.duration = duration
end

-- 把list中的所有元素缺少的三个字段补全(每个顶点至少有velo与deltaTime信息)
function M:initVertList()
    local vertList = self.vertList

    for i = 2 , #vertList do
        local preVert = vertList[i -1]
        local curVert = vertList[i]

        curVert.time = preVert.time + curVert.deltaTime
        curVert.deltaStep = self:_getDeltaStep(preVert , curVert)
        curVert.step = preVert.step + curVert.deltaStep
    end
    dump(vertList)
end

-- 获取两个时间点之间的平均速度
-- @from : 起始顶点
-- @to : 停止顶点
function M:getAverageVelo(from , to)
    local vertList = self.vertList
    if to - from == 1 then
        return (vertList[from].velo + vertList[to].velo) / 2
    end
    local deltaStep = vertList[to].step - vertList[from].step
    local deltaTime = vertList[to].time - vertList[from].time
    return deltaStep / deltaTime
end

function M:setVertList(vertList)
    self.vertList = vertList
end

function M:getVertList()
    return self.vertList
end

-- @return : 所有固定时间段内的路程之和
function M:getConstStep()
    if not self.vertList then
        return
    end
    local ret = 0
    for i = 2 , #self.vertList do
        local preVert = self.vertList[i - 1]
        local curVert = self.vertList[i]
        if curVert.deltaTime ~= "unkown" then
            ret = ret + self:_getDeltaStep(preVert , curVert)
        end
    end
    return ret
end

-- @return : 所有固定的时间总和
function M:getConstTime()
    if not self.vertList then
        return
    end
    local ret = 0
    for i = 2 , #self.vertList do
        local curVert = self.vertList[i]
        if curVert.deltaTime ~= "unkown" then
            ret = ret + curVert.deltaTime
        end
    end
    return ret
end

-- @time : 当前的时间
-- @return : 当前物体的路程
function M:getStep(time)
    self._preTime = self._curTime
    self._curTime = time

    local vertList = self.vertList
    local size = #vertList
    for i = 1 , size - 1 do
        local preVert = vertList[i]
        local nextVert = vertList[i + 1]
        if time >= preVert.time and time <= nextVert.time then

            -- 曲线斜率(物理意义为加速度a)
            local a = (nextVert.velo - preVert.velo) / (nextVert.time - preVert.time)
            local deltaTime = time - preVert.time
            local curV = preVert.velo + a * deltaTime
            local deltaStep = (curV + preVert.velo) * deltaTime / 2
            return deltaStep + preVert.step
        end
    end
    return vertList[size].step
end

-- 获取加速度
-- @time : 当前时间
-- @return : 返回当前时间的加速度
function M:getAcceleration(time)
    local vertList = self.vertList
    local size = #vertList

    for i = 1 , size - 1 do
        local preVert = vertList[i]
        local nextVert = vertList[i + 1]
        if time >= preVert.time and time <= nextVert.time then
            local deltaVelo = nextVert.velo - preVert.velo
            local deltaTime = nextVert.deltaTime
            return deltaVelo / deltaTime
        end
    end
    return 0
end

return M