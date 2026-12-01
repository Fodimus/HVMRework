local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "model.battle.buffs.fear"
L0_1 = L0_1(L1_1)

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2
  L1_2 = A0_2.get_affected_camp
  L3_2 = A0_2.self_camp
  L4_2 = {}
  L4_2.summoned_check = true
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_random_target
  L4_2 = L1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  if not L4_2 then
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_affected_camp
  L7_2 = L4_2.opp_camp
  L8_2 = {}
  L8_2.enchanted = true
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = common
    L11_2 = L11_2.wraptable
    L12_2 = assert
    L13_2 = A0_2.relic_def
    L13_2 = L13_2.skill
    L13_2 = L13_2.buff
    L12_2 = L12_2(L13_2)
    L13_2 = {}
    L15_2 = A0_2
    L14_2 = A0_2.get_arg0
    L14_2 = L14_2(L15_2)
    L13_2.time = L14_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L0_1.create
    L13_2 = L11_2
    L14_2 = L10_2
    L15_2 = L4_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L14_2 = L10_2
    L13_2 = L10_2.add_buff
    L15_2 = L12_2
    L16_2 = L4_2
    L13_2(L14_2, L15_2, L16_2)
    L13_2 = common
    L13_2 = L13_2.wraptable
    L14_2 = assert
    L15_2 = Defs
    L15_2 = L15_2.buffs
    L15_2 = L15_2.by_id
    L16_2 = A0_2.relic_def
    L16_2 = L16_2.skill
    L16_2 = L16_2.script_args
    L16_2 = L16_2[1]
    L15_2 = L15_2[L16_2]
    L14_2 = L14_2(L15_2)
    L15_2 = {}
    L16_2 = L10_2.attribs
    L16_2 = L16_2.MAGIC_RESISTANCE
    L16_2 = -L16_2
    L15_2.MAGIC_RESISTANCE = L16_2
    L17_2 = A0_2
    L16_2 = A0_2.get_arg0
    L16_2 = L16_2(L17_2)
    L15_2.time = L16_2
    L13_2 = L13_2(L14_2, L15_2)
    L11_2 = L13_2
    L13_2 = Buff
    L13_2 = L13_2.create
    L14_2 = L11_2
    L15_2 = L10_2
    L16_2 = L4_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L12_2 = L13_2
    L14_2 = L10_2
    L13_2 = L10_2.add_buff
    L15_2 = L12_2
    L16_2 = L4_2
    L13_2(L14_2, L15_2, L16_2)
    L14_2 = L10_2
    L13_2 = L10_2.add_effect
    L15_2 = {}
    L16_2 = Defs
    L16_2 = L16_2.effects
    L16_2 = L16_2.by_name
    L16_2 = L16_2.HeroGryphon_epic_9_sp2
    L15_2.def = L16_2
    L15_2.loop_off = true
    L13_2(L14_2, L15_2)
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_affected_camp
  L5_2 = A1_2.self_camp
  L6_2 = {}
  L6_2.summoned_check = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A1_2
  L4_2 = A1_2.get_random_target
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  if L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.is_alive
    L7_2 = L7_2(L8_2)
    if L7_2 then
      goto lbl_21
    end
  end
  do return end
  ::lbl_21::
  L7_2 = A2_2.self_camp
  L8_2 = L6_2.self_camp
  L7_2 = A2_2.config
  L7_2 = L7_2.is_summoned
  L7_2 = L7_2 == L8_2 and L7_2
  if L7_2 then
    L9_2 = A1_2
    L8_2 = A1_2.activate
    L8_2(L9_2)
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L1_1
  L3_2 = A1_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroGryphon_epic_9_sp2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroDeathAngel_epic_2_sp2_goal
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroJackVlad_sp3
  L3_2(L4_2, L5_2)
end

L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.preload_resources
L8_1 = L4_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.preload_resources = L6_1
L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.on_unit_die
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.on_unit_die = L6_1
L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.apply
L8_1 = L3_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.apply = L6_1
