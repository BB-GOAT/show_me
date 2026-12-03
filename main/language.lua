local base_strings = Import(MODROOT .. "showme_chs.lua")
-- 以简中登记显示标签与整句模板，服务端和客户端使用相同的键
local hint_sources = {}
for group, strings in pairs(base_strings) do
    for key in pairs(strings.hints or {}) do
        hint_sources[key] = { group = group, field = "hints" }
    end
    for key in pairs(strings.templates or {}) do
        hint_sources[key] = { group = group, field = "templates" }
    end
end

local hint_keys = {}
for key, source in _G.orderedPairs(hint_sources) do
    local id = #hint_keys + 1
    hint_keys[id] = key
    MY_DATA[key] = {
        id = id,
        sym = "?" .. id .. ":",
        template = source.field == "templates" or nil,
    }
end

local support_languages = {
    zht = "cht",
    tc = "cht",
    cht = "cht",
    en = "en",
}
local loaded_lang = false -- false 表示尚未初始化，nil 表示使用简中

local function LinkTables(strings, fallback)
    for key, default in pairs(fallback) do
        if type(default) == "table" and strings[key] ~= nil then
            LinkTables(strings[key], default)
        end
    end
    return _G.setmetatable(strings, { __index = fallback })
end

local function SetupLanguage(lang_config)
    local lang = lang_config
    if lang == nil then
        lang = GetModConfigData("lang", true)
    end
    if lang == nil or lang == "auto" then
        lang = GetModConfigData("lang")
    end
    if lang == nil or lang == "auto" then
        lang = _G.LanguageTranslator.defaultlang or "en"
    end

    local target = support_languages[lang:lower()]
    if target == loaded_lang then
        return loaded_lang
    end

    MY_STRINGS = base_strings
    if target ~= nil then
        local strings = Import(MODROOT .. "showme_" .. target .. ".lua")
        MY_STRINGS = LinkTables(strings, base_strings)
    end

    -- 旧容器联动示例使用 rawget 识别模组，共用当前语言表
    SHOWME_STRINGS = MY_STRINGS

    for key, source in pairs(hint_sources) do
        MY_DATA[key].desc = MY_STRINGS[source.group][source.field][key]
    end

    loaded_lang = target
    return loaded_lang
end

return {
    SetupLanguage = SetupLanguage,
    HintKeys = hint_keys,
}