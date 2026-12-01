local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = relic
    L4_2 = L4_2.active_in_battle
    if not L4_2 then
      L4_2 = A2_2
      L5_2 = A2_2.is_a
      if L5_2 then
        L5_2 = A2_2.is_a
        L6_2 = Buff
        L5_2 = L5_2[L6_2]
        if L5_2 then
          goto lbl_27
        end
      end
      L5_2 = Buff
      L6_2 = A2_2
      L7_2 = A1_2
      L8_2 = A3_2
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L4_2 = L5_2
      ::lbl_27::
      L6_2 = L4_2
      L5_2 = L4_2.has_negative_controll_effect
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L5_2 = relic
        L6_2 = L5_2
        L5_2 = L5_2.activate
        L5_2(L6_2)
      end
      L5_2 = true
      return L5_2
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.add_buff
    L5_2 = L1_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.add_buff = L3_2
    A1_2.active_in_battle = false
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.trigger_unit
  L2_2[L3_2] = A1_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.trigger_unit
  L2_2[L3_2] = nil
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A1_2.affected_unit
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A1_2.caster
    L8_2 = L7_2
    L7_2 = L7_2.remove_buff
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.source_relic
    if L4_2 then
      L4_2 = A1_2.source_relic
      L5_2 = L4_2
      L4_2 = L4_2.do_damage
      L6_2 = A2_2
      L7_2 = A1_2.dmg_data
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      if L4_2 then
        L5_2 = A2_2
        L4_2 = A2_2.add_effect
        L6_2 = {}
        L7_2 = Defs
        L7_2 = L7_2.effects
        L7_2 = L7_2.by_name
        L7_2 = L7_2.HeroCyberSoldier_Sp3_Charge
        L6_2.def = L7_2
        L6_2.external = true
        L4_2(L5_2, L6_2)
      end
    end
  end
  return L3_2
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.caster
  L4_2 = A1_2.time
  if not (L4_2 <= 0) then
    L5_2 = L3_2
    L4_2 = L3_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_16
    end
  end
  L5_2 = A1_2
  L4_2 = A1_2.terminate
  L4_2(L5_2)
  do return end
  ::lbl_16::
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
      if not L9_2 then
        L9_2 = common
        L9_2 = L9_2.wraptable
        L10_2 = A1_2.buff
        L11_2 = {}
        L12_2 = L3_2.attribs
        L12_2 = L12_2.MAGIC_STRENGTH
        L13_2 = A1_2.buff_mod
        L12_2 = L12_2 * L13_2
        L11_2.MAGIC_STRENGTH = L12_2
        L12_2 = A1_2.time
        L11_2.time = L12_2
        L9_2 = L9_2(L10_2, L11_2)
        L10_2 = Buff
        L10_2 = L10_2.create
        L11_2 = L9_2
        L12_2 = L3_2
        L13_2 = L3_2
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        L10_2.area = A1_2
        L11_2 = override_method
        L12_2 = L10_2.on_added
        L13_2 = L3_1
        L11_2 = L11_2(L12_2, L13_2)
        L10_2.on_added = L11_2
        L11_2 = override_method
        L12_2 = L10_2.on_removed
        L13_2 = L4_1
        L11_2 = L11_2(L12_2, L13_2)
        L10_2.on_removed = L11_2
        L10_2.trigger_unit = L7_2
        L12_2 = L3_2
        L11_2 = L3_2.add_buff
        L13_2 = L10_2
        L14_2 = A1_2.unit
        L11_2(L12_2, L13_2, L14_2)
      end
    else
      L9_2 = A1_2.affected_unit
      L9_2 = L9_2[L7_2]
      if L9_2 then
        L10_2 = L3_2
        L9_2 = L3_2.remove_buff
        L11_2 = A1_2.affected_unit
        L11_2 = L11_2[L7_2]
        L9_2(L10_2, L11_2)
      end
    end
  end
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.unit
  L3_2 = {}
  L4_2 = L2_2.opp_camp
  L3_2.affected_camp = L4_2
  L4_2 = L2_2.position
  L3_2.position = L4_2
  L3_2.effect = "HeroAtaman#animation_HeroAtaman_sp3_area"
  L3_2.effect_scale = 0.15
  L3_2.interval = 1
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L3_2.time = L4_2
  L3_2.z = -1
  L4_2 = {}
  L5_2 = Constants
  L5_2 = L5_2.damage_type
  L5_2 = L5_2.holy
  L4_2.damage_type = L5_2
  L4_2.field = "hp"
  L4_2.source = L2_2
  L6_2 = A0_2
  L5_2 = A0_2.get_arg0
  L5_2 = L5_2(L6_2)
  L4_2.amount = L5_2
  L5_2 = {}
  L6_2 = {}
  L7_2 = 0
  L8_2 = 0
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.velocity = L6_2
  L5_2.caster = L2_2
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.script_args
  L6_2 = L6_2[2]
  L5_2.aoe = L6_2
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.buff
  L5_2.buff = L6_2
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.script_args
  L6_2 = L6_2[3]
  L5_2.buff_mod = L6_2
  L5_2.dmg_data = L4_2
  L6_2 = {}
  L5_2.affected_unit = L6_2
  L6_2 = L2_2.opp_camp
  L5_2.affected_camp = L6_2
  L6_2 = L0_1.create
  L7_2 = L2_2
  L8_2 = L3_2
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L6_2.source_relic = A0_2
  L7_2 = override_method
  L8_2 = L6_2.update
  L9_2 = L7_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.update = L7_2
  L7_2 = override_method
  L8_2 = L6_2.take_effect_on
  L9_2 = L6_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.take_effect_on = L7_2
  L7_2 = override_method
  L8_2 = L6_2.terminate
  L9_2 = L5_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.terminate = L7_2
  L7_2 = L2_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.add_area
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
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
  L5_2 = L5_2.HeroAtaman_sp3_area
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroCyberSoldier_Sp3_Charge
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
L13_1 = L2_1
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
