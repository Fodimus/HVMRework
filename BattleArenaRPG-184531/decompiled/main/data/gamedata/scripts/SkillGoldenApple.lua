local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = relic
  L5_2 = L5_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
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

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L0_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.origin_buff
  if L2_2 then
    L2_2 = A1_2.origin_buff
    L2_2 = L2_2.affected_unit
    if L2_2 then
      L2_2 = A1_2.origin_buff
      L2_2 = L2_2.affected_unit
      L3_2 = A1_2.unit
      L2_2[L3_2] = nil
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.origin_buff
  if L2_2 then
    L2_2 = A1_2.origin_buff
    L2_2 = L2_2.affected_unit
    if L2_2 then
      L2_2 = A1_2.origin_buff
      L2_2 = L2_2.affected_unit
      L3_2 = A1_2.unit
      L2_2[L3_2] = A1_2
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L4_1(A0_2, A1_2)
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

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 + A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A1_2.source_relic
  L3_2 = L3_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.script_args
  L3_2 = L3_2[3]
  L4_2 = A1_2.attack_timer
  if L3_2 <= L4_2 then
    A1_2.need_heal = true
    L4_2 = A1_2.attack_timer
    L4_2 = L4_2 - L3_2
    A1_2.attack_timer = L4_2
  end
  L4_2 = A1_2.caster
  L4_2 = L4_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L6_2 = A1_2.caster
  L6_2 = L6_2.self_camp
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = A1_2.caster
    if L7_2 == L8_2 then
    else
      L8_2 = Engine
      L8_2 = L8_2.calc_distance_sq
      L9_2 = L7_2.position
      L10_2 = A1_2.caster
      L10_2 = L10_2.position
      L8_2 = L8_2(L9_2, L10_2)
      L8_2 = L8_2 ^ 0.5
      L9_2 = A1_2.source_relic
      L9_2 = L9_2.def
      L9_2 = L9_2.skill
      L9_2 = L9_2.script_args
      L9_2 = L9_2[5]
      if L8_2 < L9_2 then
        L9_2 = A1_2.need_heal
        if L9_2 then
          L9_2 = L7_2.attribs
          L9_2 = L9_2.HP
          L10_2 = A1_2.source_relic
          L10_2 = L10_2.def
          L10_2 = L10_2.skill
          L10_2 = L10_2.script_args
          L10_2 = L10_2[4]
          L9_2 = L9_2 * L10_2
          L10_2 = A1_2.source_relic
          L11_2 = L10_2
          L10_2 = L10_2.do_heal
          L12_2 = L7_2
          L13_2 = L9_2
          L14_2 = "hp"
          L15_2 = A1_2.caster
          L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
        end
        L9_2 = A1_2.affected_unit
        L9_2 = L9_2[L7_2]
        if not L9_2 then
          L9_2 = Buff
          L9_2 = L9_2.create
          L10_2 = A1_2.buff
          L11_2 = L7_2
          L12_2 = A1_2.unit
          L9_2 = L9_2(L10_2, L11_2, L12_2)
          L9_2.origin_buff = A1_2
          L10_2 = override_method
          L11_2 = L9_2.on_added
          L12_2 = L3_1
          L10_2 = L10_2(L11_2, L12_2)
          L9_2.on_added = L10_2
          L10_2 = override_method
          L11_2 = L9_2.on_removed
          L12_2 = L2_1
          L10_2 = L10_2(L11_2, L12_2)
          L9_2.on_removed = L10_2
          L11_2 = L7_2
          L10_2 = L7_2.add_buff
          L12_2 = L9_2
          L13_2 = A1_2.unit
          L10_2(L11_2, L12_2, L13_2)
        end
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
    end
  end
  A1_2.need_heal = nil
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = common
  L3_2 = L3_2.wraptable
  L4_2 = assert
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.script_args
  L6_2 = L6_2[2]
  L5_2 = L5_2[L6_2]
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L5_2.name = "SkillGoldenApple_dummy_buff"
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2.time = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = L2_2
  L7_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = {}
  L4_2.affected_unit = L5_2
  L4_2.attack_timer = 0
  L4_2.source_relic = A0_2
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = assert
  L7_2 = A0_2.def
  L7_2 = L7_2.skill
  L7_2 = L7_2.buff
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L7_2.name = "SkillGoldenApple_dummy"
  L9_2 = A0_2
  L8_2 = A0_2.get_arg0
  L8_2 = L8_2(L9_2)
  L7_2.time = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.buff = L5_2
  L6_2 = override_method
  L7_2 = L4_2.is_conflict_invulnerable
  L8_2 = L6_1
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.is_conflict_invulnerable = L6_2
  L6_2 = override_method
  L7_2 = L4_2.is_conflict_invincible
  L8_2 = L6_1
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.is_conflict_invincible = L6_2
  L6_2 = override_method
  L7_2 = L4_2.on_removed
  L8_2 = L4_1
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.on_removed = L6_2
  L6_2 = override_method
  L7_2 = L4_2.update
  L8_2 = L5_1
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.update = L6_2
  L7_2 = L2_2
  L6_2 = L2_2.add_buff
  L8_2 = L4_2
  L9_2 = L2_2
  L6_2(L7_2, L8_2, L9_2)
end

function L8_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.yellow_magic_sharp_circle
  L3_2(L4_2, L5_2)
end

L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.preload_resources
L12_1 = L8_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.preload_resources = L10_1
L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.apply_start_change
L12_1 = L1_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.apply_start_change = L10_1
L9_1 = relic
L10_1 = {}
L11_1 = {}
L11_1.time = 0.5
L11_1.name = "wait"
L12_1 = {}
L12_1.time = 0
L12_1.name = "apply"
L12_1.on_start = L7_1
L10_1[1] = L11_1
L10_1[2] = L12_1
L9_1.stages = L10_1
