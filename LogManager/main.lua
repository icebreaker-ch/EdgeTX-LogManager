-- toolName = "TNS|LogManager|TNE"
local LogFiles = loadScript("/SCRIPTS/TOOLS/LogManager/logfiles.lua")()
local logFiles = LogFiles.new()

local UiModel = loadScript("/SCRIPTS/TOOLS/LogManager/uimodel.lua")()
local uiModel = UiModel.new()

if lcd.RGB then
    local ColorUi = loadScript("/SCRIPTS/TOOLS/LogManager/colorui.lua")()
    local colorUi = ColorUi.new(uiModel, logFiles)

    return {init = function() colorUi:init() end, run = function(event, touchState) return colorUi:run(event, touchState) end, useLvgl = true}
else
    local BwUi = loadScript("/SCRIPTS/TOOLS/LogManager/bwui.lua")()
    local bwUi = BwUi.new(uiModel, logFiles)

    return {init = function() bwUi:init() end, run = function(event) return bwUi:run(event) end}
end
