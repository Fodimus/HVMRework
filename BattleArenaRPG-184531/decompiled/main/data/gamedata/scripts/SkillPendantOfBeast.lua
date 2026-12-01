local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 10

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = A1_2.battle_initial_time
  if not L4_2 then
    L4_2 = L3_2.time
    L4_2 = L4_2 + A2_2
    A1_2.battle_initial_time = L4_2
  end
  L4_2 = A1_2.battle_initial_time
  L5_2 = L3_2.time
  L4_2 = L4_2 - L5_2
  L5_2 = L0_1
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.unit
  L3_2 = ipairs
  L4_2 = L2_2.skill_list
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = L7_2.def
    L10_2 = {}
    L11_2 = L7_2.def
    L11_2 = L11_2.vampirev_p
    if not L11_2 then
      L11_2 = 0
    end
    L12_2 = A1_2.def
    L12_2 = L12_2.VAMPIREV
    L11_2 = L11_2 + L12_2
    L10_2.vampirev_p = L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.def = L8_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.unit
  L3_2 = ipairs
  L4_2 = L2_2.skill_list
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = L7_2.def
    L10_2 = {}
    L11_2 = math
    L11_2 = L11_2.max
    L12_2 = L7_2.def
    L12_2 = L12_2.vampirev_p
    if not L12_2 then
      L12_2 = 0
    end
    L13_2 = A1_2.def
    L13_2 = L13_2.VAMPIREV
    L12_2 = L12_2 - L13_2
    L13_2 = 0
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.vampirev_p = L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.def = L8_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.unit
  L3_2 = common
  L3_2 = L3_2.wraptable
  L4_2 = assert
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.buff
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2.time = L6_2
  L5_2.not_need_mod = true
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = L2_2
  L7_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L3_2.time
  L4_2.timer = L5_2
  L5_2 = override_method
  L6_2 = L4_2.on_added
  L7_2 = L2_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.on_added = L5_2
  L5_2 = override_method
  L6_2 = L4_2.on_removed
  L7_2 = L3_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.on_removed = L5_2
  L5_2 = override_method
  L6_2 = L4_2.is_conflict_invulnerable
  L7_2 = L4_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.is_conflict_invulnerable = L5_2
  L5_2 = override_method
  L6_2 = L4_2.is_conflict_invincible
  L7_2 = L4_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.is_conflict_invincible = L5_2
  L6_2 = L2_2
  L5_2 = L2_2.add_buff
  L7_2 = L4_2
  L8_2 = L2_2
  L5_2(L6_2, L7_2, L8_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroVoodoo_epic_1_Sp3_Explosion
  L3_2(L4_2, L5_2)
end

L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.preload_resources
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.preload_resources = L8_1
L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.update
L10_1 = L1_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.update = L8_1
L7_1 = relic
L8_1 = {}
L9_1 = {}
L9_1.time = 0.5
L9_1.name = "wait"
L10_1 = {}
L10_1.time = 0
L10_1.name = "activate"
L10_1.on_start = L5_1
L8_1[1] = L9_1
L8_1[2] = L10_1
L7_1.stages = L8_1
