-- @Author: ZhuL
-- @Date:   2016-10-09 16:01:51
-- @Last Modified by:   ZhuL
-- @Last Modified time: 2016-10-12 14:13:19
-- @用于管理所有特效，获取所有特效对象，添加任何特效对象必须在此注册

local M = class("EffectManager")

function M:ctor()
    self.DB = require_ex("util.effect_utils.ManagerDB")
    self:init()
end

function M:init()
end

-- @paramList : 参数，结构如下{
-- 		element = {
-- 			name : 特效名
-- 			unit : 执行单位
-- 			args : 参数
--			callback : 结束回调
-- 		}	
-- }
-- @return : 特效列表
function M:createSequence(paramList)
	local effLst

	for i , val in ipairs(paramList) do
		local eff = self:getEffectByName(val.name).new(val.unit , val.args , val.callback)
		table.insert(effLst , eff)
	end
	
	local sequence = require_ex("util.effect_utils.effects.SequenceEffect").new(effLst):init()
	return sequence
end

-- @name : 特效名
-- @effect : 特效对象
-- 用于动态注册特效
function M:addEffect(name , effect)
    self.DB:addEffect(name , effect)
end

function M:removeEffect(name)
    self.DB:removeEffect(name)
end

function M:getEffectByName(name)
    return self.DB:getEffectByName(name)
end

return M.new()