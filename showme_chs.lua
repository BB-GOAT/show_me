return {
    abigail_elixir = {
        templates = {
            ghost_regen_seconds = "生命恢复: +%s / 秒, 持续%s 秒",
            ghost_regen_days = "生命恢复: +%s / 秒, 持续%s 天",
            ghost_atkf = "护盾伤害: %s",
            ghost_atk = "获得夜间伤害, 持续 %s 天",
            ghost_shd = "护盾时长增至 1 秒, 持续 %s 天",
            ghost_sd = "移速 +%s%%, 持续 %s 天",
        },
    },

    armor = {
        hints = {
            armor = "防御: ",
            absorb = "伤害吸收: ",
            armor_character = "基础防御: ",
            basearmor = "位面防御: ",
            hardarmor = "防击飞",
        },
        point = " 点",
    },

    battlesong_notes = {
        templates = {
            bs_dy = "武器耐久减缓 %s%%",
            bs_hp = "攻击生命恢复 +%s/次 (薇格弗德 %s)",
            bs_san = "攻击精神恢复 +%s/次",
            bs_desan = "负面精神效果 -%s%%",
            bs_fire = "受火焰伤害减 -%s%%",
            bs_it = "嘲讽范围内敌人",
            bs_ip = "范围内敌人恐慌 %s 秒",
            bs_shadow = "对月亮阵营生物伤害 +%s%%",
            bs_shadow2 = "受到暗影阵营生物伤害 %s%%",
            bs_lunar = "对暗影阵营生物伤害 +%s%%",
            bs_lunar2 = "受到月亮阵营生物伤害 %s%%",
        },
    },

    buffs = {
        hints = {
            buff = "增益",
        },
        names = {
            xiaolv = "效率",
            fangyu = "防御",
            gongji = "攻击",
            fangshui = "防水",
            gandian = "感电攻击",
            faguang = "发光",
            huifu = "生命恢复",
        },
    },

    childspawner = {
        hints = {
            children = "生物: ",
        },
        templates = {
            children_named = "%s: %s / %s",
        },
    },

    combat = {
        hints = {
            resist = "抵抗: ",
            dmg_character = "基础伤害: ",
            strength = "攻击力: ",
        },
        pvp = "对你是: ",
        templates = {
            dmgresist = "拥有位面抵抗",
        },
    },

    charged_days = {
        templates = {
            charged_days = "剩余: %s 天",
        },
    },

    common = {
        of = "属于 ",
        days = " 天",
        paused = "已暂停",
        stopped = '已停止',
        _in = ' 大约 ',
        chixu = " 持续",
        templates = {
            hungerslow = "饥饿减缓: %s%%",
        },
    },

    compostingbin = {
        templates = {
            compost_capacity = "容量: %s / %s",
        },
    },

    dryingrack = {
        templates = {
            dryingrack_item = "%s 剩余: %s 天",
        },
    },

    crop = {
        seednum = "正在转化: ",
        fruitnum = "已转化: ",
    },

    domesticatable = {
        hints = {
            obedience = "顺从: ",
            domest = "驯服: ",
        },
    },

    edible = {
        hints = {
            food = "食物: ",
            food_temperature = "食物温度: ",
            food_memory = "效果",
        },
        temperature = "温度",
    },

    electric = {
        hints = {
            electric = "电力: ",
        },
    },

    equippable = {
        hints = {
            speed = "移速: ",
        },
    },

    farmplantstress = {
        hints = {
            nutrient = "养分: ",
            moisture = "水分: ",
            stress_tag = " ",
        },
        pressure = '压力( %s )',
        categories = {
            nutrients = "缺肥",
            moisture = "缺水",
            killjoys = "有杂物",
            family = "缺家族",
            season = "反季",
            overcrowding = "拥挤",
            happiness = "不开心",
            withered = "已枯萎",
        },
        nutrients_format = "%d 水, %d 催, %d 堆, %d 粪",
    },

    fertilizer = {
        templates = {
            fertilizer_nutrients = "肥料: %s / %s / %s",
            fertilizer_nutrients_detailed = "催长剂: %s / 堆肥: %s / 粪肥: %s",
        },
    },

    finiteuses = {
        hints = {
            uses_of = "耐久：",
        },
    },

    follower = {
        hints = {
            loyal = "忠诚:",
            owner = "跟随者: ",
        },
        loyal_forever = "臣服",
    },

    food_units = {
        hints = {
            units_of = "单位",
        },
        units_many = " 单位",
        tags = {
            veggie = "蔬菜", fruit = "水果", monster = "怪物肉", sweetener = "糖类", meat = "肉类", fish = "鱼类", magic = "魔法", egg = "蛋类", decoration = "鳞翅", dairy = "乳制品", fat = "油脂", inedible = "枝条", frozen = "冰", ice = "冰", seed = "种子", seeds = "种子", mogu = "蘑菇", petals_legion = "花瓣", foliage = "蕨叶", rice = "米", insectoid = "昆虫", gourd = "葫芦", gel = "黏液", jellyfish = "水母", odoy_salt = "盐", ndnr_soybean = "大豆",
            --Waiter 101
            fungus = "菌类", mushrooms = "蘑菇", poultry = "禽肉", wings = "翅膀", seafood = "海鲜", nut = "坚果", cactus = "仙人掌", starch = "淀粉", grapes = "葡萄", citrus = "柑橘", tuber = "块茎", shellfish = "贝类",
            --BEEFALO MILK and CHEESE mod
            rawmilk = "鲜奶",
            --Camp Cuisine: Re-Lunched
            bulb = "荧光果", spices = "香料", challa = "哈拉面包", flour = "面粉",
            --Chocolate
            cacao_cooked = "可可",
            lily_legion = "蹄莲花瓣", rose_legion = "蔷薇花瓣", orchid_legion = "兰草花瓣", foliage_legion = "蕨叶", bat_legion = "蝙蝠翅膀",
        },
        moisture = "剩余水分: ",
    },

    fridge = {
        hints = {
            frigde = "冰箱",
        },
        norot = "永久保鲜",
        hot = "变质速度 +",
        weak = "变质速度 +",
        cold = "保鲜倍率 ",
        refresh = "返鲜速度 +",
    },

    friendlevels = {
        hints = {
            friendlevels = "好感度: ",
        },
    },

    fuel = {
        hints = {
            fueled_details = "耐久: ",
            fuel = "燃料: ",
        },
        templates = {
            fuel_value = "燃料值: %s",
        },
    },

    growable = {
        hints = {
            crop = "",
            grow_in = "距离成长: ",
            growable = "成长: ",
        },
        jieduan = "阶段",
        stages = {
            --所有的树:
            short = "小", normal = "中", tall = "大", old = "枯萎",
            --蜘蛛巢:
            small = "小", med = "中", large = "满阶", queen = "分离",
            --石果:
            stage_1 = "没果子", stage_2 = "再等等", stage_3 = "成熟", stage_4 = "裂开",
            --杂项植物:
            --small --duplicate
            --med --duplicate
            full = "成熟", bolting = "???", empty = "空枝",
            --农场植物:
            seed = "种子", sprout = "发芽", rotten = "距离反生",
            --小高脚鸟
            --small --duplicate
            --tall  --duplicate
            --小牛:
            baby = "幼牛", toddler = "小牛", teen = "青年", grown = "成年",
            --神话
            blooming = "开花", fruitful = "硕果累累",
        },
        growth_title = "距离成长：",
        grow_time = "@成长时间：",
    },

    halloween_potion = {
        templates = {
            hpotion_bravery = "抵抗砍树和开宝箱产生蝙蝠, 持续 %s 天",
        },
    },

    harvestable = {
        hints = {
            harvest = "收获: ",
        },
    },

    health = {
        hints = {
            hp = "生命:",
        },
    },

    hunger = {
        hints = {
            hunger = "饥饿:",
        },
    },

    insulator = {
        hints = {
            warm = "保暖: ",
            summer = "隔热: ",
        },
    },

    king_cane = {
        gem_effects = {
            redgem = "火焰攻击", bluegem = "冰冻攻击", purplegem = "传送目标",
            orangegem = "瞬移", yellowgem = "召唤矮星", greengem = "分解目标",
        },
        templates = {
            king_cane_corruption = "腐化: %s/%s",
            king_cane_decay = "腐化衰减: %s ( %s )",
            king_cane_gem = "宝石: %s",
            king_cane_no_gem = "宝石: 未镶嵌",
        },
    },

    klaus_sack = {
        hints = {
            klaus_sack_loot = "重要战利品:",
        },
    },

    minionspawner = {
        lureplant_wake = "长根: ",
        lureplant_meat_soon = "叶肉: ",
        lureplant_meat_est = "叶肉约: ",
        templates = {
            lureplant_progress = "眼球草: %s / %s",
        },
    },

    moonstorm_static = {
        energytime = "能量剩余: ",
        templates = {
            time_for_next_tool = "%s后需要另一个工具",
            experiment_time = "%s后实验完成",
        },
    },

    naughtiness = {
        naughty = "淘气值: ",
    },

    nightmare_timepiece = {
        nightmare_calm = "平息",
        nightmare_warn = "预警",
        nightmare_wild = "暴动",
        nightmare_dawn = "黎明",
        templates = {
            nightmare_timepiece = "%s: %s",
        },
    },

    oar = {
        hints = {
            force = "动力: ",
        },
    },

    pearldecorationscore = {
        templates = {
            decor_score = "装饰度: %s",
            decor_score_disabled = "装饰度: %s (未生效)",
        },
    },

    perishable = {
        hints = {
            perish = "距离腐烂: ",
            will_die = "剩余: ",
            will_dry = "剩余: ",
            perish_product = " ",
            fresh = "达到最新鲜",
        },
        stale_in = "不新鲜于: ",
        spoiled_in = "距离变质: ",
        already_fresh = "最大的新鲜度",
        cheat_fresh = "保鲜返鲜",
        templates = {
            critterhunger = "饥饿剩余: %s 天",
        },
    },

    pickable = {
        templates = {
            pickable_cycles = "采摘次数: %s / %s",
        },
    },

    pond_fish = {
        hints = {
            fishes = "鱼数量: ",
            fish = "鱼: ",
        },
    },

    power = {
        templates = {
            beerpowerpower = "不灵电力: < %s / %s >",
            waterpowerpower = "不灵水量: < %s / %s >",
            gaspowerpower = "不灵气体: < %s / %s >",
        },
    },

    repairer = {
        hints = {
            repairer = "修理: ",
        },
    },

    sanity = {
        hints = {
            sanity = "精神: ",
            sanity_character = "精神:",
            sanityaura = "精神: ",
        },
    },

    seasons = {
        hints = {
            S2 = "现在是夏天",
            S4 = "现在是秋天",
            remaining_days = "剩余天数: ",
            S3 = "现在是春天",
            S1 = "现在是冬天",
        },
    },

    shadow_battleaxe = {
        kills = "击败BOSS: %s / %s",
        life_stealing = "吸血: %.2f (%s%.2f)",
        templates = {
            shadow_battleaxe = "等级: %s / %s",
        },
    },

    slingshot_upgrades = {
        templates = {
            sammo_slow = "目标移速 %s%%, 持续 %s 秒",
            sammo_honey = "目标移速 %s%%",
            mpl_hit = "位面加深 %s/击，持续 %s 秒",
            shf_hit = "群聚恐怖 %s/次，共 %s 次",
            slingshot_range = "弹弓范围: +%s",
            ammo_speed = "子弹速度: ×%s",
            slingshot_speed = "%s%% 概率不消耗子弹",
        },
    },

    special_item_notes = {
        siv_mask = "储存: ",
        siv_light = "光耀: ",
        siv_health = "生命: ",
        lg_moon = "镶嵌: ",
    },

    special_items = {
        hints = {
            other_tag = " ",
        },
        onpickup = " 采摘时",
        notes = {
            onemanband = "照顾农作物\n演奏可使猪人/兔人跟随",
            amulet = "作祟可复活",
            book_birds = "召唤鸟类",
            book_brimstone = "召唤数道闪电",
            book_gardening = "范围: 30\n催熟范围内植物",
            book_silviculture = "范围: 30\n让植物生长到最大阶段",
            book_sleep = "范围: 30\n催眠生物",
            wx78_music = "照顾附近农作物",
            wx78_movespeed2 = "之后每个增幅约 60%",
            wx78_heat = "提供增温及增温光环",
            wx78_moisture = "干燥加快: 10%",
            wx78_cold = "提供降温及降温光环",
            wx78module_taser = "提供防雷保护\n提供感电攻击BUFF",
            wx78module_nightvision = "提供夜视能力",
            wx78module_light = "提供发光光环",
            slingshot_frame_bone = "弹药框 +1",
            slingshot_frame_gems = "弹药框 +1\n炮击特效弹药群体范围 3.5",
            slingshot_frame_wagpunk_0 = "蓄力伤害 1~2 倍\n蓄力位面伤害 1~2 倍\n蓄力子弹速度 1~1.25 倍",
            slingshot_handle_voidcloth = "风帽加强绝望石、纯粹恐惧弹药\n伤害 +10%\n位面伤害 +5\n群聚恐怖 +2次",

            --万圣节
            halloweenpotion_health = "每2秒恢复1点生命, 持续 60 秒",
            halloweenpotion_sanity = "每2秒恢复1点精神, 持续 60 秒",
            --大力士
            wolfgang_whistle = "范围: 6 地皮\n随从获得9.5秒双倍伤害\n玩家获得 5 精神增益",
            --弹珠
            slingshotammo_freeze = "冻结目标",
            slingshotammo_poop = "让目标失去仇恨",
            slingshotammo_thulecite = "暗影触手召唤概率 50%",    --math.random() < 0.5
            --棱镜
            lileaves = "-30% 对方攻击力",
            rosorns = "无视对方护甲",
            --海难
            shark_teethhat = "船上精神 +6.6/分钟",
            brainjellyhat = "免科技制作",
            gashat = "防气体毒气",
            armorseashell = "防物理中毒",
        },
        book_hlt = "催熟 %s 株作物",
    },

    special_weapon_notes = {
        templates = {
            spice_salt = "食物血量 +%s%%",
            batbat = "攻击吸血 %s, 精神 %s",
            ruins_bat = "暗影触手几率: %s%%",
            ruinshat = "保护罩几率: %s%%",
        },
    },

    stackable = {
        hints = {
            true_number = "实际数量: ",
        },
    },

    stewer = {
        hints = {
            cookpot = "正在烹饪: ",
            sec = "剩余时间(秒): ",
        },
    },

    support_pillar = {
        hints = {
            durability = "耐久度: ",
            reinforce = "加固: ",
        },
    },

    temperature = {
        hints = {
            temperature = "温度: ",
        },
    },

    thirst = {
        hints = {
            water = "水: ",
            salt = "盐: ",
            sip = "一口: ",
            watergainspeed = "水分增加速度: ",
            water_poisoned = "中毒了！",
        },
    },

    timer = {
        hints = {
            cooldown = "冷却: ",
            just_time = " ",
            timer = "预计: ",
        },
        names = {
            ChildSpawner_RegenPeriod = "生物补充",
            showme_junkyard_restock = "栅栏/机械残骸刷新尝试",
            showme_itemmimic_reveal = "拟态显形",
            --蚁狮Antlion
            wall_cd = "沙墙冷却", rage = '距离发怒', nextrepair = '进行恢复', eat_cd = "修复",
            --乌贼squid
            ink_cooldown = "喷墨冷却", gobble_cooldown = "吞食", --还有：大白鲨
            --中庭for atrium_gate
            destabilizing = "生物重生", destabilizedelay = "大门破坏", cooldown = "召唤冷却",
            --蜂后蜂巢beequeenhive
            hivegrowth1 = "第1阶段", hivegrowth2 = "第2阶段", hivegrowth = "第3阶段", shorthivegrowth = "蜂巢恢复", hiveregen = "蜂蜜再生", firsthivegrowth = "首次增长",
            --蜂后beequeen
            spawnguards_cd = "召唤蜜蜂", focustarget_cd = "号令冲撞",
            --帝王蟹crabking
            spell_cooldown = "咒语冷却", claw_regen_delay1 = "爪子 1", claw_regen_delay2 = "爪子 2", claw_regen_delay3 = "爪子 3", claw_regen_delay4 = "爪子 4", claw_regen_delay5 = "爪子 5", claw_regen_delay6 = "爪子 6", claw_regen_delay7 = "爪子 7", claw_regen_delay8 = "爪子 8", claw_regen_delay9 = "爪子 9", claw_regen_delay10 = "爪子 10", claw_regen_delay11 = "爪子 11", claw_regen_delay12 = "爪子 12", claw_regen_delay13 = "爪子 13", claw_regen_delay14 = "爪子 14", regen_crabking = "恢复", casting_timer = "施法预计", gem_shine = "映射宝石", clawsummon_cooldown = "爪召唤冷却", claw_regen_timer = "唤爪", seastacksummon_cooldown = "沸腾海域", fix_timer = "修复中", heal_cooldown = "修复冷却",
            --树木, 幽灵ghostly_elixirs.lua
            decay = "消失",
            --草蜥蜴grassgekko
            morphing = "生成", growTail = "长草",
            --飞荧光果lightflier_flower.lua, flower_cave.lua
            recharge = "蓄能", turnoff = "释放能量", Pickable_RegenTime = "再生",
            --鱼人王mermking.lua
            hungrytalk_increase_cooldown = "饥饿的对话增加",  hungrytalk_cooldown = "饥饿的谈话",
            --裸鼹鼠蝙蝠molebat.lua
            resetnap = "睡觉", cleannest_timer = "打扫蝠窝", resetallysummon = "召唤同伴", rememberinitiallocation = "标记位置",
            --海象营地的计时器名称：Timer names for warlus_camp:
            walrus = "海象刷新", little_walrus = "小海象刷新", icehound = "冰狗刷新",
            --寄居蟹hermitcrab.lua:
            bottledelay = "扔瓶子", fishingtime = "钓鱼",
            --hermit_grannied plus GUID -- 该词条会动态添加GUID，无法翻译
            --老麦影分身
            obliviate = "契约", --会在该时间后消失，定义为契约会更好
            --旺达, oceanwhirlportal
            closeportal = "传送关闭", closewhirlportal = "传送关闭",
            --邪天翁malbatross.lua:
            sleeping_relocate = "迁移", divetask = "潜水", disengage = "脱离", satiated = "抓鱼", splashdelay = "扑通",
            --蛤蟆toadstool.lua:
            sporebomb_cd = "孢子云", mushroombomb_cd = "蘑菇炸弹", mushroomsprout_cd = "蘑菇树", pound_cd = "蛤蟆蹲", channeltick = "施法等待", channel = "施法",
            --蘑菇toadstool_cap.lua
            darktimer = "中毒", respawndark = "毒菇重生", respawn = "重生",
            --海草waterplant.lua:
            resetcloud = "喷洒花粉", equipweapon = "装备武器",
            --waveyjones.lua:
            laughter = "笑声", reactiondelay = "反应延迟", respawndelay = "重生等待", trappedtimer = "禁锢",
            --熊灌bearger
            GroundPound = "熊抱", Yawn = "给爷睡",
            --克劳斯klaus
            chomp_cd = "撕咬", command_cd = "号令冰火",
            --大白鲨Shark, Shark Boi
            getdistance = "获取距离", minleaptime = "飞跃", calmtime = "冷静", targetboatdelay = "目标", standing_dive_cd = "跃起潜水", torpedo_cd = "旋转鱼蕾",
            --远古箱子sacred_chest.lua
            localoffering = "合成中", localoffering_pst = "提供（pst）",
            --复活的骷髅stalker.lua
            snare_cd = "画地为牢", spikes_cd = "万箭穿心", channelers_cd = "不动如山", minions_cd = "五谷丰登", mindcontrol_cd = "诛邪！",
            --无眼鹿deer.lua
            growantler = "鹿角生长", deercast_cd = "施法冷却",
            --沙拉蝾螈fruit_dragon.lua
            fire_cd = "冒火冷却", panicing = "败走",
            --月台moonbase.lua
            moonchargepre = "感应启动中", mooncharge = "完成转化", mooncharge2 = "打通通道", mooncharge3 = "吸取月能", fullmoonstartdelay = "启动等待",
            --龙蝇dragon fly
            regen_dragonfly = "再生", groundpound_cd = "怒火",
            --天体英雄
            hitsound_cd = "翻滚", roll_cooldown = "震地", summon_cooldown = "精神虚影", summon_cd = "精神虚影", spin_cd = "旋转攻击", spike_cd = "玻璃尖刺", traps_cd = "启迪陷阱", finish_pulse = "完成脉冲", trap_lifetime = "陷阱持续", pulse = "脉冲", runaway_blocker = "逃离",
            --远古守护
            forceleapattack = "跃击", forcebelch = "吐墨", rammed = "撞击", endstun = "结束眩晕", leapattack_cooldown = "弹跳攻击",
            --其他Others:
            repair = "修理", --尘蛾巢穴dustmothden
            dontfacetime = "不正视", --人鱼merm.lua
            growth = "生长", --盐堆saltstack.lua
            lordfruitfly_spawntime = "果蝇", -- farmin_manager.lua
            facetime = "正视", --mermbrain.lua
            regenover = "恢复", --药膏、肥包tillweedsalve.lua, compostwrap.lua, forgetmelots.lua, healthregenbuff.lua
            make_debris = "产生杂物", --杂草抵御weed_defs.lua
            spread = "蔓延", --杂草植物weed_plants.lua
            expire = "持续", --天体探测仪archive_resonator.lua
            drilling = "松土", --耕地机farm_plow.lua
            composting = "生成肥料", --堆肥桶compostingbin.lua
            HatchTimer = "孵化", --鹿鸭蛋mooseegg.lua
            lifespan = "剩余", --海鱼oceanfish.lua
            offeringcooldown = "采摘冷却", --火鸡perd.lua
            rock_ice_change = "冰变化", updatestage = "冰变化", --冰山rock_ice.lua
            lifetime = "生存", --schoolherd.lua
            disperse = "退散", --睡眠云、孢子云sleepcloud.lua, sporecloud.lua, waterplant_pollen.lua, chum_aoe.lua
            extinguish = "距离消失", --唤星stafflight.lua
            transform_cd = "变大冷却", --伯尼bernie_active.lua, bernie_big.lua, bernie_inactive.lua
            taunt_cd = "呵~弱者", --伯尼嘲讽bernie
            buffover = "Buff", --食物BUFF（例如冬季盛宴）foodbuffs.lua, wintersfeastbuff.lua, halloweenpotion_buffs.lua
            resettoss = "跳跃冷却", --一角鲸gnarwail.lua
            revive = "再生", --犬堆hound_corpse.lua
            toot = "释放", --天体裂隙moon_fissure.lua
            training = "训练", --gym.lua (component)
            salt = "舔盐", --saltlicker.lua (component)
            foodspoil = "距离死亡", --陷阱trap.lua (component)
            --巨鹿deerclops
            laserbeam_cd = "激光", auratime = "绝对零度", uppercuttime = "蓄力爪", Freeze = "千里冰封",
            --鹿鸭moose
            DisarmCooldown = "震吼", SuperHop = "跳跃", WantsToLayEgg = "下蛋", TornadoAttack = "召唤旋风",
            explode = "爆炸", --孢子炸弹sporebomb.lua
            selfdestruct = "自爆", --熔岩虫stalker_minions.lua, lavae.lua
            self_combustion = "持续", --漂浮灯笼miniboatlantern.lua
            despawn_timer = "契约", --召唤猪猪pigelitefighter.lua
            rotting = "枯萎", --农作物plant_normal.lua
            grow = "种苗", --树、石果planted_tree.lua, rock_avocado_fruit.lua
            remove = "消除", --fishschoolspawnblocker.lua
            Spawner_SpawnDelay = "生成", --pighouse
            blink = "闪烁", flamethrower_cd = "极寒冰焰", ash = "燃尽",
            infest_cd = "感染冷却",
            disappear = "消失", errode = "消失",
            --机器人扫描仪
            toplightflash_tick = "正在扫描", onsucceeded_flashtick = "完成捕获", onsucceeded_timeout = "捕获冷却", chargeregenupdate = "电量增加", ANNOUNCE_WX_SCANNER_NEW_FOUND = "宣布新发现",
            --植物人契约
            finish_transformed_life = "契约",
            --水中木群落
            lookforfish = "出巡", eat_cooldown = "抓鱼冷却", investigating = "巡视中", enriched_cooldown = "养分吸收", shed = "脱落", facetarget = "对视", flotsamgenerator_sink = "沉没", cocoon_regrow_check = "虫茧再生", regrow_oceantreenut = "无花果种子再生",
            -- 月亮码头
            startportalevent = "事件启动", fireportalevent = "事件发生中", spawnportalloot_tick = "生成物品", right_of_passage = "通行证生效", hit = "攻击", refreshwares = "更新商品",
            --泰拉
            summon_delay = "正在召唤", warning = "预警", spawneyes_cd = "生成小眼", leash_cd = "施展法术", charge_cd = "冲撞",
            --暗影与月亮阵营
            targetswitched = "目标切换", attack_cooldown = "攻击冷却", idletimer = "柱立时间", try_crystals = "正在扩张",trynextstage = "下一阶段", seedmiasma = "溶合暗影", close = "裂隙关闭", jump_cooldown = "跳跃攻击", chase_tick = "分裂", finish_spawn = "完成生成", start_explosion = "爆炸", spawn_delay = "生成延迟", start_ball_growing = "膨胀", stalk_cd = "缓行", roar_cd = "咆哮", loot_spawn_cd = "再次生成", push_sleep_anim = "睡眠", expiretime = "失效时间", quickjump_cd = "快速跳跃", stunned = "虚弱", active_time = "活跃", supernova_cd = "超新星", erode_timer = "消失", teleportcd = "瞬移", opticblastcd = "冲击波", portalcd = "传送门", bouldercd = "巨石", dashcd = "冲撞", chompcd = "咀嚼", missiles_cd = "导弹", orbitalstrike_cd = "轨道打击", tantrum_cd = "狂怒", hackdrones_cd = "无人机入侵",
            --神话
            growup = "成长", light = "灯光剩余", peach = "桃子剩余", blackbear = "黑风刷新", despawn = "消失", flyaway = "飞走", goaway = "离开", cd = "冷却", myth_nian_timer = "年兽", nian_leave = "年兽占据", bomb_cd = "腐败云", bombboom = "腐败云引爆", nian_noclose = "不打烊", nian_killed = "商品打折", timeover = "契约", yj_spear_elec = "充能",
            TreeDance = "树舞", --大小生物
            --海难
            startsink = "沉没", go_home_delay = "回家", SPIKE = "长刺", Run = "撕咬", --run似乎是攻击行为
            --不妥协
            regrow = "再生", passedby = "经过", infest =  "蛀虫", vomit_time = "呕吐", unelectrify = "放电", electrify = "充电中", scoutingparty = "侦察队", stumptime = "距离变异", pounce = "猛扑", mortar = "吐丝", RockThrow = "投掷", glassshards = "碎片攻击", summoncrystals = "召唤水晶", defusetime = "破碎", natural_death = "距离死亡", remoss = "蚜虫", podreset = "种荚恢复", refill = "重新填充", SpitCooldown = "投掷",--海象,蜘蛛女王
            --棱镜
            axeuppercut_cd = "斧头上挥", heavyhack_cd = "重劈", callforlightning_cd = "雷电招来", rangesplash_cd = "飞电/突击", flashwhirl_cd = "闪电旋风", dehydration = "脱水腐烂", birddeath = "玄鸟重生", birth = "破壳", state1 = "孵化 1 阶", state2 = "孵化 2 阶", state3 = "孵化 3 阶", taunt = "魔音绕梁", caw = "花寄语", flap = "羽乱舞", flap_pre = "羽乱舞pre", eye = "同目同心", revolt = "反抗热涌", moonsurge = "月耀涌动", fallenleaf = "掉落", swallow = "吞食", lure = "诱捕",
            --富贵(定时器名称太长了, 占用太多行, 放弃)
            evergreenpluckabletimer = "采摘冷却", beehivepluckabletimer = "蜂蜜再生", beequeenhivegrownpluckabletimer = "偷取图纸冷却",
        },
        _in = " 大约 ",
        spawn_in = "刷新: ",
    },

    tool = {
        hints = {
            effectiveness = "效率: ",
        },
    },

    tradable = {
        hints = {
            trade_gold = "价值金块: ",
            trade_rock = "价值石头: ",
        },
    },

    volcano = {
        hints = {
            trade_volcano = "火山献祭: ",
            volcano_erupt = "距离喷发: ",
            volcano_erupting = "火山喷发中",
        },
    },

    waterproofer = {
        hints = {
            waterproof = "防水: ",
        },
    },

    weapon = {
        hints = {
            dmg = "伤害: ",
            range = "范围: ",
            power = "造成伤害: ",
            dmg_bonus = "伤害: ",
            aoe = "群伤: ",
            basedmg = "位面伤害: ",
        },
        templates = {
            dmg_with_resist = "%s %s ( 对位面抵抗: %s )",
        },
    },

    weighable = {
        hints = {
            weight = "重量:",
        },
    },

    winter_tree = {
        templates = {
            winter_gift_ready = "可以打开礼物",
            winter_gift_wait = "还差 %s 天可以打开礼物",
        },
    },

    world_gauge = {
        hints = {
            precipitationrate = "世界雨: ",
            wetness = "世界湿润: ",
        },
        templates = {
            rain_start = "预计降雨: %s 后",
            rain_start_unknown = "预计降雨: 暂无法预测",
            rain_stop = "预计停雨: %s 后",
            frog_moisture_enough = "青蛙雨: 水分条件满足",
            frog_moisture_low = "青蛙雨: 水分不足",
            frog_start = "青蛙雨预计开始于: %s 后",
            frog_stop = "青蛙雨预计停止于: %s 后",
        },
    },

    wx78_modules = {
        templates = {
            wx78_healthpertick = "生命恢复: +%s / %s 秒",
            wx78_hot = "食物腐烂速度: +%s%%",
            maxhealth = "最大生命值 +%s",
            maxsanity = "最大精神值 +%s",
            maxhunger = "最大饥饿值 +%s",
            wx78_hot_cold = "食物腐烂速度: %s%%",
            wx78_cold3 = "潮湿高于 %s%% 产生冰块",
        },
    },
}