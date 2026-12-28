-- @Author: ZhuL
-- @Date:   2016-11-18 21:23:42
-- @Last Modified by:   ZhuL
-- @Last Modified time: 2017-05-13 12:51:07


local M = class("Delayer")


function M:ctor(delay , func , update)
    self._func = func

    self._updateFunc = update

    self._delay = delay

    if self._delay == 0 then
        self:execute()
        return
    end

    self._elapsed = 0

    self._updateEntry = nil

    self._scheduler = cc.Director:getInstance():getScheduler()

    self:scheduleUpdate()
end

function M:update(dt)
    if self._updateFunc then
        self._updateFunc(dt)
    end

    if self._elapsed > self._delay then
        self:execute()
        self:unschedule()
    end

    self._elapsed = self._elapsed + dt
end

function M:schedule(callback , interval)
    interval = interval or 0
    return self._scheduler:scheduleScriptFunc(callback , interval , false)
end

function M:scheduleUpdate()
    self._updateEntry = self:schedule(handler(self , self.update) , 0)
    return self._updateEntry
end

function M:unschedule(entry)
    if entry then
        self._scheduler:unscheduleScriptEntry(entry)
        return
    end

    if self._updateEntry then
        self._scheduler:unscheduleScriptEntry(self._updateEntry)
        self._updateEntry = nil
    end
end

function M:destroy()
    self:unschedule()
end

function M:execute()
    if self._func then
        self._func()
    end
end

return M