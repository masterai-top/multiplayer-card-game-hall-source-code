-- @Author: ZhuL
-- @Date:   2016-11-25 15:56:56
-- @Last Modified by:   ZhuL
-- @Last Modified time: 2016-12-15 23:07:09

time_util = {}

-- @return : hour minute second
function time_util.getCurTime()
    local time = TimeUtil:getCurTimeStamp()
    local time_table = os.date("*t", time)
    local ret = {
        h = time_table.hour,
        m = time_table.minute,
        s = time_table.second
    }
    return ret
end

function time_util.getCurTimeStr()
    local t = time_util.getCurTime()
    return string.format("%s:%s:%s" , t.h , t.m , t.s)
end

-- @startTime : 开始时间 {h , m , s}
-- @end : 结束时间 {h , m , s}
function time_util.isWithin(startTime , endTime)
    local time = os.time()
    local curTime = time_util.getCurTime()
    local curSecond = time_util.convertToSecond(curTime)

    if curSecond > time_util.convertToSecond(startTime) and
        curSecond < time_util.convertToSecond(endTime) then
        return true
    else
        return false
    end
end

-- @time : 时间{h , m , s}
function time_util.convertToSecond(time)
    time.h = time.h or 0
    time.m = time.m or 0
    time.s = time.s or 0
    return time.h * 3600 + time.m * 60 + time.s
end