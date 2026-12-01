local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = 0.75
L1_1 = 1
L2_1 = 2
L3_1 = 4062
L4_1 = require
L5_1 = "model.battle.buffs.fear"
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2, A2_2)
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

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L5_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.tick_time
  L3_2 = L3_2 + A2_2
  A1_2.tick_time = L3_2
  L3_2 = A1_2.tick_time
  L4_2 = L1_1
  if L3_2 >= L4_2 then
    L3_2 = A1_2.tick_count
    L4_2 = L2_1
    if L3_2 < L4_2 then
      L3_2 = {}
      L4_2 = Constants
      L4_2 = L4_2.damage_type
      L4_2 = L4_2.holy
      L3_2.damage_type = L4_2
      L3_2.field = "hp"
      L4_2 = A1_2.caster
      L3_2.source = L4_2
      L4_2 = A1_2.triggered_damage
      L3_2.amount = L4_2
      L4_2 = A1_2.unit
      L5_2 = L4_2
      L4_2 = L4_2.take_damage
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
      L4_2 = A1_2.unit
      L5_2 = L4_2
      L4_2 = L4_2.add_effect
      L6_2 = {}
      L7_2 = Defs
      L7_2 = L7_2.effects
      L7_2 = L7_2.by_name
      L7_2 = L7_2.BattleMage_fire
      L6_2.def = L7_2
      L6_2.external = true
      L4_2(L5_2, L6_2)
      L4_2 = A1_2.source_relic
      if L4_2 then
        L4_2 = L4_1.create
        L5_2 = A1_2.source_relic
        L5_2 = L5_2.def
        L5_2 = L5_2.skill
        L5_2 = L5_2.buff
        L6_2 = A1_2.unit
        L7_2 = A1_2.caster
        L4_2 = L4_2(L5_2, L6_2, L7_2)
        L5_2 = A1_2.unit
        L6_2 = L5_2
        L5_2 = L5_2.add_buff
        L7_2 = L4_2
        L8_2 = A1_2.caster
        L5_2(L6_2, L7_2, L8_2)
      end
      A1_2.tick_time = 0
      L4_2 = A1_2.tick_count
      L4_2 = L4_2 + 1
      A1_2.tick_count = L4_2
    end
  end
  L3_2 = A1_2.tick_count
  L4_2 = L2_1
  if L3_2 >= L4_2 then
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.remove_buff_by_id
    L5_2 = A1_2.def
    L5_2 = L5_2.id
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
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
  L6_2 = L3_1
  L5_2 = L5_2[L6_2]
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L5_2.not_need_mod = true
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L6_2 = L2_2.opp_camp
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = L7_2.def
    L8_2 = L8_2.unit_type
    L9_2 = Constants
    L9_2 = L9_2.unit_type
    L9_2 = L9_2.hero
    L8_2 = L8_2 == L9_2
    if L8_2 then
      L9_2 = L7_2.config
      L9_2 = L9_2.relic_untargetable
      L8_2 = not L9_2
    end
    if L8_2 then
      L9_2 = L7_2.config
      L9_2 = L9_2.is_boss
      L8_2 = not L9_2
    end
    if L8_2 then
      L9_2 = L7_2.config
      L9_2 = L9_2.is_summoned
      L8_2 = not L9_2
    end
    if L8_2 then
      L10_2 = L7_2
      L9_2 = L7_2.is_out_of_view
      L9_2 = L9_2(L10_2)
      L8_2 = not L9_2
    end
    if L8_2 then
      L9_2 = {}
      L10_2 = Constants
      L10_2 = L10_2.damage_type
      L10_2 = L10_2.holy
      L9_2.damage_type = L10_2
      L9_2.field = "hp"
      L9_2.source = L2_2
      L11_2 = A0_2
      L10_2 = A0_2.get_arg0
      L10_2 = L10_2(L11_2)
      L9_2.amount = L10_2
      L11_2 = L7_2
      L10_2 = L7_2.take_damage
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
      L11_2 = L7_2
      L10_2 = L7_2.add_effect
      L12_2 = {}
      L13_2 = Defs
      L13_2 = L13_2.effects
      L13_2 = L13_2.by_name
      L13_2 = L13_2.BattleMage_fire
      L12_2.def = L13_2
      L12_2.external = true
      L10_2(L11_2, L12_2)
      L10_2 = L4_1.create
      L11_2 = A0_2.def
      L11_2 = L11_2.skill
      L11_2 = L11_2.buff
      L12_2 = L7_2
      L13_2 = L2_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L12_2 = L7_2
      L11_2 = L7_2.add_buff
      L13_2 = L10_2
      L14_2 = L2_2
      L11_2(L12_2, L13_2, L14_2)
      L11_2 = Buff
      L11_2 = L11_2.create
      L12_2 = L3_2
      L13_2 = L7_2
      L14_2 = L2_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L12_2 = L3_2.time
      L11_2.timer = L12_2
      L11_2.tick_time = 0
      L11_2.tick_count = 0
      L13_2 = A0_2
      L12_2 = A0_2.get_arg0
      L12_2 = L12_2(L13_2)
      L11_2.triggered_damage = L12_2
      L11_2.source_relic = A0_2
      L12_2 = override_method
      L13_2 = L11_2.update
      L14_2 = L7_1
      L12_2 = L12_2(L13_2, L14_2)
      L11_2.update = L12_2
      L13_2 = L7_2
      L12_2 = L7_2.add_buff
      L14_2 = L11_2
      L15_2 = L2_2
      L12_2(L13_2, L14_2, L15_2)
    end
  end
end

function L9_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.BattleMage_fire
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroJackVlad_sp3
  L3_2(L4_2, L5_2)
end

L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.preload_resources
L13_1 = L9_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.preload_resources = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.apply_start_change
L13_1 = L6_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.apply_start_change = L11_1
L10_1 = relic
L11_1 = {}
L12_1 = {}
L12_1.time = 0.5
L12_1.name = "wait"
L13_1 = {}
L13_1.time = 0
L13_1.name = "activate"
L13_1.on_start = L8_1
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.stages = L11_1
