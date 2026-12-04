-- hint_system：信息显示

local TheNet = _G.TheNet
local SERVER_SIDE = TheNet:GetIsServer()    --服务器
local CLIENT_SIDE = TheNet:GetIsClient() or (SERVER_SIDE and not TheNet:IsDedicated())    --本地

local function printinvalid(rpcname, player) -- 客户端发送无效RPC时的处理
    print(string.format("Invalid %s RPC from (%s) %s", rpcname, player.userid or "", player.name or ""))

    --This event is for MODs that want to handle players sending invalid rpcs
    _G.TheWorld:PushEvent("invalidrpc", { player = player, rpcname = rpcname })
end

local function GetHoverTarget() -- 获取鼠标下的实体
    local hud_entity = _G.TheInput:GetHUDEntityUnderMouse()
    local target
    if hud_entity == nil then
        target = _G.TheInput:GetWorldEntityUnderMouse()
    else
        local widget = hud_entity.widget
        -- 鼠标可能指向物品图标的子控件，沿父级找到关联的物品
        while widget and widget.parent do
            widget = widget.parent
            if widget.item then
                target = widget.item
                break
            end
        end
    end
    if type(target) == "table" and target.GUID then
        return target
    end
end

-- Show Me 血条模组通过上值查找 CheckUserHint，需保留函数名
local function CheckUserHint(target)
    local classified = _G.ThePlayer and _G.ThePlayer.player_classified
    if classified == nil then
        return ""
    end

    local hint = classified.showme_hint2
    -- 分号前是目标 GUID，只使用与当前目标匹配的提示
    local separator = hint:find(";", 1, true)
    if separator and _G.tonumber(hint:sub(1, separator - 1)) == target.GUID then
        return hint:sub(separator + 1)
    end
    return ""
end

local function InstallHintHoverer(FormatHoverHint) -- FormatHoverHint 由 renderers.lua 提供
    if CLIENT_SIDE then
        local last_target
        local last_request_time = 0
        local function RequestHoverHint(target) -- 请求目标数据
            local now = _G.GetTime()
            -- 切换目标时立即请求，同一目标超过一秒才重新请求
            if target ~= last_target or last_request_time + 1 < now then
                last_target = target
                last_request_time = now
                _G.SendModRPCToServer(_G.MOD_RPC.ShowMeSHint.Hint, target.GUID, target)
            end
        end

        -- 前三行无需留白，超过三行后按总行数缓存底部补上的空行
        local newline_shifts = { "", "", "" }
        local function AppendHoverHint(base_text, encoded_hint)
            -- 清理其他模组添加的尾部空白和连续空行
            base_text = base_text:gsub("[ \n]+$", ""):gsub("\n\n+", "\n")
            -- gsub 的第二个返回值是替换次数，这里用来统计原有文字的换行
            local _, title_breaks = base_text:gsub("\n", "\n")
            local hint_text, visible_count = FormatHoverHint(encoded_hint)
            local line_count = title_breaks + visible_count + 1

            -- 底部空行与 UpdatePosition 的偏移配合，末尾空格给最后一行占位
            local shift = newline_shifts[line_count]
            if shift == nil then
                shift = string.rep("\n", line_count - 3) .. " "
                newline_shifts[line_count] = shift
            end
            return base_text .. "\n" .. hint_text .. shift, line_count
        end

        local function GetHoverText(base_text)
            local target = GetHoverTarget()
            if target == nil then
                return base_text
            end

            local encoded_hint = CheckUserHint(target)
            local line_count
            if encoded_hint ~= "" then
                base_text, line_count = AppendHoverHint(base_text, encoded_hint)
            end
            RequestHoverHint(target)
            return base_text, line_count
        end

        AddClassPostConstruct("widgets/hoverer", function(hoverer)
            local old_SetString = hoverer.text.SetString
            hoverer.text.SetString = function(text, str)
                local hover_text, line_count = GetHoverText(str)
                text.cnt_lines = line_count
                return old_SetString(text, hover_text)
            end

            local XOFFSET = 10
            hoverer.UpdatePosition = function(self,x,y)
                local YOFFSETDOWN = 10
                local cnt_lines = self.text and self.text.cnt_lines
                if cnt_lines then
                    local extra = cnt_lines - 3
                    if extra > 0 then
                        YOFFSETDOWN = YOFFSETDOWN - extra * 30
                    end
                end


                local scale = self:GetScale()
                local scr_w, scr_h = _G.TheSim:GetScreenSize()
                local w = 0
                local h = 0

                if self.text ~= nil and self.str ~= nil then
                    local w0, h0 = self.text:GetRegionSize()
                    w = math.max(w, w0)
                    h = math.max(h, h0)
                end
                if self.secondarytext ~= nil and self.secondarystr ~= nil then
                    local w1, h1 = self.secondarytext:GetRegionSize()
                    w = math.max(w, w1)
                    h = math.max(h, h1)
                end

                w = w * scale.x * .5
                h = h * scale.y * .5

                self:SetPosition(
                    math.clamp(x, XOFFSET + w, scr_w - w - XOFFSET),
                    math.clamp(y, YOFFSETDOWN + h, scr_h + 9999),
                0)
                if self.force_settle_text then
                    self:SettleTextPosition()
                end
            end
        end)
    end
end

--服务器上的处理程序
AddModRPCHandler("ShowMeSHint", "Hint", function(player, guid, item) --服务器RPC执行客户端发来的请求
    if not (_G.checknumber(guid) and _G.checkentity(item)) then
        printinvalid("ShowMeSHint.Hint", player)
        return
    end

    if player.player_classified == nil then
        print("ERROR: player_classified not found!")
        return
    end
    if item ~= nil and item.components ~= nil then
        local s = GetTestString(item, player) --在服务器上形成一个字符串
        player.player_classified.net_showme_hint2:set(tostring(guid)..";"..(s or ""))
    end
end)

--联网
-- showme_hint2 => "showme_hintbua." -- hash value: 78865, Ratio: 0.000078865
AddPrefabPostInit("player_classified",function(inst)
    inst.showme_hint2 = ""
    inst.net_showme_hint2 = _G.net_string(inst.GUID, "showme_hintbua.", "showme_hint_dirty2")
    inst.net_showme_kramped = {
        actions = _G.net_smallbyte(inst.GUID, "showme_kramped_actions", "showme_kramped_dirty"),
        threshold = _G.net_smallbyte(inst.GUID, "showme_kramped_threshold", "showme_kramped_dirty"),
    }
    if CLIENT_SIDE then
        inst:ListenForEvent("showme_hint_dirty2",function(inst)
            inst.showme_hint2 = inst.net_showme_hint2:value()
        end)
        if OnShowMeNaughtyAction then
            inst:ListenForEvent("showme_kramped_dirty",function(inst)
                OnShowMeNaughtyAction() -- 见 showme_naughtiness.lua
            end)
        end
    end
end)

return InstallHintHoverer