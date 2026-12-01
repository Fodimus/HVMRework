local L0_78137 = require, "utils.common"
local L0_78137, L1_78138 = L0_78137("utils.common"), "utils.common"
L1_78138 = require
local L1_78138, L2_78139 = L1_78138("battle.battle"), "battle.battle"
L2_78139 = require
L2_78139 = L2_78139("client.context")
local L3_78140 = L0_78137.class, L1_78138
local L3_78140, L4_78141 = L3_78140(L1_78138), L1_78138
L4_78141 = require
local L4_78141, L5_78142 = L4_78141("battle.pvp_battle"), "battle.pvp_battle"
L5_78142 = L4_78141.center_background
L3_78140.center_background = L5_78142
L5_78142 = L4_78141.show_soul
L3_78140.show_soul = L5_78142
L5_78142 = L4_78141.get_background_file
L3_78140.get_background_file = L5_78142

function L5_78142(A0_78143, A1_78144)
  local L3_78145 = L3_78140.baseclass._init, A0_78143, A1_78144
  local L4_78146 = A0_78143, A1_78144, false
  L3_78145(L4_78146, A1_78144, false)
  local L5_78147 = A1_78144
end

L3_78140._init = L5_78142

function L5_78142(A0_78148)
  L3_78140.baseclass.load_background(A0_78148)
  A0_78148:center_background()
  local L2_78149 = A0_78148.center_background
end

L3_78140.load_background = L5_78142

function L5_78142(A0_78150)
  local L1_78151 = L2_78139.instance:server_time()
  local L2_78152, L3_78153 = L2_78139.instance.model.user.pvp_arena.get_current_league, L2_78139.instance.model.user.pvp_arena, L1_78151
  local L2_78152, L4_78154 = L2_78152(L3_78153, L1_78151), L1_78151
  return L2_78152
end

L3_78140.get_background_league = L5_78142
return L3_78140
