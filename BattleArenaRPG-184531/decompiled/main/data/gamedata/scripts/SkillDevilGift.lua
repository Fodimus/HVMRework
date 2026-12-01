local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = 0.75
L1_1 = 4190
L2_1 = 4189
L3_1 = require
L4_1 = "model.battle.area"
L3_1 = L3_1(L4_1)

function L4_1(A0_2, A1_2, A2_2)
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
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
  end
  return L3_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L4_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = A1_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = nil
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A1_2.affected_unit
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L5_2
    L7_2 = L5_2.remove_buff
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.time
  if L3_2 <= 0 then
    L4_2 = A1_2
    L3_2 = A1_2.terminate
    L3_2(L4_2)
    return
  end
  L3_2 = A1_2.caster
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L6_2 = A1_2.affected_camp
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = Engine
    L8_2 = L8_2.calc_distance_sq
    L9_2 = L7_2.position
    L10_2 = A1_2.position
    L8_2 = L8_2(L9_2, L10_2)
    L8_2 = L8_2 ^ 0.5
    L9_2 = A1_2.aoe
    if L8_2 < L9_2 then
      L9_2 = A1_2.affected_unit
      L9_2 = L9_2[L7_2]
      if L9_2 then
        goto lbl_72
      end
      L9_2 = L7_2.self_camp
      L10_2 = A1_2.caster
      L10_2 = L10_2.opp_camp
      if L9_2 == L10_2 then
        L9_2 = A1_2.debuff
        if L9_2 then
          goto lbl_40
        end
      end
      L9_2 = A1_2.buff
      ::lbl_40::
      L10_2 = Buff
      L10_2 = L10_2.create
      L11_2 = L9_2
      L12_2 = L7_2
      L13_2 = L3_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L10_2.area = A1_2
      L11_2 = override_method
      L12_2 = L10_2.on_added
      L13_2 = L6_1
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.on_added = L11_2
      L11_2 = override_method
      L12_2 = L10_2.on_removed
      L13_2 = L7_1
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.on_removed = L11_2
      L12_2 = L7_2
      L11_2 = L7_2.add_buff
      L13_2 = L10_2
      L14_2 = A1_2.unit
      L11_2(L12_2, L13_2, L14_2)
      L11_2 = A1_2.affected_unit
      L11_2[L7_2] = L10_2
    else
      L9_2 = A1_2.affected_unit
      L9_2 = L9_2[L7_2]
      if L9_2 then
        L10_2 = L7_2
        L9_2 = L7_2.remove_buff
        L11_2 = A1_2.affected_unit
        L11_2 = L11_2[L7_2]
        L9_2(L10_2, L11_2)
      end
    end
    ::lbl_72::
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.unit
  L3_2 = common
  L3_2 = L3_2.copy
  L4_2 = L2_2.position
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = Constants
  L5_2 = L5_2.camp
  L5_2 = L5_2.both
  L4_2.affected_camp = L5_2
  L4_2.position = L3_2
  L4_2.effect = "HeroAlien#animation_HeroAlien_sp1_aura"
  L4_2.effect_scale = 0.15
  L4_2.interval = 1
  L6_2 = A0_2
  L5_2 = A0_2.get_arg0
  L5_2 = L5_2(L6_2)
  L4_2.time = L5_2
  L4_2.z = -1
  L5_2 = {}
  L6_2 = {}
  L7_2 = 0
  L8_2 = 0
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.velocity = L6_2
  L5_2.caster = L2_2
  L5_2.aoe = 200
  L6_2 = Defs
  L6_2 = L6_2.buffs
  L6_2 = L6_2.by_id
  L7_2 = L1_1
  L6_2 = L6_2[L7_2]
  L5_2.buff = L6_2
  L6_2 = Defs
  L6_2 = L6_2.buffs
  L6_2 = L6_2.by_id
  L7_2 = L2_1
  L6_2 = L6_2[L7_2]
  L5_2.debuff = L6_2
  L6_2 = {}
  L5_2.affected_unit = L6_2
  L6_2 = Constants
  L6_2 = L6_2.camp
  L6_2 = L6_2.both
  L5_2.affected_camp = L6_2
  L6_2 = L3_1.create
  L7_2 = L2_2
  L8_2 = L4_2
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = override_method
  L8_2 = L6_2.update
  L9_2 = L9_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.update = L7_2
  L7_2 = override_method
  L8_2 = L6_2.terminate
  L9_2 = L8_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.terminate = L7_2
  L7_2 = {}
  L6_2.affected_unit = L7_2
  L7_2 = L2_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.add_area
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
end

function L11_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroAlien_sp1_aura
  L3_2(L4_2, L5_2)
end

L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.preload_resources
L15_1 = L11_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.preload_resources = L13_1
L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.apply_start_change
L15_1 = L5_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.apply_start_change = L13_1
L12_1 = relic
L13_1 = {}
L14_1 = {}
L14_1.time = 0.5
L14_1.name = "wait"
L15_1 = {}
L15_1.time = 0
L15_1.name = "activate"
L15_1.on_start = L10_1
L13_1[1] = L14_1
L13_1[2] = L15_1
L12_1.stages = L13_1
