local L0_130807, L8_130815 = require, "utils.common"
L0_130807 = L0_130807(L8_130815)
L8_130815 = require
local L8_130815, L2_130809 = L8_130815("model.commands.base"), "model.commands.base"
L2_130809 = require
local L2_130809, L3_130810 = L2_130809("model.defs"), "model.defs"
L3_130810 = require
local L3_130810, L4_130811 = L3_130810("model.hero_equip_class"), "model.hero_equip_class"
L4_130811 = require
local L4_130811, L5_130812 = L4_130811("model.hero"), "model.hero"
L5_130812 = require
L5_130812 = L5_130812("model.constants")
local L6_130813 = L0_130807.class, L8_130815
local L6_130813, L7_130814 = L6_130813(L8_130815), L8_130815
L7_130814 = {}
L7_130814.hero_id = {type = "number"}
L7_130814.equipment_position_id = {type = "number"}
L6_130813.arguments_def = L7_130814

function L7_130814(A0_130816, A1_130817)
  local L3_130818 = L6_130813.baseclass._init, A0_130816, "enchant_max"
  local L4_130819 = A0_130816, "enchant_max", A1_130817
  L3_130818(L4_130819, "enchant_max", A1_130817)
  local L5_130820 = "enchant_max"
end

L6_130813._init = L7_130814

function L7_130814(A0_130821, A1_130822)
  local L2_130823 = A1_130822.data_storage.get, A1_130822.data_storage, "user"
  local L5_130826 = A1_130822.data_storage, "user", "stats", "vip_level"
  L2_130823 = L2_130823(L5_130826, "user", "stats", "vip_level")
  L5_130826 = L5_130812.vip_level_to_enchant_max
  if L2_130823 < L5_130826 then
    L5_130826 = A0_130821.throw
    L5_130826("not enough VIP")
    local L4_130825 = "not enough VIP"
  end
  L5_130826 = A0_130821.args
  L5_130826 = L5_130826.hero_id
  L4_130825 = A0_130821.args
  L4_130825 = L4_130825.equipment_position_id
  local L6_130827 = L4_130811.check_hero_exist, A1_130822, L5_130826
  L6_130827(A1_130822, L5_130826)
  L6_130827 = A1_130822.ds
  L6_130827 = L6_130827.heroes
  L6_130827 = L6_130827[L5_130826]
  local L7_130828 = require("utils.unit_utils"), require("utils.unit_utils").get_team_power, {
    L6_130827:dump()
  }
  local L8_130829 = require("utils.unit_utils").get_team_power({
    L6_130827:dump()
  }), L6_130827.get_equip_id, L6_130827, L4_130825
  if L6_130827:get_equip_id(L4_130825) == 0 then
    local L9_130830 = L6_130827:get_equip_id(L4_130825), A0_130821.throw, "should not do anything as there is no item on given position"
    A0_130821.throw("should not do anything as there is no item on given position")
  end
  if assert(L2_130809.items.by_id[L9_130830], "unknown item id: " .. L9_130830).quality <= 1 then
    local L10_130831 = assert(L2_130809.items.by_id[L9_130830], "unknown item id: " .. L9_130830), A0_130821.throw, "should not do anything as white item cannot be enchanted"
    A0_130821.throw("should not do anything as white item cannot be enchanted")
  end
  local L11_130832, L12_130833 = assert(L2_130809.enchant_levels.by_id[L10_130831.quality]), L6_130827.get_equip_exp, L6_130827, L4_130825
  L12_130833 = L12_130833(L6_130827, L4_130825)
  if L12_130833 == L3_130810.getTotalExp(L9_130830) then
    local L13_130834 = L3_130810.getTotalExp(L9_130830), A0_130821.throw, "should not do anything as item already completely enchanted"
    A0_130821.throw("should not do anything as item already completely enchanted")
  end
  local L14_130835 = L11_130832.one_click_unit_price, math.floor, L13_130834 - L12_130833
  local L15_130836 = math.floor((L13_130834 - L12_130833) * L14_130835 + 0.5), A1_130822.data_storage.get, A1_130822.data_storage, "user"
  local L16_130837 = A1_130822.data_storage:get("user", "resources", "gems"), L7_130828.get_team_power, {
    L6_130827:dump()
  }
  local L17_130838, L18_130839 = L7_130828.get_team_power({
    L6_130827:dump()
  }), A0_130821.emmit_quest_event, A0_130821, "event_enchant_equipment"
  L18_130839(A0_130821, "event_enchant_equipment")
  local L19_130840 = A0_130821
  L18_130839 = A1_130822.ds
  L18_130839 = L18_130839.user
  L18_130839 = L18_130839.stats
  L19_130840 = A1_130822.ds
  L19_130840 = L19_130840.user
  L19_130840 = L19_130840.stats
  L19_130840 = L19_130840.enchant_five_star
  L19_130840 = L19_130840 + 1
  L18_130839.enchant_five_star = L19_130840
end

L6_130813.execute_impl = L7_130814
return L6_130813
