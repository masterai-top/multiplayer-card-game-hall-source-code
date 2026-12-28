-- @Author: ZhuL
-- @Date:   2016-10-22 19:05:00
-- @Last Modified by:   ZhuL
-- @Last Modified time: 2016-11-03 16:58:02

local M = class("StateMachine")

function M:ctor()
    -- 状态列表
    self._states = {}

    -- 当前状态
    self._curState = nil

    -- 上一个状态
    self._preState = nil

    -- 即将要执行的状态名
    self._delayStateName = nil

    -- 当前状态的执行时间（执行了多久）
    self._stateTime = 0
end

function M:getStateTime()
    return self._stateTime
end

function M:update(dt)
    if self._delayStateName then
        local tempName = self._delayStateName
        self._delayStateName = nil
        self:translateToState(tempName)
    end

    self._stateTime = self._stateTime + dt

    local curState = self._curState
    if curState and type(curState.updateFunc) == "function" then
        curState:update(dt)
    end
end

function M:getCurStateName()
    return self._curState:getName()
end

function M:getPreStateName()
    return self._preState:getName()
end

function M:addState(state)
    self._states[state:getName()] = state
end

function M:translateToState(stateName)
    if not stateName then
        return
    end
    local curState = self._curState
    if curState and type(curState.exitCallback) == "function" then
        curState:exitCallback()
    end

    curState = self._states[stateName]
    self._curState = curState
    if type(curState.enterCallback) == "function" then
        curState:enterCallback()
    end
end

-- 下一次更新的时候转换状态
function M:translateToStateNextUpdate(stateName)
    self._delayStateName = stateName
end

return M