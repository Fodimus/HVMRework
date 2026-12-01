local L0_157869 = require, "utils.common"
local L0_157869, L1_157870 = L0_157869("utils.common"), "utils.common"
L1_157870 = require
L1_157870 = L1_157870("model.isometric_battle.skill")
local L2_157871 = L0_157869.class, L1_157870
local L2_157871, L3_157872 = L2_157871(L1_157870), L1_157870

function L3_157872(A0_157873, A1_157874, A2_157875)
  A0_157873.casting = true
  A0_157873.target = A1_157874
  if A2_157875 then
    A0_157873.manual_position = A2_157875
    A0_157873.manual_target = A1_157874
    A0_157873.start_dir = A0_157873.unit.direction
    if A0_157873.unit.direction * (A0_157873.manual_position[1] - A0_157873.unit.position[1]) < 0 then
      A0_157873.unit.direction = A0_157873.unit.direction * -1
    end
  else
    local L3_157876 = A0_157873.select_target, A0_157873, A1_157874
    L3_157876(A0_157873, A1_157874)
  end
  L3_157876 = A0_157873.def
  L3_157876 = L3_157876.cd
  A0_157873.cd_remaining = L3_157876
  L3_157876 = A0_157873.unit
  L3_157876.global_cd = 0
  A0_157873.attack_counter = 0
  L3_157876 = 1
  if A0_157873.phase_list[2] then
    local L7_157880 = A0_157873.unit.battle.rand, A0_157873.unit.battle.rand.random, A0_157873.unit.battle.rand, 1, A0_157873.phase_list
    local L8_157881 = A0_157873.unit.battle.rand.random, A0_157873.unit.battle.rand, 1, #A0_157873.phase_list
    L8_157881 = L8_157881(A0_157873.unit.battle.rand, 1, #A0_157873.phase_list)
    L3_157876 = L8_157881
  end
  L8_157881 = A0_157873
  L7_157880 = A0_157873.start_phase
  L7_157880(L8_157881, L3_157876)
  local L6_157879 = L3_157876
  A0_157873.paused = false
  A0_157873.cast_bonus_atk = nil
end

L2_157871.start = L3_157872

function L3_157872(A0_157882)
  A0_157882.attack_counter = A0_157882.attack_counter + 1
  A0_157882:reset_unit_manually_casting()
  if not A0_157882:on_attack_frame_select_target() then
    return
  end
  A0_157882:do_attack()
  local L2_157883 = A0_157882.do_attack
end

L2_157871.on_attack_frame = L3_157872

function L3_157872(A0_157884, A1_157885, A2_157886)
  local L3_157887, L4_157888, L5_157889
  L3_157887 = A0_157884.def
  L4_157888 = L3_157887.aoe_origin
  L5_157889 = A0_157884.unit
  L5_157889 = L5_157889.direction
  local L6_157890 = A0_157884:is_manual_aoe()
  if L6_157890 then
    L6_157890 = A0_157884.manual_position
    A1_157885 = L6_157890 or A1_157885
  elseif L4_157888 == "self" then
    L6_157890 = A0_157884.unit
    A1_157885 = L6_157890.position
  end
  if not A1_157885 then
    L6_157890 = A0_157884.target
    if L6_157890 then
      L6_157890 = A0_157884.target
      A1_157885 = L6_157890.position
    end
  end
  if not A1_157885 then
    return
  end
  L6_157890 = {
    A1_157885[1] + L3_157887.x_shift * L5_157889,
    A1_157885[2]
  }
  A0_157884:take_effect_on(A0_157884.target, A2_157886)
  if L3_157887.point_effect and A0_157884.unit.battle.delegate then
    local L7_157891, L8_157892 = A0_157884.unit.battle.delegate.add_effect, A0_157884.unit.battle.delegate, {
      def = L3_157887.point_effect,
      origin = L6_157890,
      dir = A0_157884.unit.direction
    }
    local L10_157894 = {
      def = L3_157887.point_effect,
      origin = L6_157890,
      dir = A0_157884.unit.direction
    }
    L7_157891(L8_157892, L10_157894)
  end
end

L2_157871.take_effect_at = L3_157872

function L3_157872(A0_157895, A1_157896, A2_157897)
  local L5_157900, L6_157901
  A2_157897 = A2_157897 or A0_157895.unit
  L5_157900 = assert
  L6_157901 = A2_157897
  L5_157900(L6_157901)
  L5_157900 = assert
  L6_157901 = A1_157896
  L5_157900(L6_157901)
  L6_157901 = A1_157896
  L5_157900 = A1_157896.is_alive
  L5_157900 = L5_157900(L6_157901)
  if not L5_157900 then
    L5_157900 = false
    return L5_157900
  end
  L5_157900 = A0_157895.unit
  L6_157901 = A0_157895.def
  local L7_157902 = L6_157901.damage_type, L0_157869.iif, L6_157901.affect_mp, "mp"
  if L7_157902 ~= 0 then
    local L8_157903, L9_157904 = L0_157869.iif(L6_157901.affect_mp, "mp", "hp"), 0, A0_157895.get_damage, A0_157895, A1_157896
    local L10_157905 = A0_157895.get_damage, A0_157895, A1_157896, L7_157902
    local L11_157906 = A0_157895, A1_157896, L7_157902, L8_157903
    local L12_157907 = A1_157896, L7_157902, L8_157903, L5_157900
    local L13_157908 = L7_157902, L8_157903, L5_157900, 1
    local L10_157905, L14_157909 = L10_157905(L11_157906, L12_157907, L13_157908, L8_157903, L5_157900, 1), L8_157903
    L9_157904 = L10_157905
  end
  L10_157905 = true
  L11_157906 = L9_157904
  return L10_157905, L11_157906
end

L2_157871.take_effect_on = L3_157872

function L3_157872(A0_157910, A1_157911, A2_157912, A3_157913, A4_157914, A5_157915)
  local L6_157916, L7_157917 = A1_157911.take_damage, A1_157911, {
    amount = A1_157911.hp,
    damage_type = A2_157912,
    field = A3_157913,
    source = A4_157914,
    crit_mod = A5_157915,
    ult = A0_157910.def.manual,
    aoe = A0_157910.def.aoe_form
  }
  L6_157916, L7_157917 = L6_157916(L7_157917, {
    amount = A1_157911.hp,
    damage_type = A2_157912,
    field = A3_157913,
    source = A4_157914,
    crit_mod = A5_157915,
    ult = A0_157910.def.manual,
    aoe = A0_157910.def.aoe_form
  })
  if L6_157916 then
    local L8_157918, L9_157919 = A4_157914.notify_get_damage, A4_157914, A1_157911
    local L10_157920 = A1_157911, L6_157916
    L8_157918(L9_157919, L10_157920, L6_157916)
    local L11_157921 = L6_157916
  end
  return L6_157916
end

L2_157871.get_damage = L3_157872
return L2_157871
