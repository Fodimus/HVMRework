local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 0.5
L1_1 = 150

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
  if L4_2 <= L5_2 and 0 < L4_2 then
    L5_2 = relic
    L5_2 = L5_2.active_in_battle
    if not L5_2 then
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
  end
  return L3_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L2_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2.thrown_unit
  if L3_2 then
    L4_2 = A1_2.unit
    L5_2 = #L3_2
    L6_2 = 1
    L7_2 = -1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = L3_2[L8_2]
      L10_2 = L9_2.knock_up_time
      if L10_2 <= 0.1 then
        L11_2 = L9_2
        L10_2 = L9_2.add_effect
        L12_2 = {}
        L13_2 = Defs
        L13_2 = L13_2.effects
        L13_2 = L13_2.by_name
        L13_2 = L13_2.HeroFrozenHeart_Atk_Explosion
        L12_2.def = L13_2
        L12_2.external = true
        L10_2(L11_2, L12_2)
        L10_2 = common
        L10_2 = L10_2.wraptable
        L11_2 = assert
        L12_2 = A1_2.def
        L12_2 = L12_2.skill
        L12_2 = L12_2.buff
        L11_2 = L11_2(L12_2)
        L12_2 = {}
        L14_2 = A1_2
        L13_2 = A1_2.get_arg0
        L13_2 = L13_2(L14_2)
        L12_2.time = L13_2
        L12_2.not_need_mod = true
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = Buff
        L11_2 = L11_2.create
        L12_2 = L10_2
        L13_2 = L9_2
        L14_2 = L4_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L13_2 = L9_2
        L12_2 = L9_2.add_buff
        L14_2 = L11_2
        L15_2 = L4_2
        L12_2(L13_2, L14_2, L15_2)
        L12_2 = table
        L12_2 = L12_2.remove
        L13_2 = L3_2
        L14_2 = L8_2
        L12_2(L13_2, L14_2)
      end
    end
    L5_2 = #L3_2
    if L5_2 == 0 then
      A1_2.update_all_time = false
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2.unit
  A0_2.update_all_time = true
  L3_2 = {}
  A0_2.thrown_unit = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.add_effect
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.animation_HeroFrost_sp3_explosion
  L5_2.def = L6_2
  L5_2.external = true
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L5_2 = L2_2.opp_camp
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = Engine
    L9_2 = L9_2.calc_distance_sq
    L10_2 = L8_2.position
    L11_2 = L2_2.position
    L9_2 = L9_2(L10_2, L11_2)
    L9_2 = L9_2 ^ 0.5
    L10_2 = L1_1
    if L9_2 < L10_2 then
      L10_2 = 0.8
      L11_2 = 50
      L12_2 = {}
      L13_2 = 1
      L14_2 = 0
      L12_2[1] = L13_2
      L12_2[2] = L14_2
      L13_2 = L8_2.position
      L13_2 = L13_2[1]
      L14_2 = L2_2.position
      L14_2 = L14_2[1]
      if L13_2 == L14_2 then
        L13_2 = Engine
        L13_2 = L13_2.vec_normalize
        L14_2 = {}
        L15_2 = L2_2.direction
        L16_2 = 0
        L14_2[1] = L15_2
        L14_2[2] = L16_2
        L13_2 = L13_2(L14_2)
        L12_2 = L13_2
      else
        L13_2 = Engine
        L13_2 = L13_2.vec_normalize
        L14_2 = Engine
        L14_2 = L14_2.vec_comp_mult
        L15_2 = {}
        L16_2 = 1
        L17_2 = 0
        L15_2[1] = L16_2
        L15_2[2] = L17_2
        L16_2 = Engine
        L16_2 = L16_2.vec_sub
        L17_2 = L8_2.position
        L18_2 = L2_2.position
        L16_2, L17_2, L18_2 = L16_2(L17_2, L18_2)
        L14_2, L15_2, L16_2, L17_2, L18_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
        L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
        L12_2 = L13_2
      end
      L14_2 = L8_2
      L13_2 = L8_2.knock_up
      L15_2 = L10_2
      L16_2 = Engine
      L16_2 = L16_2.vec_mult
      L17_2 = L12_2
      L18_2 = L11_2
      L16_2, L17_2, L18_2 = L16_2(L17_2, L18_2)
      L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A0_2.thrown_unit
      L15_2 = L8_2
      L13_2(L14_2, L15_2)
    end
  end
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
  L5_2 = L5_2.animation_HeroFrost_sp3_explosion
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroFrozenHeart_Atk_Explosion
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
L9_1 = L9_1.apply_start_change
L10_1 = L3_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.apply_start_change = L8_1
L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.update
L10_1 = L4_1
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
