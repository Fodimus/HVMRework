local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = 0.3
L1_1 = 1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = L0_1
  if L4_2 <= L5_2 then
    L5_2 = relic
    L5_2 = L5_2.active_in_battle
    if not L5_2 then
      L5_2 = relic
      L5_2.cast_after_death = true
      L5_2 = relic
      L5_2.update_all_time = true
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
  end
  return L3_2
end

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L1_2 = A0_2.unit
  L2_2 = L1_2.battle
  L2_2 = L2_2.rand
  L3_2 = L1_2.battle
  L3_2 = L3_2.stage_rect
  L3_2 = L3_2.maxX
  L4_2 = {}
  L6_2 = L2_2
  L5_2 = L2_2.random
  L7_2 = 150
  L8_2 = L3_2 - 150
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L1_2.position
  L6_2 = L6_2[2]
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = L1_2.battle
  L5_2 = L5_2.delegate
  if L5_2 then
    L5_2 = L1_2.battle
    L5_2 = L5_2.delegate
    L6_2 = L5_2
    L5_2 = L5_2.add_effect
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L8_2 = L8_2.HeroMerlin_sp2_explosion
    L7_2.def = L8_2
    L7_2.origin = L4_2
    L8_2 = L1_2.direction
    L7_2.dir = L8_2
    L5_2(L6_2, L7_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.search_all_targets
  L7_2 = L1_2.opp_camp
  L8_2 = {}
  L8_2.enchanted = true
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L5_2[1]
  if not L6_2 then
    return
  end
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L7_2 = A0_2.def
  L7_2 = L7_2.skill
  L7_2 = L7_2.script_args
  L7_2 = L7_2[2]
  L8_2 = A0_2.def
  L8_2 = L8_2.skill
  L8_2 = L8_2.script_args
  L8_2 = L8_2[4]
  L9_2 = common
  L9_2 = L9_2.wraptable
  L10_2 = assert
  L11_2 = A0_2.def
  L11_2 = L11_2.skill
  L11_2 = L11_2.buff
  L10_2 = L10_2(L11_2)
  L11_2 = {}
  L13_2 = A0_2
  L12_2 = A0_2.get_arg0
  L12_2 = L12_2(L13_2)
  L11_2.time = L12_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = ipairs
  L11_2 = L5_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = Engine
    L15_2 = L15_2.calc_distance_sq
    L16_2 = L14_2.position
    L17_2 = L4_2
    L15_2 = L15_2(L16_2, L17_2)
    L15_2 = L15_2 ^ 0.5
    if L8_2 > L15_2 then
      L17_2 = L14_2
      L16_2 = L14_2.is_stable
      L16_2 = L16_2(L17_2)
      if not L16_2 then
        L16_2 = Engine
        L16_2 = L16_2.vec_normalize
        L17_2 = Engine
        L17_2 = L17_2.vec_comp_mult
        L18_2 = {}
        L19_2 = 1
        L20_2 = 0
        L18_2[1] = L19_2
        L18_2[2] = L20_2
        L19_2 = Engine
        L19_2 = L19_2.vec_sub
        L20_2 = L14_2.position
        L21_2 = L1_2.position
        L19_2, L20_2, L21_2, L22_2 = L19_2(L20_2, L21_2)
        L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2)
        L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
        L17_2 = L14_2.position
        L17_2 = L17_2[1]
        L18_2 = L4_2[1]
        if L17_2 == L18_2 then
          L17_2 = Engine
          L17_2 = L17_2.vec_normalize
          L18_2 = {}
          L19_2 = L1_2.direction
          L20_2 = 0
          L18_2[1] = L19_2
          L18_2[2] = L20_2
          L17_2 = L17_2(L18_2)
          L16_2 = L17_2
        end
        L18_2 = L14_2
        L17_2 = L14_2.knock_up
        L19_2 = L7_2
        L20_2 = Engine
        L20_2 = L20_2.vec_mult
        L21_2 = L16_2
        L22_2 = L6_2
        L20_2, L21_2, L22_2 = L20_2(L21_2, L22_2)
        L17_2(L18_2, L19_2, L20_2, L21_2, L22_2)
      end
      L16_2 = Buff
      L16_2 = L16_2.create
      L17_2 = L9_2
      L18_2 = L14_2
      L19_2 = L1_2
      L16_2 = L16_2(L17_2, L18_2, L19_2)
      L18_2 = L14_2
      L17_2 = L14_2.add_buff
      L19_2 = L16_2
      L20_2 = L1_2
      L17_2(L18_2, L19_2, L20_2)
    end
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = relic
  L3_2 = L3_2.need_cast
  if L3_2 then
    L3_2 = relic
    L3_2 = L3_2.need_cast
    if 0 < L3_2 then
      L3_2 = relic
      L3_2 = L3_2.timer
      if L3_2 < 0 then
        L3_2 = A1_2.battle
        L4_2 = L3_2
        L3_2 = L3_2.is_finished
        L3_2 = L3_2(L4_2)
        if not L3_2 then
          L3_2 = L3_1
          L4_2 = relic
          L3_2(L4_2)
          L3_2 = relic
          L4_2 = relic
          L4_2 = L4_2.need_cast
          L4_2 = L4_2 - 1
          L3_2.need_cast = L4_2
          L3_2 = relic
          L4_2 = L1_1
          L3_2.timer = L4_2
        end
      else
        L3_2 = relic
        L4_2 = relic
        L4_2 = L4_2.timer
        L4_2 = L4_2 - A2_2
        L3_2.timer = L4_2
      end
    end
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    A1_2.timer = 0
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L2_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
    L3_2 = override_method
    L4_2 = L2_2.update
    L5_2 = L4_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.update = L3_2
  end
end

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.def
  L2_2 = L2_2.skill
  L2_2 = L2_2.script_args
  L2_2 = L2_2[3]
  A0_2.need_cast = L2_2
end

function L7_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroMerlin_sp2_explosion
  L3_2(L4_2, L5_2)
end

L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.preload_resources
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.apply_start_change
L11_1 = L5_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.apply_start_change = L9_1
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "activate"
L11_1.on_start = L6_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
