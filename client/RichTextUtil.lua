-- @Author: ZhuL
-- @Date:   2016-10-24 22:09:13
-- @Last Modified by:   ZhuL
-- @Last Modified time: 2016-12-24 13:33:45
-- 解析字符串用于生成富文本

-- str = "|content.size.color.font|"


local M = class("RichTextUtil")

local SIZE = 28
local COLOR = "#ffffff"
local FONT = "Helvetica"

function M:ctor()

end

function M:createRichText(str , delimiter , subDelimiter)
    local richText = ccui.RichText:create()
    local delimiter = delimiter or "|"
    local strs = string.split(str , delimiter)

    local width = 0
    for __ , val in ipairs(strs) do
        subDelimiter = subDelimiter or "."
        local vals = string.split(val , subDelimiter)
        local size = vals[2]
        if size == nil or size == "" then
            size = SIZE
        end
        size = checknumber(size)
        local color = vals[3] or COLOR
        color = common_util.colorFromString(color)
        local FONT = vals[4] or FONT
        local content = vals[1]
        local element = ccui.RichElementText:create(1, color, 255,content, "Helvetica" , size)
        local len = string.utf8AllToEnglishLen(content) * size
        width = width + len
        richText:pushBackElement(element)
    end

    width = width * 0.5

    richText:setContentSize(cc.size(width , 20))

    return richText
end

return M
