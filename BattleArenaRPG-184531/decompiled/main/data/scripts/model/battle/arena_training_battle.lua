local L0_120086 = require, "utils.common"
local L0_120086, L1_120087 = L0_120086("utils.common"), "utils.common"
L1_120087 = require
local L1_120087, L2_120088 = L1_120087("model.battle.pvp_battle"), "model.battle.pvp_battle"
L2_120088 = require
local L2_120088, L3_120089 = L2_120088("model.defs"), "model.defs"
L3_120089 = require
local L3_120089, L4_120090 = L3_120089("model.random"), "model.random"
L4_120090 = require
local L4_120090, L5_120091 = L4_120090("model.constants"), "model.constants"
L5_120091 = require
local L5_120091, L6_120092 = L5_120091("model.battle.unit"), "model.battle.unit"
L6_120092 = require
L6_120092 = L6_120092("model.battle.hero")
local L7_120093 = L0_120086.class, L5_120091
L7_120093 = L7_120093(L5_120091)

function L7_120093._init(A0_120096, A1_120097)
  local L2_120098 = L7_120093.baseclass._init, A0_120096
  local L3_120099 = A0_120096, A1_120097
  local L4_120100 = A1_120097, {estimate_rank = false, estimate_skill = true}
  L2_120098(L3_120099, L4_120100, {estimate_rank = false, estimate_skill = true})
  local L5_120101 = {estimate_rank = false, estimate_skill = true}
  A0_120096.will_cast_manual_skill = true
end

local L8_120094 = L0_120086.class, L1_120087
local L8_120094, L9_120095 = L8_120094(L1_120087), L1_120087

function L9_120095(A0_120102, A1_120103)
  local L2_120104 = A0_120102.rand:wrap()
  local L3_120105, L4_120106 = L2_120104.rand32, L2_120104, true
  L3_120105 = L3_120105(L4_120106, true)
  L4_120106 = L8_120094
  L4_120106 = L4_120106(L3_120089(L3_120105))
  local L5_120107, L6_120108 = L4_120106.load_battle_options, L4_120106
  L5_120107(L6_120108, nil, nil)
  local L7_120109, L8_120110
  L4_120106.random_seed = L3_120105
  L4_120106.start_time = A1_120103
  L4_120106.player_souls = 0
  L4_120106.enemy_souls = 0
  return L4_120106
end

L8_120094.create = L9_120095

function L9_120095(A0_120111, A1_120112)
  local L3_120113 = L8_120094.baseclass._init, A0_120111, A1_120112
  L3_120113(A0_120111, A1_120112)
  local L4_120114 = A0_120111
end

L8_120094._init = L9_120095

function L9_120095(A0_120115)
  local L1_120116 = L8_120094.baseclass.get_log, A0_120115
  local L1_120116, L2_120117 = L1_120116(A0_120115), A0_120115
  L2_120117 = A0_120115.player_souls
  L1_120116.player_souls = L2_120117
  L2_120117 = A0_120115.enemy_souls
  L1_120116.enemy_souls = L2_120117
  return L1_120116
end

L8_120094.get_log = L9_120095

function L9_120095(A0_120118, A1_120119)
  do return L7_120093(A1_120119) end
  local L3_120120 = L7_120093
end

L8_120094.create_right_unit = L9_120095

function L9_120095(A0_120121, A1_120122)
  do return L6_120092(A1_120122) end
  local L3_120123 = L6_120092
end

L8_120094.create_left_unit = L9_120095

function L9_120095(A0_120124, A1_120125)
  local L3_120126 = L8_120094.baseclass.baseclass.end_battle, A0_120124, A1_120125
  L3_120126(A0_120124, A1_120125)
  local L4_120127 = A0_120124
end

L8_120094.end_battle = L9_120095

function L9_120095(A0_120128, A1_120129, A2_120130, A3_120131)
  if A1_120129:is_hero() and not A1_120129.config.is_summoned then
    if A1_120129.self_camp == A0_120128.player_camp then
      A0_120128.enemy_souls = A0_120128.enemy_souls + 1
    else
      A0_120128.player_souls = A0_120128.player_souls + 1
    end
    if A0_120128.delegate then
      A0_120128.delegate:show_soul(A1_120129)
    end
  end
  local L4_120132 = L8_120094.baseclass.baseclass.on_unit_die, A0_120128
  local L6_120133 = A0_120128, A1_120129, A2_120130
  local L7_120134 = A1_120129, A2_120130, A3_120131
  L4_120132(L6_120133, L7_120134, A2_120130, A3_120131)
  local L8_120135 = A2_120130
end

L8_120094.on_unit_die = L9_120095
return L8_120094
