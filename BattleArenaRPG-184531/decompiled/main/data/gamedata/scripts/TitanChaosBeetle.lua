local L0_64593, L1_64594, L2_64595, L3_64596, L4_64597
L0_64593 = {}
L1_64594 = {}
L1_64594.sp1_goal = "Titan1_sp1_explosion"
L0_64593.TitanChaosBeetle = L1_64594
L1_64594 = {}
L1_64594.sp1_goal = "Titan1_epic_1_sp1_explosion"
L0_64593.TitanChaosBeetle_epic_1 = L1_64594

function L1_64594(A0_64602, A1_64603)
  local L2_64604 = A0_64602, A1_64603
  L2_64604(A1_64603)
  local L3_64605 = A1_64603
  L2_64604 = A1_64603.def
  L2_64604 = L2_64604.skelet
  L3_64605 = A1_64603.skills
  L3_64605 = L3_64605.TitanChaosBeetle_ult
  if L3_64605 then
    local L4_64606 = common.wraptable, L3_64605.def
    local L5_64607 = L3_64605.def, {}
    local L8_64610 = {}, Defs.effects.by_name[L0_64593[L2_64604].sp1_goal]
    L8_64610.impact_effect = Defs.effects.by_name[L0_64593[L2_64604].sp1_goal]
    L8_64610.impact_effect_name = L0_64593[L2_64604].sp1_goal
    L4_64606 = L4_64606(L5_64607, L8_64610)
    L3_64605.def = L4_64606
  end
end

function L2_64595(A0_64611, A1_64612, A2_64613, A3_64614)
  local L6_64617
  if not A3_64614 then
    L6_64617 = log
    L6_64617 = L6_64617.error
    L6_64617("need target params")
    local L5_64616 = "need target params"
  end
  L6_64617 = A3_64614.attribs
  L6_64617 = L6_64617.HP
  L6_64617 = L6_64617 or 0
  L5_64616 = A1_64612.def
  L5_64616 = L5_64616.script_args
  L5_64616 = L5_64616[1]
  local L7_64618, L8_64619 = L6_64617 * L5_64616 * 0.01, A1_64612.get_element_coeff, A1_64612, A2_64613
  local L9_64620 = A1_64612, A2_64613, A3_64614
  local L8_64619, L10_64621 = L8_64619(L9_64620, A2_64613, A3_64614), A2_64613
  L9_64620 = L7_64618 * L8_64619
  L10_64621 = 1
  return L9_64620, L10_64621
end

function L3_64596(A0_64622, A1_64623)
  local L2_64624, L3_64625, L4_64626
  L2_64624 = A1_64623.unit
  L2_64624 = L2_64624.attribs
  L2_64624 = L2_64624.HP
  L3_64625 = A1_64623.def
  L3_64625 = L3_64625.script_args
  L3_64625 = L3_64625[1]
  L2_64624 = L2_64624 * L3_64625
  L2_64624 = L2_64624 * 0.01
  L3_64625 = 40
  L4_64626 = L2_64624 * L3_64625
  L4_64626 = L4_64626 * 0.7
  return L4_64626
end

L4_64597 = titan
L4_64597.reset = override_method(titan.reset, L1_64594)
L4_64597 = titan
L4_64597 = L4_64597.skills
L4_64597 = L4_64597.TitanChaosBeetle_ult
if L4_64597 then
  local L8_64601 = L4_64597.register_additional_effect, L4_64597, Defs.effects.by_name[L0_64593[titan.def.skelet].sp1_goal]
  L8_64601(L4_64597, Defs.effects.by_name[L0_64593[titan.def.skelet].sp1_goal])
  L8_64601 = override_method
  L8_64601 = L8_64601(L4_64597.power, L2_64595)
  L4_64597.power = L8_64601
  L8_64601 = override_method
  local L6_64599 = L4_64597.gs_by_damage_type, L3_64596
  local L8_64601, L7_64600 = L8_64601(L6_64599, L3_64596), L3_64596
  L4_64597.gs_by_damage_type = L8_64601
end
