-- @Author: ZhuL
-- @Date:   2016-10-22 18:39:51
-- @Last Modified by:   ZhuL
-- @Last Modified time: 2016-10-24 09:50:17
-- 状态机状态

local M = class("State")

function M:ctor()
    -- 状态名
    self._name = nil

    -- 结束时的回调
    self.exitCallback = nil

    -- 进入时的回调
    self.enterCallback = nil

    -- 更新函数
    self.updateFunc = nil
end

-- @param : {
--      name : 状态名
--      enter : 进入时的回调
--      update : 刷新函数
--      exit : 离开时的回调
-- }
function M:init(param)
    self._name = param.name
    self.enterCallback = enter
    self.updateFunc = update
    self.exitCallback = exit
end

function M:setName(name)
    self._name = name
end

function M:getName()
    return self._name
end

return M