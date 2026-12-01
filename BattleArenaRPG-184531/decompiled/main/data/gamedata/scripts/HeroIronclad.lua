local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = 50
L1_1 = 669
L2_1 = {}
L3_1 = {}
L3_1.sp1_goal = "HeroIronclad_sp1_goal"
L2_1.HeroIronclad = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroIronclad_epic_1_sp1_goal"
L2_1.HeroIronclad_epic_1 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroIronclad_epic_2_sp1_goal"
L2_1.HeroIronclad_epic_2 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroIronclad_epic_3_sp1_goal"
L2_1.HeroIronclad_epic_3 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroIronclad_ult
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L2_1[L2_2]
    L8_2 = L8_2.sp1_goal
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L7_2 = L2_1[L2_2]
    L7_2 = L7_2.sp1_goal
    L6_2.impact_effect_name = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L6_2 = L4_2.skills
  L6_2 = L6_2.HeroIronclad_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L5_2 = L5_2 + L7_2
    L7_2 = {}
    L8_2 = L4_2.battle
    L9_2 = L8_2
    L8_2 = L8_2.foreach_alive_unit
    L11_2 = A1_2
    L10_2 = A1_2.affected_camp
    L10_2 = L10_2(L11_2)
    L10_2 = -L10_2
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
    for L11_2 in L8_2, L9_2, L10_2 do
      L12_2 = L11_2.def
      L12_2 = L12_2.unit_type
      L13_2 = Constants
      L13_2 = L13_2.unit_type
      L13_2 = L13_2.hero
      if L12_2 == L13_2 then
        L12_2 = L11_2.config
        L12_2 = L12_2.is_summoned
        if not L12_2 then
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = L7_2
          L14_2 = L11_2
          L12_2(L13_2, L14_2)
        end
      end
    end
    L8_2 = table
    L8_2 = L8_2.sort
    L9_2 = L7_2
    
    function L10_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3
      L2_3 = A0_3.hp
      L3_3 = A0_3.attribs
      L3_3 = L3_3.HP
      L2_3 = L2_3 / L3_3
      L3_3 = A1_3.hp
      L4_3 = A1_3.attribs
      L4_3 = L4_3.HP
      L3_3 = L3_3 / L4_3
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    
    L8_2(L9_2, L10_2)
    L8_2 = #L7_2
    if L8_2 == 0 then
      return
    end
    L8_2 = L7_2[1]
    L10_2 = L8_2
    L9_2 = L8_2.take_heal
    L11_2 = L5_2
    L12_2 = "hp"
    L13_2 = L4_2
    L9_2(L10_2, L11_2, L12_2, L13_2)
    L10_2 = L8_2
    L9_2 = L8_2.add_effect
    L11_2 = {}
    L12_2 = Defs
    L12_2 = L12_2.effects
    L12_2 = L12_2.by_name
    L12_2 = L12_2.heal_plus
    L11_2.def = L12_2
    L9_2(L10_2, L11_2)
  end
  L8_2 = L4_2
  L7_2 = L4_2.take_heal
  L9_2 = L5_2
  L10_2 = "hp"
  L11_2 = L4_2
  L7_2(L8_2, L9_2, L10_2, L11_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_effect
  L9_2 = {}
  L10_2 = Defs
  L10_2 = L10_2.effects
  L10_2 = L10_2.by_name
  L10_2 = L10_2.heal_plus
  L9_2.def = L10_2
  L7_2(L8_2, L9_2)
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroIronclad_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L5_2 = {}
    L4_2.affected_units = L5_2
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
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L8_2 = L4_2.direction
    L7_2 = L7_2 * L8_2
    L8_2 = 1.7
    L9_2 = L7_2 / L8_2
    L10_2 = {}
    L11_2 = L9_2
    L12_2 = 0
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L4_2.walk_velocity = L10_2
    L11_2 = L4_2
    L10_2 = L4_2.update_velocity
    L10_2(L11_2)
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
  L4_2 = L2_2
  L3_2 = L2_2.remove_buff_by_id
  L5_2 = L1_1
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.remove_hide_hp
  L3_2(L4_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroOrcSamurai_atk3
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

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.is_alive
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = L3_2 or L4_2
    if not L3_2 then
      L4_2 = 0
    end
    if L4_2 < 0 then
      L4_2 = A1_2.skills
      L4_2 = L4_2.HeroIronclad_pasv
      if L4_2 then
        L5_2 = L4_2.pasv_triggered
        L6_2 = L4_2.def
        L6_2 = L6_2.script_args
        L6_2 = L6_2[2]
        if L5_2 < L6_2 then
          L5_2 = A1_2.hp
          L6_2 = A1_2.attribs
          L6_2 = L6_2.HP
          L5_2 = L5_2 / L6_2
          L6_2 = L4_2.def
          L6_2 = L6_2.script_args
          L6_2 = L6_2[1]
          if L5_2 <= L6_2 then
            L6_2 = A1_2.cast_HeroIronclad_pasv
            if not L6_2 then
              L6_2 = 0
            end
            L6_2 = L6_2 + 1
            A1_2.cast_HeroIronclad_pasv = L6_2
          end
        end
      end
    end
  end
  return L3_2
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.cast_HeroIronclad_pasv
  if L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = A1_2.battle
      L4_2 = L3_2
      L3_2 = L3_2.is_finished
      L3_2 = L3_2(L4_2)
      if not L3_2 then
        L3_2 = A1_2.skills
        L3_2 = L3_2.HeroIronclad_pasv
        L4_2 = A1_2.cast_HeroIronclad_pasv
        A1_2.cast_HeroIronclad_pasv = nil
        L5_2 = 1
        L6_2 = L4_2
        L7_2 = 1
        for L8_2 = L5_2, L6_2, L7_2 do
          if L3_2 then
            L9_2 = L3_2.pasv_triggered
            L10_2 = L3_2.def
            L10_2 = L10_2.script_args
            L10_2 = L10_2[2]
            if L9_2 < L10_2 then
              L9_2 = L3_2.pasv_triggered
              L9_2 = L9_2 + 1
              L3_2.pasv_triggered = L9_2
              L10_2 = L3_2
              L9_2 = L3_2.take_effect_on
              L11_2 = A1_2
              L12_2 = A1_2
              L9_2(L10_2, L11_2, L12_2)
            end
          end
        end
      end
    end
  end
  A1_2.cast_HeroIronclad_pasv = nil
end

L12_1 = hero
L13_1 = override_method
L14_1 = hero
L14_1 = L14_1.reset
L15_1 = L3_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.reset = L13_1
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroIronclad_ult
if L12_1 then
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L15_1 = L15_1.heal_plus
  L13_1(L14_1, L15_1)
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L16_1 = hero
  L16_1 = L16_1.def
  L16_1 = L16_1.skelet
  L16_1 = L2_1[L16_1]
  L16_1 = L16_1.sp1_goal
  L15_1 = L15_1[L16_1]
  L13_1(L14_1, L15_1)
  L13_1 = override_method
  L14_1 = L12_1.take_effect_at
  L15_1 = L4_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_at = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroIronclad_atk3
if L13_1 then
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_buff
  L16_1 = L1_1
  L14_1(L15_1, L16_1)
  L14_1 = override_method
  L15_1 = L13_1.update
  L16_1 = L7_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.update = L14_1
  L14_1 = override_method
  L15_1 = L13_1.take_effect_at
  L16_1 = L6_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_at = L14_1
  L14_1 = override_method
  L15_1 = L13_1.finish
  L16_1 = L8_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.finish = L14_1
  L14_1 = hero
  L15_1 = override_method
  L16_1 = hero
  L16_1 = L16_1.on_end_battle
  L17_1 = L9_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.on_end_battle = L15_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroIronclad_pasv
if L14_1 then
  L15_1 = hero
  L16_1 = override_method
  L17_1 = hero
  L17_1 = L17_1.set_hp
  L18_1 = L10_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.set_hp = L16_1
  L15_1 = hero
  L16_1 = override_method
  L17_1 = hero
  L17_1 = L17_1.do_delay_damage
  L18_1 = L11_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.do_delay_damage = L16_1
  L14_1.pasv_triggered = 0
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroIronclad_pasv2
if L12_1 and L15_1 then
  L16_1 = override_method
  L17_1 = L12_1.power
  L18_1 = L5_1
  L16_1 = L16_1(L17_1, L18_1)
  L12_1.power = L16_1
end
