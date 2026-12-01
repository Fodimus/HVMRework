local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = 0.5

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.is_alive
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.hp
    L4_2 = A1_2.unit
    L4_2 = L4_2.attribs
    L4_2 = L4_2.HP
    L3_2 = L3_2 / L4_2
    L4_2 = L0_1
    if L3_2 <= L4_2 then
      L4_2 = A1_2.active_in_battle
      if not L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.activate
        L4_2(L5_2)
      end
    end
  end
end

function L2_1(A0_2, A1_2)
  return
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.make_visible
    L4_2 = {}
    L4_2.alpha = 1
    L4_2.time = 0.5
    L2_2(L3_2, L4_2)
  end
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_hide_hp
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.funnel_effect_22
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.funnel_effect_22
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.search_all_targets
  L4_2 = A0_2.unit
  L4_2 = L4_2.opp_camp
  L5_2 = {}
  L5_2.enchanted = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = false
    L10_2 = L8_2.buff_effects
    L10_2 = L10_2.imprisonment
    if not L10_2 then
      L11_2 = L8_2
      L10_2 = L8_2.is_hexed
      L10_2 = L10_2(L11_2)
      if not L10_2 then
        goto lbl_22
      end
    end
    L9_2 = true
    ::lbl_22::
    if not L9_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L3_2
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_random_target
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L6_2 = L4_2
  L5_2 = L4_2.is_invulnerable
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L4_2
    L5_2 = L4_2.add_invulnerable_popup
    L5_2(L6_2)
    return
  end
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = assert
  L7_2 = A0_2.def
  L7_2 = L7_2.skill
  L7_2 = L7_2.buff
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L9_2 = A0_2
  L8_2 = A0_2.get_arg0
  L8_2 = L8_2(L9_2)
  L7_2.time = L8_2
  L7_2.not_need_mod = true
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = Buff
  L6_2 = L6_2.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = A0_2.unit
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L5_2.time
  L6_2.timer = L7_2
  L7_2 = L4_2.delegate
  if L7_2 then
    L7_2 = L4_2.delegate
    L8_2 = L7_2
    L7_2 = L7_2.make_visible
    L9_2 = {}
    L9_2.alpha = 0
    L9_2.time = 0.5
    L7_2(L8_2, L9_2)
  end
  L8_2 = L4_2
  L7_2 = L4_2.add_hide_hp
  L7_2(L8_2)
  L7_2 = L4_2.battle
  L7_2 = L7_2.delegate
  if L7_2 then
    L7_2 = L4_2.battle
    L7_2 = L7_2.delegate
    L8_2 = L7_2
    L7_2 = L7_2.add_effect
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L10_2 = L10_2.Owl_funnel
    L9_2.def = L10_2
    L10_2 = L4_2.position
    L9_2.origin = L10_2
    L10_2 = L4_2.direction
    L9_2.dir = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L4_2.funnel_effect_22 = L7_2
  end
  L7_2 = override_method
  L8_2 = L6_2.on_removed
  L9_2 = L3_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.on_removed = L7_2
  L7_2 = override_method
  L8_2 = L6_2.on_added
  L9_2 = L2_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.on_added = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.apply_buff
  L9_2 = L4_2
  L10_2 = L6_2
  L7_2(L8_2, L9_2, L10_2)
end

function L5_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.Owl_funnel
  L3_2(L4_2, L5_2)
end

L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.preload_resources
L9_1 = L5_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.preload_resources = L7_1
L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.update
L9_1 = L1_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.update = L7_1
L6_1 = relic
L7_1 = {}
L8_1 = {}
L8_1.time = 0.5
L8_1.name = "wait"
L9_1 = {}
L9_1.time = 0
L9_1.name = "activate"
L9_1.on_start = L4_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.stages = L7_1
