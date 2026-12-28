--本地广播管理器,收发消息

NotifyMgr = {}

function NotifyMgr:init()
	print("NotifyMgr:init")
	self.m_tEvent = {}
end

function NotifyMgr:dealloc()
end


-------------------------------------------新的事件消息------------------------------------------------------
function NotifyMgr:getSpliceStr(sender)
	-- print("tostring(sender) = "..tostring(sender))
	return tostring(sender):split(" ")[2]
end
--event:消息key,类型string
--handler:回调函数
--加载的lua类:self
--自动回收事件,可以不理会事件回收
function NotifyMgr:regEventHandler(event, handler, sender)
	if event == nil or event == "" or type(event) ~= "string" then return end
	local key = self:getSpliceStr(sender)
	self.m_tEvent = self.m_tEvent or {}
	self.m_tEvent[key] = self.m_tEvent[key] or {}
	self.m_tEvent[key][event] = handler
end
--分发事件
function NotifyMgr:dispatchEvent(event, ...)
	if self.m_tEvent == nil then return  end
	for i, v in pairs(self.m_tEvent) do 
		for k, m in pairs(v) do 
			if k == event then 
				if m then
					m(...)
				end
			end
		end
	end
end

--清除所有事件,慎用
function NotifyMgr:clearEvent()
	if self.m_tEvent == nil then return end
	self.m_tEvent = {}
end

--移除一个类的事件
function NotifyMgr:removeEvent(sender)
	if self.m_tEvent == nil then return end
	local key = self:getSpliceStr(sender)
	self.m_tEvent[key] = nil
end

--移除一个事件
function NotifyMgr:removeOneEvent(event, sender)
	if event == nil then return end
	local key = self:getSpliceStr(sender)
	if self.m_tEvent[key] == nil or self.m_tEvent[key][event] == nil then 
		return 
	end
	self.m_tEvent[key][event] = nil
end

function NotifyMgr:getEvent()
	return self.m_tEvent or {}
end