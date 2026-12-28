-- lua 三元运算符的使用 类似C中的 a > b ? c
function compareMax(a,b)
    return (a > b and a) or b
end

function compareMin(a,b)
    return (a < b and a) or b
end

function split_string(str, sep --[[= ';']])
    if sep == nil then
        sep = ';'
    end

    local tbl = {}
    for word in string.gmatch(str, '([^' .. sep .. ']+)') do
        table.insert(tbl, word)
    end

    return tbl
end

function Enum(t)
    return table.invert(t)
end

Default, Nil = {}, function() end
switch = function(i)
    return setmetatable({ i }, {
        __call = function (t, cases)
            local item = #t == 0 and Nil or t[1]
            return (cases[item] or cases[Default] or Nil)(item)
        end
    })
end

-- 分类日志
LOG = {}
LOG.LV = {
    DEBUG = 4,
    INFO = 3,
    WARN = 2,
    ERROR = 1,
}
LOG.TAG = {
    LOGIN = "LOGIN",
    UI = "UI",
    DDZ = "DDZ",
    NET = "NET",
    GUIDE = "GUIDE",
}
LOG.CFG = {
    [LOG.TAG.LOGIN] = LOG.LV.INFO,
    [LOG.TAG.UI] = LOG.LV.INFO,
    [LOG.TAG.DDZ] = LOG.LV.INFO,
    [LOG.TAG.GUIDE] = LOG.LV.INFO,
}
LOG.MSG = {
    [LOG.LV.DEBUG] = "DEBUG",
    [LOG.LV.INFO] = "INFO",
    [LOG.LV.WARN] = "WARN",
    [LOG.LV.ERROR] = "ERROR",
}
function Log(tag, level, message)
    if not tag or not level then
        return
    end
    local lv = LOG.CFG[tag] or 0
    if level > lv then
        return
    end
    if type(message) == "table" then
        LogTable(tag, level, message)
    else
        local msg = string.format("LOG %s %s: %s", tag, (LOG.MSG[level] or ""), tostring(message))
        print(msg)
    end
    if level <= LOG.LV.ERROR then
        print(debug.traceback())
    end
end

function LogTable(tag, level, table, indent)
    if table == nil or type(table) ~= "table" then
        return
    end
    for k, v in pairs(table) do
        if type(k) == "string" then
            k = string.format("%q", k)
        end
        local szSuffix = ""
        if type(v) == "table" then
            szSuffix = "{"
        end
        indent = indent or 0
        local szPrefix = string.rep("    ", indent)
        local formatting = szPrefix.."["..k.."]".." = "..szSuffix
        if type(v) == "table" then
            Log(tag, level, formatting)
            LogTable(tag, level, v, indent + 1)
            Log(tag, level, szPrefix.."},")
        else
            local szValue = ""
            if type(v) == "string" then
                szValue = string.format("%q", v)
            else
                szValue = tostring(v)
            end
            Log(tag, level, formatting..szValue..",")
        end
    end
end

function PatchVersion()
    return "1.50.00"
end