local L0_78113, L4_78117 = require, "utils.common"
L0_78113 = L0_78113(L4_78117)
L4_78117 = require
local L4_78117, L2_78115 = L4_78117("client.context"), "client.context"
L2_78115 = require
local L2_78115, L3_78116 = L2_78115("model.battle.islands_battle"), "model.battle.islands_battle"
L3_78116 = L0_78113.class
local L5_78118 = require("battle.headless_battle")
L3_78116 = L3_78116(L5_78118, require("battle.headless_battle"))

function L5_78118(A0_78119, A1_78120, A2_78121)
  L3_78116.baseclass._init(A0_78119)
  if A1_78120.place_id then
    A0_78119.revenge = true
  end
  A0_78119.mechanics = "islands"
  A0_78119.data = A1_78120
  A0_78119.battle = A0_78119
  local L3_78122 = require("scenes.islands_revenge_battle_scene")
  if not A0_78119.revenge or not require("scenes.islands_revenge_battle_scene") then
    L3_78122 = require
    local L3_78122, L4_78123 = L3_78122("scenes.islands_battle_scene"), "scenes.islands_battle_scene"
  end
  L4_78123 = L3_78122.stat_result
  A0_78119.stat_result = L4_78123
  L4_78123 = L3_78122.stat_rewards
  A0_78119.stat_rewards = L4_78123
  L4_78123 = L3_78122.get_stat_data
  A0_78119.get_stat_data = L4_78123
  L4_78123 = L3_78122.get_stat_mechanics
  A0_78119.get_stat_mechanics = L4_78123
  L4_78123 = L3_78122.get_stat_mechanics_robbery
  A0_78119.get_stat_mechanics_robbery = L4_78123
  L4_78123 = L3_78122.get_enemy_user_uid
  A0_78119.get_enemy_user_uid = L4_78123
  L4_78123 = L3_78122.get_enemy_stat_uid
  A0_78119.get_enemy_stat_uid = L4_78123
  L4_78123 = L3_78122.get_attacked_mine_level
  A0_78119.get_attacked_mine_level = L4_78123
end

L3_78116._init = L5_78118

function L5_78118(A0_78124)
  local L4_78128 = L1_78114.instance.server_time
  L4_78128 = L4_78128(L1_78114.instance)
  local L2_78126, L3_78127 = A0_78124:get_units_data()
  local L5_78129 = L2_78115.create, L2_78126, L3_78127
  local L6_78130 = L2_78126, L3_78127, L4_78128
  local L7_78131 = L3_78127, L4_78128, L1_78114.instance
  L5_78129 = L5_78129(L6_78130, L7_78131, L4_78128, L1_78114.instance)
  A0_78124.model = L5_78129
  L6_78130 = A0_78124.revenge
  if L6_78130 then
    L5_78129.revenge = true
    L6_78130 = A0_78124.data
    L6_78130 = L6_78130.place_id
    L5_78129.place_id = L6_78130
  end
end

L3_78116.init_battle = L5_78118

function L5_78118(A0_78132, A1_78133)
  do return L1_78114.instance.model.islands_heroes[A1_78133]:dump() end
  local L3_78134 = L1_78114.instance.model.islands_heroes[A1_78133].dump
end

L3_78116.dump_unit = L5_78118

function L5_78118(A0_78135)
  L3_78116.baseclass.on_end(A0_78135)
  local L2_78136 = L3_78116.baseclass.on_end
end

L3_78116.on_end = L5_78118
return L3_78116
