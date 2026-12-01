local L0_130653, L8_130661 = require, "utils.common"
L0_130653 = L0_130653(L8_130661)
L8_130661 = require
local L8_130661, L2_130655 = L8_130661("model.commands.base"), "model.commands.base"
L2_130655 = require
local L2_130655, L3_130656 = L2_130655("model.defs"), "model.defs"
L3_130656 = require
local L3_130656, L4_130657 = L3_130656("model.hero"), "model.hero"
L4_130657 = require
local L4_130657, L5_130658 = L4_130657("utils.unit_utils"), "utils.unit_utils"
L5_130658 = require
L5_130658 = L5_130658("model.donated_hero")
local L6_130659 = L0_130653.class, L8_130661
local L6_130659, L7_130660 = L6_130659(L8_130661), L8_130661
L7_130660 = {}
L7_130660.hero_id = {type = "number"}
L7_130660.position = {type = "number"}
L6_130659.arguments_def = L7_130660

function L7_130660(A0_130662, A1_130663)
  local L3_130664 = L6_130659.baseclass._init, A0_130662, "donate_hero"
  local L4_130665 = A0_130662, "donate_hero", A1_130663
  L3_130664(L4_130665, "donate_hero", A1_130663)
  local L5_130666 = "donate_hero"
end

L6_130659._init = L7_130660

function L7_130660(A0_130667, A1_130668)
  local L2_130669, L3_130670
  L2_130669 = A0_130667.args
  L2_130669 = L2_130669.hero_id
  L3_130670 = A0_130667.args
  L3_130670 = L3_130670.position
  if not A1_130668.ds.user:check_area_unlock("guild") then
    A0_130667.throw("fail level requirements")
  end
  if L5_130658.is_exist(A1_130668, L2_130669) then
    A0_130667.throw("hero already in donated_heroes")
  end
  L3_130656.check_hero_exist(A1_130668, L2_130669)
  local L4_130671 = A0_130667.assert, L2_130655.units
  L4_130671 = L4_130671(L2_130655.units.by_id[L2_130669], "unknown hero", {hero_id = L2_130669})
  local L5_130672 = A1_130668.ds.user:get_vip_level_settings()
  L5_130672 = L5_130672.max_mercenary_heroes
  A0_130667.assert(1 <= L3_130670 and L3_130670 <= L5_130672, "slot is unavailable")
  A0_130667.assert(not L0_130653.find(A1_130668.ds.donated_heroes, function(A0_130679)
    local L1_130680, L2_130681
    L1_130680 = A0_130679.position
    L2_130681 = L3_130670
    L1_130680 = L1_130680 == L2_130681
    return L1_130680
  end), "slot is busy")
  A1_130668.data_storage:copy_node2("heroes", L4_130671.id, "donated_heroes", L4_130671.id)
  local L11_130678 = A1_130668.data_storage.copy_node2
  L11_130678 = A1_130668.ds
  L11_130678 = L11_130678.donated_heroes
  L11_130678 = L11_130678[L2_130669]
  L11_130678.donated_at = A1_130668.exec_time
  L11_130678 = A1_130668.ds
  L11_130678 = L11_130678.donated_heroes
  L11_130678 = L11_130678[L2_130669]
  L11_130678.power = L4_130657.get_team_power({
    A1_130668.ds.donated_heroes[L2_130669]:dump()
  })
  L11_130678 = A1_130668.ds
  L11_130678 = L11_130678.donated_heroes
  L11_130678 = L11_130678[L2_130669]
  L11_130678.position = L3_130670
  L11_130678 = A0_130667.emmit_quest_event
  local L7_130674 = A0_130667, "event_donate_hero"
  local L8_130675 = "event_donate_hero", {id = L2_130669}
  L11_130678(L7_130674, L8_130675, {id = L2_130669})
  local L9_130676 = {id = L2_130669}
end

L6_130659.execute_impl = L7_130660
return L6_130659
