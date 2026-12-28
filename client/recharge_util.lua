-- @Author: ZhuL
-- @Date:   2016-11-05 15:10:11
-- @Last Modified by:   WangZh
-- @Last Modified time: 2016-11-08 15:21:21

recharge_util = {}

function recharge_util:initRechargehttpUrl(payType,need_rmb,id)
    local rechargeInfo = {}
    rechargeInfo.rechargeId = id
    rechargeInfo.serverId = Game.playerDB:getPlayerSvrId()
    rechargeInfo.playerId = Game.playerDB:getPlayerUid()
    rechargeInfo.nickName = Game.playerDB:getPlayerNick()
    rechargeInfo.orderId  = platform_util.generatePayOrder()
    rechargeInfo.orderStatus = 1
    rechargeInfo.payType = payType
    rechargeInfo.amount = need_rmb
    rechargeInfo.callBackInfo = "recharge_id:"..id
    rechargeInfo.orderTitle = RechargeConfig.name(id)
    rechargeInfo.desc = RechargeConfig.desc(id)
    rechargeInfo.payTime = os.time()
    return rechargeInfo
end

function recharge_util:onRechargeHttpGet(rechargeInfo , callback)
    Game.rechargeCom:reqWeChat(rechargeInfo.amount, callback, rechargeInfo.rechargeId, rechargeInfo)
end