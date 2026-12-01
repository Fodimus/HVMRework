local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 30

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2.tick
  L5_2 = L3_2.tick_interval
  L4_2 = L4_2 * L5_2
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

function L2_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.current_skill
  if L1_2 then
    L2_2 = L1_2.def
    L2_2 = L2_2.manual
    if L2_2 then
      L2_2 = L1_2.casting
      if L2_2 then
        L2_2 = true
        return L2_2
      end
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.unit
  L4_2 = L2_1
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = false
    L5_2 = "manually casting"
    return L4_2, L5_2
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  return L4_2(L5_2, L6_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 + A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A1_2.attack_timer
  if 1 <= L3_2 then
    L3_2 = math
    L3_2 = L3_2.min
    L4_2 = A1_2.energy_taken
    L5_2 = A1_2.unit
    L5_2 = L5_2.mp
    L3_2 = L3_2(L4_2, L5_2)
    if 0 < L3_2 then
      L4_2 = A1_2.unit
      L5_2 = L4_2
      L4_2 = L4_2.add_effect
      L6_2 = {}
      L7_2 = Defs
      L7_2 = L7_2.effects
      L7_2 = L7_2.by_name
      L7_2 = L7_2.HeroGenie_explosion
      L6_2.def = L7_2
      L4_2(L5_2, L6_2)
      L4_2 = A1_2.unit
      L5_2 = L4_2
      L4_2 = L4_2.take_damage
      L6_2 = {}
      L6_2.amount = L3_2
      L7_2 = Constants
      L7_2 = L7_2.damage_type
      L7_2 = L7_2.holy
      L6_2.damage_type = L7_2
      L6_2.field = "mp"
      L7_2 = A1_2.caster
      L6_2.source = L7_2
      L4_2(L5_2, L6_2)
      L4_2 = A1_2.p_relic
      L5_2 = L4_2
      L4_2 = L4_2.do_heal
      L6_2 = A1_2.caster
      L7_2 = L3_2
      L8_2 = "mp"
      L4_2(L5_2, L6_2, L7_2, L8_2)
    end
    A1_2.attack_timer = 0
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L5_2 = L2_2.opp_camp
  L6_2 = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.config
    L10_2 = L10_2.relic_untargetable
    if not L10_2 then
      L11_2 = L9_2
      L10_2 = L9_2.is_out_of_view
      L10_2 = L10_2(L11_2)
      if L10_2 then
      else
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L4_2
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      end
    end
  end
  L5_2 = #L4_2
  if L5_2 == 0 then
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_random_target
  L7_2 = L4_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L8_2 = L5_2
    L7_2 = L5_2.is_invulnerable
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L8_2 = L5_2
      L7_2 = L5_2.add_invulnerable_popup
      L7_2(L8_2)
      return
    end
  end
  L7_2 = L2_2.manual_skill
  if L7_2 then
    L8_2 = override_method
    L9_2 = L7_2.can_cast_with_target
    L10_2 = L3_1
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.can_cast_with_target = L8_2
  end
  L8_2 = L5_2.attribs
  L8_2 = L8_2.HP
  L8_2 = L8_2 * 0.15
  L10_2 = L5_2
  L9_2 = L5_2.add_effect
  L11_2 = {}
  L12_2 = Defs
  L12_2 = L12_2.effects
  L12_2 = L12_2.by_name
  L12_2 = L12_2.HeroGenie_sp3_explosion
  L11_2.def = L12_2
  L9_2(L10_2, L11_2)
  L10_2 = L5_2
  L9_2 = L5_2.take_damage
  L11_2 = {}
  L11_2.amount = L8_2
  L12_2 = Constants
  L12_2 = L12_2.damage_type
  L12_2 = L12_2.holy
  L11_2.damage_type = L12_2
  L11_2.field = "hp"
  L11_2.source = L2_2
  L9_2(L10_2, L11_2)
  L9_2 = Buff
  L9_2 = L9_2.create
  L10_2 = A0_2.def
  L10_2 = L10_2.skill
  L10_2 = L10_2.buff
  L11_2 = L5_2
  L12_2 = L2_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L9_2.p_relic = A0_2
  L11_2 = A0_2
  L10_2 = A0_2.get_arg0
  L10_2 = L10_2(L11_2)
  L9_2.energy_taken = L10_2
  L9_2.attack_timer = 0
  L10_2 = override_method
  L11_2 = L9_2.update
  L12_2 = L4_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.update = L10_2
  L11_2 = L5_2
  L10_2 = L5_2.add_buff
  L12_2 = L9_2
  L13_2 = L2_2
  L10_2(L11_2, L12_2, L13_2)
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
  L5_2 = L5_2.Smoke_green_buff139
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroGenie_explosion
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroGenie_sp3_explosion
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
