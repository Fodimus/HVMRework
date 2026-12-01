local L0_244432 = require, "utils.common"
local L0_244432, L1_244433 = L0_244432("utils.common"), "utils.common"
L1_244433 = require
L1_244433 = L1_244433("window.fight_stat.new_fight_stat_modal")
local L2_244434 = L0_244432.class, L1_244433
local L2_244434, L3_244435 = L2_244434(L1_244433), L1_244433
L2_244434.name = "depths_chaos_fight_stat_modal"

function L3_244435(A0_244436, A1_244437)
  local L3_244438 = L2_244434.baseclass._init, A0_244436, A1_244437
  L3_244438(A0_244436, A1_244437)
  local L4_244439 = A0_244436
  A0_244436.layout = "ui/fight_stat/depths_chaos_window.layout"
end

L2_244434._init = L3_244435

function L3_244435(A0_244440)
  A0_244440.kill_time = {}
end

L2_244434.setup_kill_events = L3_244435

function L3_244435(A0_244441)
  local L3_244442 = A0_244441.fill_units, A0_244441, A0_244441.hero_units, A0_244441.root
  local L4_244443 = A0_244441, A0_244441.hero_units, A0_244441.root:findWidget("hero_container"), "ui/fight_stat/new_hero_cell.layout"
  local L5_244444 = A0_244441.hero_units, A0_244441.root:findWidget("hero_container"), "ui/fight_stat/new_hero_cell.layout", nil
  local L6_244445 = A0_244441.root:findWidget("hero_container"), "ui/fight_stat/new_hero_cell.layout", nil, "ui/fight_stat/new_pet_cell.layout"
  local L7_244446 = "ui/fight_stat/new_hero_cell.layout", nil, "ui/fight_stat/new_pet_cell.layout", "ui/fight_stat/new_titan_cell.layout"
  L3_244442(L4_244443, L5_244444, L6_244445, L7_244446, nil, "ui/fight_stat/new_pet_cell.layout", "ui/fight_stat/new_titan_cell.layout")
  local L8_244447
end

L2_244434.setup_units_block = L3_244435

function L3_244435(A0_244448)
  A0_244448.root:findWidget("replay").visible = false
  local L1_244449, L2_244450 = A0_244448.root.findWidget, A0_244448.root, "share"
  local L1_244449, L3_244451 = L1_244449(L2_244450, "share"), "share"
  L1_244449.visible = true
end

L2_244434.setup_head_and_bnt = L3_244435
return L2_244434
