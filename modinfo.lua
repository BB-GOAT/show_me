---@diagnostic disable: lowercase-global
local L = locale ~= "zh" and locale ~= "zhr" and locale ~= "zht"
version = "1.0.0"
version_compatible = "1.0.0"
name = L and "Show Me (New)" or "Show Me (中文)"
author = "冰冰羊, 傳說覺悟, Star, +Serp"

description = "当前版本: " .. version .. "\n" ..
[[
最新更新：
- 将Beta版代码作为正式代码，并移除所有旧版代码
- 移除信息字体功能与字体文件（看起来没人用）
- 优化部分模组配置项 使其行为更明确
- 制作栏选中想要制作的目标时高亮对应地面物品/科技站
- 删除防击飞提示
- 尝试优化武器伤害获取方法（现在会使用拳击袋作为目标获取伤害）
- 支持显示 薇诺娜-检查专用镜 冷却倒计时
- 优化生物冰冻抗性/睡眠抗性显示方式

遇到问题请前往创意工坊页面留言反馈
]]

-- 历史更新日志请前往创意工坊页面查看
-- 如果不显示血量，是因为与简易血条MOD一起开启了，要显示请在模组设置 → 显示血量 → 是

icon_atlas = "images/modicon.xml"
icon = "modicon.tex"

dst_compatible = true          -- 兼容联机版
forge_compatible = true        -- 兼容熔炉
gorge_compatible = true        -- 兼容暴食
dont_starve_compatible = false -- 不兼容单机版

all_clients_require_mod = true
client_only_mod = false
server_only_mod = false

api_version = 10
priority = 0.00666155465 --Priority does not matter.

server_filter_tags = {
    "showme " .. version,
    "show me 中文",
    "show me new"
}

---@param label string|nil 标题
---@param client_config boolean|nil 是否仅显示在客户端设置页面上
---@return table
local function SkipSpace(label, client_config)
    return { name = "", label = label, hover = "", options = { { description = "", data = false }, }, default = false, client =
    client_config }
end


local forbid_hover = "客户端选中时隐藏个人提示，服务器选中时停止向所有玩家发送该信息"

local color_options = {
    { description = "0%", data = 0, },
    { description = "10%", data = 0.1, },
    { description = "20%", data = 0.2, },
    { description = "30%", data = 0.3, },
    { description = "40%", data = 0.4, },
    { description = "50%", data = 0.5, },
    { description = "60%", data = 0.6, },
    { description = "70%", data = 0.7, },
    { description = "80%", data = 0.8, },
    { description = "90%", data = 0.9, },
    { description = "100%", data = 1, },
}

-- live_config = true：支持游戏内实时修改（/showme 面板只显示带此标记的配置项）
configuration_options =
{
    SkipSpace("信息控制"),
    {
        name = "language",
        label = "语言 Language",
        --hover = "",
        options =
        {
            { description = "自动", data = "auto", hover = "检测语言包" },
            { description = "简体中文", data = "chs", hover = "简体中文" },
            { description = "繁体中文", data = "cht", hover = "繁体中文" },
            { description = "English", data = "en", hover = "English" },
        },
        default = "auto",
        live_config = true,
        client = true,
    },
    {
        name = "show_food_stats_style",
        label = "食物属性样式",
        options =
        {
            { description = "详细", data = 1, hover = "饥饿: +12.5 / 精神: -10 / 生命: +3" },
            { description = "简洁", data = 2, hover = "+12.5 / -10 / +3" },
        },
        default = 1,
        live_config = true,
        client = true,
    },
    {
        name = "show_food_stats_order",
        label = "食物属性顺序",
        options =
        {
            { description = "标准", data = 1, hover = "饥饿 / 精神 / 生命" },
            { description = "生命优先", data = 2, hover = "生命 / 饥饿 / 精神" },
        },
        default = 1,
        live_config = true,
        client = true,
    },
    {
        name = "show_perish_estimate",
        label = "预计腐烂",
        hover = "显示物品的腐烂预测，不影响宠物饥饿倒计时和生物寿命",
        options =
        {
            { description = "关闭", data = 0, hover = "否" },
            { description = "开启", data = 1, hover = "是" },
            { description = "禁止", data = 2, hover = forbid_hover },
        },
        default = 1,
        live_config = true,
    },
    {
        name = "perish_style",
        label = "食物腐烂样式",
        hover = "不新鲜于: 0.1 天( 0.3 天)",
        options =
        {
            { description = "总天数", data = 0, hover = "预计腐烂: 0.3 天" },
            { description = "阶段", data = 1, hover = "不新鲜于：0.1 天" },
            { description = "两者", data = 2, hover = "不新鲜于: 0.1 天( 0.3 天)" },
        },
        default = 2,
        live_config = true,
        client = true,
    },
    {
        name = "show_food_ingredient_units",
        label = "显示食物单位",
        hover = "显示食物单位，比如肉类、蔬菜类、水果类！",
        options =
        {
            { description = "关闭", data = 0, hover = "否" },
            { description = "开启", data = 1, hover = "是" },
            { description = "禁止", data = 2, hover = forbid_hover },
        },
        default = 1,
        live_config = true,
    },
    {
        name = "show_tool_remaining_uses",
        label = "显示工具剩余次数",
        hover = "",
        options =
        {
            { description = "关闭", data = 0, hover = "否" },
            { description = "开启", data = 1, hover = "是" },
            { description = "禁止", data = 2, hover = forbid_hover },
        },
        default = 1,
        live_config = true,
    },
    {
        name = "show_fertilizer_values",
        label = "显示肥料值",
        hover = "",
        options =
        {
            { description = "关闭/禁止", data = false, hover = forbid_hover },
            { description = "详细", data = 1, hover = "催长剂: 8 / 堆肥: 8 / 粪肥: 32" },
            { description = "简洁", data = 2, hover = "肥料: 8 / 8 / 32" },
        },
        default = 1,
        live_config = true,
    },
    {
        name = "display_hp",
        label = "显示血量",
        --hover = "",
        options =
        {
            { description = "自动", data = -1, hover = "取决于安装的模组" },
            { description = "关闭", data = 0, hover = "鼠标指针查看生物将不显示血量" },
            { description = "开启", data = 1, hover = "显示鼠标指针下的生物血量" },
            { description = "禁止", data = 2, hover = forbid_hover },
        },
        default = 1,
        live_config = true,
    },
    {
        name = "show_equipment_fuel_time",
        label = "穿戴装备耐久时间",
        hover = "",
        options =
        {
            { description = "关闭/禁止", data = false, hover = forbid_hover },
            { description = "时间", data = 1, hover = "耐久: 1:19" },
            { description = "天数", data = 2, hover = "耐久: 6.8 天" },
            { description = "两者", data = 3, hover = "耐久: 3:59 ( 0.5 天 )" },
        },
        default = 3,
        live_config = true,
    },
    {
        name = "show_fuel",
        label = "物品燃料值",
        hover = "显示物品的燃料值和火堆的燃烧效率",
        options =
        {
            { description = "关闭/禁止", data = false, hover = forbid_hover },
            { description = "开启", data = true, hover = "燃料值: 0:30" },
        },
        default = true,
        live_config = true,
    },
    {
        name = "show_planar_resist",
        label = "显示位面抵抗",
        hover = "显示武器对位面抵抗目标的伤害，以及生物是否拥有位面抵抗",
        options =
        {
            { description = "关闭/禁止", data = false, hover = forbid_hover },
            { description = "开启", data = true, hover = "攻击力: 68 ( 位抗: 41.3 )" },
        },
        default = true,
        live_config = true,
    },
    {
        name = "show_crop_stress",
        label = "农作物状态显示",
        hover = "例如缺肥料、水分、家族、有杂草等，成长计时不受影响。\n只有服务器选择「禁止」才会对所有玩家隐藏作物状态",
        options = {
            { description = "开启", data = 2 },
            { description = "需园艺装备或沃姆伍德", data = 1, hover = "需装备耕作先驱帽/园艺帽或选择沃姆伍德才能查看。服务器选此档时玩家仍可「开启」直接查看" },
            { description = "关闭", data = 0 },
            { description = "禁止", data = 3, hover = forbid_hover },
        },
        default = 2,
        live_config = true,
    },
    {
        name = "show_bundle_contents",
        label = "显示捆绑包内容",
        options =
        {
            { description = "开启", data = 1 },
            { description = "关闭/禁止", data = 0, hover = forbid_hover },
        },
        default = 1,
        live_config = true,
    },
    {
        name = "item_info_mod",
        label = "兼容 Item Info 模组",
        hover = "如果打开，Show me将不显示与item info相同的信息",
        options =
        {
            { description = "关闭", data = 0, hover = "没开item info模组默认关闭就好" },
            { description = "开启", data = 1, hover = "** Show me将不显示与item info相同的信息 **" },
        },
        default = 0,
        live_config = true,
    },
    {
        name = "show_itemmimic",
        label = "显示拟态信息",
        hover = "显示拟态物品的显形倒计时及暂停状态",
        options =
        {
            { description = "关闭/禁止", data = false, hover = forbid_hover },
            { description = "开启", data = true, hover = "拟态显形: 0:30" },
        },
        default = true,
        live_config = true,
    },
    {
        name = "show_klaus_sack_loot",
        label = "显示赃物袋重要战利品",
        hover = "显示赃物袋中已生成的重要战利品。默认关闭；服务器设为禁止时，所有客户端均无法查看",
        options =
        {
            { description = "关闭", data = 0 },
            { description = "开启", data = 1 },
            { description = "禁止", data = 2, hover = forbid_hover },
        },
        default = 0,
        live_config = true,
    },
    {
        name = "show_weight",
        label = "显示鱼、巨大作物的重量",
        hover = "显示鱼和巨大作物的重量及其在重量范围中的百分比。默认关闭；服务器设为禁止时，所有客户端均无法查看",
        options =
        {
            { description = "关闭", data = 0 },
            { description = "开启", data = 1 },
            { description = "禁止", data = 2, hover = forbid_hover },
        },
        default = 0,
        live_config = true,
    },
    SkipSpace("物品查找", true),
    {
        name = "highlight_containers",
        label = "高亮容器",
        hover = "高亮存有查找物品的容器，以及恶液储存箱中展示的料理",
        options = {
            { description = "关闭", data = false },
            { description = "开启", data = true },
        },
        default = true,
        live_config = true,
        client = true,
    },
    {
        name = "highlight_inventory",
        label = "高亮物品栏物品",
        hover = "高亮物品栏、装备栏、背包和已打开容器中的同类物品图标",
        options = {
            { description = "关闭", data = false },
            { description = "开启", data = true },
        },
        default = true,
        live_config = true,
        client = true,
    },
    {
        name = "highlight_ground",
        label = "高亮地面物品",
        hover = "高亮地面上与手持物品或配方材料同类的物品",
        options = {
            { description = "关闭", data = false },
            { description = "开启", data = true },
        },
        default = true,
        live_config = true,
        client = true,
    },
    SkipSpace("物品查找高亮颜色", true),
    {
        name = "highlight_red",
        label = "红色值",
        hover = "拿起物品或查看配方材料时，高亮同类物品；红绿蓝全为0%或100%时无彩色效果",
        options = color_options,
        default = 0.3,
        live_config = true,
        client = true,
    },
    {
        name = "highlight_green",
        label = "绿色值",
        hover = "拿起物品或查看配方材料时，高亮同类物品；红绿蓝全为0%或100%时无彩色效果",
        options = color_options,
        default = 1,
        live_config = true,
        client = true,
    },
    {
        name = "highlight_blue",
        label = "蓝色值",
        hover = "拿起物品或查看配方材料时，高亮同类物品；红绿蓝全为0%或100%时无彩色效果",
        options = color_options,
        default = 1,
        live_config = true,
        client = true,
    },
    SkipSpace("其它"),
    {
        name = "Show_range",
        label = "覆盖范围显示",
        hover = "显示避雷针、高树的覆盖范围",
        options =
        {
            { description = "关闭", data = false, hover = "" },
            { description = "开启", data = true, hover = "使用有问题就关掉吧" },
        },
        default = true,
    },
    {
        name = "Show_naughtiness",
        label = "淘气值显示",
        hover = "显示玩家的淘气值\n如果开启了【综合状态显示】模组，淘气值将显示在它的小部件里，否则在人物头顶说出淘气值",
        options = {
            { description = "关闭", data = false },
            { description = "开启", data = true, hover = "使用有问题就关掉吧" },
        },
        default = true,
    },
}