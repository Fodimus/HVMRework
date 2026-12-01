local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = 50
L1_1 = 669
L2_1 = 670
L3_1 = 5019
L4_1 = require
L5_1 = "model.battle.buffs.defend"
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroOrcSamurai_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L4_2.relic_ban = true
    L5_2 = {}
    L4_2.affected_units = L5_2
    L4_2.ult_casting = true
    L6_2 = L4_2
    L5_2 = L4_2.add_hide_hp
    L5_2(L6_2)
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L6_2 = L1_1
    L5_2 = L5_2[L6_2]
    L6_2 = Buff
    L6_2 = L6_2.create
    L7_2 = L5_2
    L8_2 = L4_2
    L9_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L8_2 = L4_2
    L7_2 = L4_2.add_buff
    L9_2 = L6_2
    L10_2 = L4_2
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = L4_2.skills
    L7_2 = L7_2.HeroOrcSamurai_pasv2
    if L7_2 then
      L9_2 = L7_2
      L8_2 = L7_2.take_effect_on
      L10_2 = L4_2
      L11_2 = L4_2
      L8_2(L9_2, L10_2, L11_2)
    end
    L8_2 = L4_2.battle
    L8_2 = L8_2.stage_rect
    L8_2 = L8_2.maxX
    L9_2 = L4_2.direction
    if L9_2 == 1 then
      L9_2 = L4_2.position
      L9_2 = L9_2[1]
      L9_2 = L8_2 - L9_2
      if L9_2 then
        goto lbl_47
      end
    end
    L9_2 = L4_2.position
    L9_2 = L9_2[1]
    ::lbl_47::
    L10_2 = L0_1
    L9_2 = L9_2 - L10_2
    L10_2 = 1.3
    L11_2 = L9_2 / L10_2
    L12_2 = {}
    L13_2 = L4_2.direction
    L13_2 = L13_2 * L11_2
    L14_2 = 0
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L4_2.walk_velocity = L12_2
    L13_2 = L4_2
    L12_2 = L4_2.update_velocity
    L12_2(L13_2)
  else
    L5_2 = A1_2.attack_counter
    if L5_2 == 2 then
      L5_2 = {}
      L6_2 = 0
      L7_2 = 0
      L5_2[1] = L6_2
      L5_2[2] = L7_2
      L4_2.walk_velocity = L5_2
      L6_2 = L4_2
      L5_2 = L4_2.update_velocity
      L5_2(L6_2)
    end
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L6_2 = L4_2
    L5_2 = L4_2.get_affected_camp
    L7_2 = L4_2.opp_camp
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A1_2.unit
    L6_2 = L6_2.affected_units
    if L6_2 then
      L7_2 = ipairs
      L8_2 = L5_2
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L12_2 = L11_2.buff_effects
        L12_2 = L12_2.untargetable
        if not L12_2 then
          L12_2 = L6_2[L11_2]
          if not L12_2 then
            L12_2 = Engine
            L12_2 = L12_2.calc_distance_linear
            L13_2 = L11_2.position
            L14_2 = L4_2.position
            L12_2 = L12_2(L13_2, L14_2)
            L13_2 = L0_1
            if L12_2 <= L13_2 then
              L6_2[L11_2] = true
              L14_2 = A1_2
              L13_2 = A1_2.take_effect_on
              L15_2 = L11_2
              L16_2 = L4_2
              L13_2(L14_2, L15_2, L16_2)
            end
          end
        end
      end
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2.ult_casting = nil
  L2_2.relic_ban = nil
  L4_2 = L2_2
  L3_2 = L2_2.remove_buff_by_id
  L5_2 = L1_1
  L3_2(L4_2, L5_2)
  L3_2 = L2_2.ult_dead
  if L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.do_die
    L3_2(L4_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.remove_hide_hp
  L3_2(L4_2)
end

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.ult_casting
  if L4_2 then
    A1_2.ult_dead = true
    L4_2 = Defs
    L4_2 = L4_2.buffs
    L4_2 = L4_2.by_id
    L5_2 = L2_1
    L4_2 = L4_2[L5_2]
    L5_2 = Buff
    L5_2 = L5_2.create
    L6_2 = L4_2
    L7_2 = A1_2
    L8_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L7_2 = A1_2
    L6_2 = A1_2.add_buff
    L8_2 = L5_2
    L9_2 = A1_2
    L6_2(L7_2, L8_2, L9_2)
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroOrcSamurai_ult
  L4_2 = A1_2.current_skill
  if L4_2 then
    L4_2 = A1_2.current_skill
    if L4_2 == L3_2 then
      L4_2 = A1_2.current_skill
      L5_2 = L4_2
      L4_2 = L4_2.finish
      L4_2(L5_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_counter
  if 1 <= L3_2 then
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.remove_negative_buffs
  L5_2(L6_2)
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L3_1
  L5_2 = L5_2[L6_2]
  L6_2 = L4_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
end

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.target
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    if L4_2 then
      L6_2 = A1_2.unit
      L7_2 = L6_2
      L6_2 = L6_2.set_position_near_target
      L8_2 = L4_2
      L9_2 = -65
      L10_2 = 1
      L11_2 = 100
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
    end
  else
    L6_2 = A0_2
    L7_2 = A1_2
    L8_2 = A1_2.position
    L9_2 = A3_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L3_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  if A2_2 ~= A1_2 then
    L4_2 = A2_2.self_camp
    L5_2 = A1_2.self_camp
    if L4_2 ~= L5_2 then
      L4_2 = A2_2.config
      L4_2 = L4_2.is_summoned
      if not L4_2 then
        L4_2 = A1_2.skills
        L4_2 = L4_2.HeroOrcSamurai_pasv
        L6_2 = A1_2
        L5_2 = A1_2.add_buff
        L8_2 = L4_2
        L7_2 = L4_2.create_buff
        L9_2 = A1_2
        L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
        L5_2(L6_2, L7_2, L8_2, L9_2)
      end
    end
  end
end

L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroOrcSamurai_ult
if L17_1 then
  L18_1 = hero
  L19_1 = override_method
  L20_1 = hero
  L20_1 = L20_1.do_die
  L21_1 = L10_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.do_die = L19_1
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_buff
  L20_1 = L2_1
  L18_1(L19_1, L20_1)
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_buff
  L20_1 = L1_1
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L17_1.update
  L20_1 = L7_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.update = L18_1
  L18_1 = override_method
  L19_1 = L17_1.take_effect_at
  L20_1 = L6_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_at = L18_1
  L18_1 = override_method
  L19_1 = L17_1.calc_events_multiplier
  L20_1 = L9_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.calc_events_multiplier = L18_1
  L18_1 = override_method
  L19_1 = L17_1.finish
  L20_1 = L8_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.finish = L18_1
  L18_1 = hero
  L19_1 = override_method
  L20_1 = hero
  L20_1 = L20_1.on_end_battle
  L21_1 = L11_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.on_end_battle = L19_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroOrcSamurai_atk2
if L18_1 then
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_buff
  L21_1 = L3_1
  L19_1(L20_1, L21_1)
  L19_1 = override_method
  L20_1 = L18_1.start
  L21_1 = L13_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.start = L19_1
  L19_1 = override_method
  L20_1 = L18_1.take_effect_at
  L21_1 = L14_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_at = L19_1
  L19_1 = override_method
  L20_1 = L18_1.finish
  L21_1 = L15_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.finish = L19_1
  L19_1 = override_method
  L20_1 = L18_1.select_target
  L21_1 = L12_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.select_target = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroOrcSamurai_pasv
if L19_1 then
  L20_1 = hero
  L21_1 = override_method
  L22_1 = hero
  L22_1 = L22_1.handle_unit_die_event
  L23_1 = L16_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.handle_unit_die_event = L21_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroOrcSamurai_pasv2
if L20_1 then
  L21_1 = override_method
  L22_1 = L17_1.power
  L23_1 = L5_1
  L21_1 = L21_1(L22_1, L23_1)
  L17_1.power = L21_1
end
