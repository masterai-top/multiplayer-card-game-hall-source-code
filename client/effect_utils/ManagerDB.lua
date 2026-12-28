-- @Author: ZhuL
-- @Date:   2016-10-09 16:25:29
-- @Last Modified by:   ZhuL
-- @Last Modified time: 2016-11-09 15:51:58
-- @用于储存特效数据

local M = class("ManagerDB")

function M:ctor()
    -- 用于储存特效类，key为特效名，value为特效对象
    self._effectList = {}
    self:init()
end

-- 用于静态注册特效
function M:init()
    self._effectList["Marquee"] = require_ex("util.effect_utils.effects.Marquee")
    self._effectList["BoxEffect"] = require_ex("util.effect_utils.effects.BoxEffect")
    self._effectList["Dial"] = require_ex("util.effect_utils.effects.Dial")
    self._effectList["ManyNode"] = require_ex("util.effect_utils.effects.ManyNode")
    self._effectList["NodeAction"] = require_ex("util.effect_utils.effects.NodeAction")
    self._effectList["ListMove"] = require_ex("util.effect_utils.effects.ListMove")
    self._effectList["LapaList"] = require_ex("util.effect_utils.effects.LapaList")
    self._effectList["ButtonEffect"] = require_ex("util.effect_utils.effects.ButtonEffect")
    self._effectList["CurveEffect"] = require_ex("util.effect_utils.effects.CurveEffect")
    self._effectList["ScrollEffect"] = require_ex("util.effect_utils.effects.ScrollEffect")
end

-- @name : 特效名
-- @effect : 特效对象
-- 用于动态注册特效
function M:addEffect(name , effect)
    self._effectList[name] = effect
end

function M:removeEffect(name)
    self._effectList[name] = nil
end

function M:getEffectByName(name)
    local ret = self._effectList[name]
    return ret
end

return M.new()