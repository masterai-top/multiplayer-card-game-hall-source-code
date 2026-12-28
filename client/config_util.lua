--[[
配置表接口文件
]]

cfg_util = {}

cfg_util.DEFAULT_RES = {
	facelook = "gameres/general/touxiang/avt_men1.png",
}

function cfg_util.getConfigData(cfg, key)
	return cfg and cfg[key]
end

function cfg_util.getConfigValue(cfg, key, subkey, default)
	if cfg and cfg[key] then
		if subkey then
			return cfg[key][subkey] or default
		else
			return cfg[key]
		end
	end
	return default
end

-- 传入头像ID，返回配置表头像资源路径
function cfg_util.getFacelook(id)
    return cfg_util.getConfigValue(FacelookConfig, id, "icon", cfg_util.DEFAULT_RES.facelook)
end

-- 传入错误码ID，返回配置表错误信息
function cfg_util.getErrorTip(id)
	return cfg_util.getConfigValue(MsgConfig, id, "text", id)
end

-- 传入错误码ID，返回配置表错误信息
function cfg_util.getErrorEvent(id)
	return cfg_util.getConfigValue(MsgConfig, id, "event", id)
end

-- 传入道具ID，返回配置表道具名称
function cfg_util.getPropName(id)
	return cfg_util.getConfigValue(GoodsConfig, id, "real_name", id)
end

-- 传入道具ID和数量，返回配置表寄卖手续费
function cfg_util.getPropTradeCommision(id, count)
	local commision = checknumber(cfg_util.getConfigValue(GoodsConfig, id, "trade_sell_commision", 0))
	return math.ceil(commision * (count or 1))
end

-- 传入道具ID和价格，返回配置表抽水
function cfg_util.getPropTradeProfit(id, price)
	local profit = checknumber(cfg_util.getConfigValue(GoodsConfig, id, "trade_selld_commision", 0))
	return price * profit
end

-- 传入道具ID，返回配置表使用消耗
function cfg_util.getPropTradeCost(id, count)
	local cost = checknumber(cfg_util.getConfigValue(GoodsConfig, id, "use_price", 0))
	return math.ceil(cost * (count or 1))
end

-- 传入任务ID，返回任务配置
function cfg_util.getMission(id)
	return cfg_util.getConfigValue(MissonConfig, id)
end

-- 传入任务ID，返回名字
function cfg_util.getMissionName(id)
	return cfg_util.getConfigValue(MissonConfig, id, "name", 0)
end

-- 传入任务ID，返回名字和描述
function cfg_util.getMissionNameAndDesc(id)
	local misn, name, desc = cfg_util.getConfigValue(MissonConfig, id)
	if misn then
		name = misn.name
		desc = misn.desc
	end
	return name, desc
end

-- string配置表通用获取
local stringConfigCom = {}
function stringConfigCom.content(key)
	local curLang = Game.localDB:getCurLanguage()
	local strContent = StringConfig[curLang](key)
	return strContent
end

local phraseConfigCom = {}
function phraseConfigCom.content(id)
	local curLang = Game.localDB:getCurLanguage()
	local strContent = PhraseConfig[curLang](id)
	return strContent
end

stringCfgCom = stringConfigCom
phraseCfgCom = phraseConfigCom