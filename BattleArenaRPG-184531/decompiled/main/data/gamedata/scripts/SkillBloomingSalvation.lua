local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = 176

function L1_1(A0_2, A1_2, A2_2)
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

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L1_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.is_alive
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      goto lbl_15
    end
  end
  do return end
  ::lbl_15::
  L3_2 = A1_2.timer
  L3_2 = L3_2 + A2_2
  A1_2.timer = L3_2
  L3_2 = A1_2.timer
  L4_2 = A1_2.heal_cd
  if L3_2 >= L4_2 then
    L3_2 = A1_2.timer
    L4_2 = A1_2.heal_cd
    L3_2 = L3_2 - L4_2
    A1_2.timer = L3_2
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.foreach_alive_unit
    L5_2 = A1_2.self_camp
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L7_2 = L6_2.attribs
      L7_2 = L7_2.HP
      L8_2 = A1_2.source_relic
      L8_2 = L8_2.def
      L8_2 = L8_2.skill
      L8_2 = L8_2.script_args
      L8_2 = L8_2[3]
      L7_2 = L7_2 * L8_2
      L8_2 = A1_2.source_relic
      L9_2 = L8_2
      L8_2 = L8_2.do_heal
      L10_2 = L6_2
      L11_2 = L7_2
      L12_2 = "hp"
      L13_2 = A1_2.config
      L13_2 = L13_2.summoner
      L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
    end
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_idle
  L3_2(L4_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A2_2.self_camp
  L5_2 = A1_2.self_camp
  if L4_2 == L5_2 then
    L4_2 = A2_2.config
    L4_2 = L4_2.is_summoned
    if not L4_2 then
      L5_2 = A1_2
      L4_2 = A1_2.check_alive_ally
      L4_2 = L4_2(L5_2)
      if not L4_2 then
        L6_2 = A1_2
        L5_2 = A1_2.do_die
        L5_2(L6_2)
      end
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.do_die
  L2_2(L3_2)
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = pairs
  L5_2 = A1_2.aura_affected_unit
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L7_2
    L9_2 = L7_2.remove_buff
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.aura_affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = A1_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.caster
  if L2_2 then
    L2_2 = A1_2.caster
    L2_2 = L2_2.aura_affected_unit
    if L2_2 then
      L2_2 = A1_2.caster
      L2_2 = L2_2.aura_affected_unit
      L3_2 = A1_2.unit
      L2_2[L3_2] = nil
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L11_1(A0_2, A1_2, A2_2)
  return A2_2
end

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A4_2.field
  if not L5_2 then
    L5_2 = "hp"
  end
  if L5_2 ~= "hp" then
    return A2_2
  end
  L6_2 = A1_2.unit
  if 0 < A2_2 then
    L7_2 = 1
    if L7_2 then
      goto lbl_15
    end
  end
  L7_2 = 0
  ::lbl_15::
  L8_2 = A1_2.shield
  L8_2 = L8_2 - L7_2
  A1_2.shield = L8_2
  L8_2 = A1_2.shield
  if L8_2 <= 0 then
    L9_2 = L6_2
    L8_2 = L6_2.set_hp
    L10_2 = 0
    L8_2(L9_2, L10_2)
    L9_2 = L6_2
    L8_2 = L6_2.remove_buff
    L10_2 = A1_2
    L8_2(L9_2, L10_2)
    L8_2 = A2_2 - L7_2
    return L8_2
  end
  return L7_2
end

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.unit
  L2_2 = {}
  L3_2 = L0_1
  L2_2.id = L3_2
  L3_2 = L1_2.level
  L2_2.level = L3_2
  L3_2 = L1_2.stars
  L2_2.stars = L3_2
  L3_2 = L1_2.rank
  L2_2.rank = L3_2
  L3_2 = {}
  L3_2.is_monster = true
  L3_2.estimate_rank = true
  L3_2.estimate_skill = true
  L4_2 = L1_2.config
  L4_2 = L4_2.hp_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.hp_mod = L4_2
  L4_2 = L1_2.config
  L4_2 = L4_2.dps_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.dps_mod = L4_2
  L4_2 = Unit
  L5_2 = L4_2
  L4_2 = L4_2.get_position_near_target
  L6_2 = L1_2.position
  L7_2 = L1_2.direction
  L8_2 = 70
  L9_2 = 0
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  if not L4_2 then
    L5_2 = nil
    return L5_2
  end
  L5_2 = Unit
  L5_2 = L5_2.create
  L6_2 = L2_2
  L7_2 = L1_2.self_camp
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L1_2.direction
  L5_2.direction = L6_2
  L6_2 = override_method
  L7_2 = L5_2.update
  L8_2 = L3_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.update = L6_2
  L6_2 = override_method
  L7_2 = L5_2.process_ai
  L8_2 = L4_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.process_ai = L6_2
  L6_2 = override_method
  L7_2 = L5_2.on_end_battle
  L8_2 = L5_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.on_end_battle = L6_2
  L6_2 = override_method
  L7_2 = L5_2.handle_unit_die_event
  L8_2 = L6_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.handle_unit_die_event = L6_2
  L5_2.source_relic = A0_2
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.script_args
  L6_2 = L6_2[4]
  L5_2.heal_cd = L6_2
  L5_2.timer = 0
  L6_2 = {}
  L5_2.aura_affected_unit = L6_2
  L6_2 = L1_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.foreach_alive_unit
  L8_2 = L1_2.self_camp
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  for L9_2 in L6_2, L7_2, L8_2 do
    L10_2 = common
    L10_2 = L10_2.wraptable
    L11_2 = assert
    L12_2 = Defs
    L12_2 = L12_2.buffs
    L12_2 = L12_2.by_id
    L13_2 = A0_2.def
    L13_2 = L13_2.skill
    L13_2 = L13_2.script_args
    L13_2 = L13_2[5]
    L12_2 = L12_2[L13_2]
    L11_2 = L11_2(L12_2)
    L12_2 = {}
    L13_2 = L9_2.attribs
    L13_2 = L13_2.PHYSICAL_ARMOR
    L14_2 = A0_2.def
    L14_2 = L14_2.skill
    L14_2 = L14_2.script_args
    L14_2 = L14_2[2]
    L13_2 = L13_2 * L14_2
    L12_2.PHYSICAL_ARMOR = L13_2
    L13_2 = L9_2.attribs
    L13_2 = L13_2.MAGIC_RESISTANCE
    L14_2 = A0_2.def
    L14_2 = L14_2.skill
    L14_2 = L14_2.script_args
    L14_2 = L14_2[2]
    L13_2 = L13_2 * L14_2
    L12_2.MAGIC_RESISTANCE = L13_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = Buff
    L11_2 = L11_2.create
    L12_2 = L10_2
    L13_2 = L9_2
    L14_2 = L5_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = override_method
    L13_2 = L11_2.on_added
    L14_2 = L9_1
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.on_added = L12_2
    L12_2 = override_method
    L13_2 = L11_2.on_removed
    L14_2 = L10_1
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.on_removed = L12_2
    L13_2 = A0_2
    L12_2 = A0_2.apply_buff
    L14_2 = L9_2
    L15_2 = L11_2
    L12_2(L13_2, L14_2, L15_2)
    L13_2 = A0_2
    L12_2 = A0_2.do_heal
    L14_2 = L9_2
    L15_2 = L9_2.attribs
    L15_2 = L15_2.HP
    L16_2 = "hp"
    L17_2 = L5_2
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
  end
  L6_2 = override_method
  L7_2 = L5_2.do_die
  L8_2 = L8_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.do_die = L6_2
  L6_2 = L1_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.summon_unit
  L8_2 = L5_2
  L9_2 = L4_2
  L10_2 = L1_2
  L11_2 = "Birth"
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = A0_2.def
  L7_2 = L7_2.skill
  L7_2 = L7_2.buff
  L8_2 = {}
  L10_2 = A0_2
  L9_2 = A0_2.get_arg0
  L9_2 = L9_2(L10_2)
  L8_2.shield_value = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = Buff
  L7_2 = L7_2.create
  L8_2 = L6_2
  L9_2 = L5_2
  L10_2 = L1_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = override_method
  L9_2 = L7_2.on_count_damaged
  L10_2 = L12_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_count_damaged = L8_2
  L8_2 = override_method
  L9_2 = L7_2.on_damaged
  L10_2 = L11_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_damaged = L8_2
  L8_2 = override_method
  L9_2 = L7_2.on_removed
  L10_2 = L7_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_removed = L8_2
  L9_2 = A0_2
  L8_2 = A0_2.apply_buff
  L10_2 = L5_2
  L11_2 = L7_2
  L8_2(L9_2, L10_2, L11_2)
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = L13_1
  L3_2 = A0_2
  L2_2(L3_2)
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_skelet
  L5_2 = "MonsFlower_Healer"
  L6_2 = {}
  L7_2 = "Disappear"
  L8_2 = "Appear"
  L9_2 = "Move"
  L10_2 = "Damaged"
  L11_2 = "Idle"
  L12_2 = "atk"
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L6_2[5] = L11_2
  L6_2[6] = L12_2
  L3_2(L4_2, L5_2, L6_2)
end

L16_1 = relic
L17_1 = override_method
L18_1 = relic
L18_1 = L18_1.preload_resources
L19_1 = L15_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.preload_resources = L17_1
L16_1 = relic
L17_1 = override_method
L18_1 = relic
L18_1 = L18_1.apply_start_change
L19_1 = L2_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.apply_start_change = L17_1
L16_1 = relic
L17_1 = {}
L18_1 = {}
L18_1.time = 0.5
L18_1.name = "wait"
L19_1 = {}
L19_1.time = 0
L19_1.name = "activate"
L19_1.on_start = L14_1
L17_1[1] = L18_1
L17_1[2] = L19_1
L16_1.stages = L17_1
