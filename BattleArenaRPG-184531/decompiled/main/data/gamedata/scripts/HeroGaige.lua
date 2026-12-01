local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = {}
L1_1 = {}
L1_1.atk_goal = "HeroGaige_atk_goal"
L1_1.ult_goal = "HeroGaige_sp1_goal"
L1_1.sp3_beam = "animation_HeroGaige_sp3_beam"
L0_1.HeroGaige = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroGaige_epic_1_atk_goal"
L1_1.ult_goal = "HeroGaige_epic_1_sp1_goal"
L1_1.sp3_beam = "animation_HeroGaige_epic_1_sp3_beam"
L0_1.HeroGaige_epic_1 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroGaige_epic_1_atk_goal"
L1_1.ult_goal = "HeroGaige_epic_1_sp1_goal"
L1_1.sp3_beam = "animation_HeroGaige_epic_1_sp3_beam"
L0_1.HeroGaige_epic_2 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroGaige_epic_3_atk_goal"
L1_1.ult_goal = "HeroGaige_epic_3_sp1_goal"
L1_1.sp3_beam = "animation_HeroGaige_epic_3_sp3_beam"
L0_1.HeroGaige_epic_3 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroGaige_epic_3_atk_goal"
L1_1.ult_goal = "HeroGaige_epic_3_sp1_goal"
L1_1.sp3_beam = "animation_HeroGaige_epic_3_sp3_beam"
L0_1.HeroGaige_epic_4 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroGaige_heroic_1_atk_goal"
L1_1.ult_goal = "HeroGaige_heroic_1_sp1_goal"
L1_1.sp3_beam = "animation_HeroGaige_heroic_1_sp3_beam"
L0_1.HeroGaige_heroic_1 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroGaige_epic_1_atk_goal"
L1_1.ult_goal = "HeroGaige_epic_1_sp1_goal"
L1_1.sp3_beam = "animation_HeroGaige_heroic_2_sp3_beam"
L0_1.HeroGaige_heroic_2 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroGaige_epic_3_atk_goal"
L1_1.ult_goal = "HeroGaige_epic_3_sp1_goal"
L1_1.sp3_beam = "animation_HeroGaige_epic_5_sp3_beam"
L0_1.HeroGaige_epic_5 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroGaige_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroGaige_atk3
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroGaige_ult
  if L5_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.ult_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.ult_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.def = L6_2
  end
  if L3_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L3_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.atk_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.atk_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.def = L6_2
  end
  if L4_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L4_2.def
    L8_2 = {}
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp3_beam
    L8_2.chain_effect = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.def = L6_2
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroGaige_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[2]
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L4_2 = A1_2.skill_field
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2.affected_unit
  L5_2 = A1_2.unit
  L4_2[L5_2] = nil
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L4_2 = A1_2.skill_field
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2.affected_unit
  L5_2 = A1_2.unit
  L4_2[L5_2] = A1_2
  L4_2 = A0_2
  L5_2 = A1_2
  return L4_2(L5_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.unit
  if A2_2 then
    L4_2 = A2_2.self_camp
    L5_2 = L3_2.opp_camp
    if L4_2 == L5_2 then
      L5_2 = A2_2
      L4_2 = A2_2.is_alive
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L4_2 = A1_2.affected_unit
        L4_2 = L4_2[A2_2]
        if L4_2 then
          L5_2 = Defs
          L5_2 = L5_2.buffs
          L5_2 = L5_2.by_id
          L6_2 = A1_2.def
          L6_2 = L6_2.script_args
          L6_2 = L6_2[1]
          L5_2 = L5_2[L6_2]
          L6_2 = L5_2.time
          L4_2.timer = L6_2
        else
          L5_2 = Defs
          L5_2 = L5_2.buffs
          L5_2 = L5_2.by_id
          L6_2 = A1_2.def
          L6_2 = L6_2.script_args
          L6_2 = L6_2[1]
          L5_2 = L5_2[L6_2]
          L6_2 = common
          L6_2 = L6_2.wraptable
          L7_2 = L5_2
          L8_2 = {}
          L9_2 = A2_2.attribs
          L9_2 = L9_2.MAGIC_STRENGTH
          L9_2 = -L9_2
          L10_2 = A1_2.def
          L10_2 = L10_2.script_args
          L10_2 = L10_2[2]
          L9_2 = L9_2 * L10_2
          L9_2 = L9_2 * 0.01
          L8_2.MAGIC_STRENGTH = L9_2
          L6_2 = L6_2(L7_2, L8_2)
          L5_2 = L6_2
          L6_2 = Buff
          L6_2 = L6_2.create
          L7_2 = L5_2
          L8_2 = A2_2
          L9_2 = L3_2
          L6_2 = L6_2(L7_2, L8_2, L9_2)
          L6_2.skill_field = "HeroGaige_ult"
          L7_2 = override_method
          L8_2 = L6_2.on_removed
          L9_2 = L3_1
          L7_2 = L7_2(L8_2, L9_2)
          L6_2.on_removed = L7_2
          L7_2 = override_method
          L8_2 = L6_2.on_added
          L9_2 = L4_1
          L7_2 = L7_2(L8_2, L9_2)
          L6_2.on_added = L7_2
          L8_2 = A2_2
          L7_2 = A2_2.add_buff
          L9_2 = L6_2
          L10_2 = L3_2
          L7_2(L8_2, L9_2, L10_2)
        end
        L5_2 = L3_2.skills
        L5_2 = L5_2.HeroGaige_pasv2
        if L5_2 then
          L6_2 = L3_2.battle
          L6_2 = L6_2.rand
          L7_2 = L6_2
          L6_2 = L6_2.random
          L8_2 = 1
          L9_2 = 100
          L6_2 = L6_2(L7_2, L8_2, L9_2)
          L6_2 = L6_2 % 2
          L6_2 = L6_2 == 0
          if L6_2 then
            L8_2 = L5_2
            L7_2 = L5_2.take_effect_on
            L9_2 = A2_2
            L7_2(L8_2, L9_2)
          else
            L7_2 = Defs
            L7_2 = L7_2.buffs
            L7_2 = L7_2.by_id
            L8_2 = L5_2.def
            L8_2 = L8_2.script_args
            L8_2 = L8_2[3]
            L7_2 = L7_2[L8_2]
            L8_2 = common
            L8_2 = L8_2.wraptable
            L9_2 = L7_2
            L10_2 = {}
            L11_2 = L5_2.def
            L11_2 = L11_2.script_args
            L11_2 = L11_2[1]
            L10_2.HEALTH_SUPPLY = L11_2
            L8_2 = L8_2(L9_2, L10_2)
            L7_2 = L8_2
            L8_2 = Buff
            L8_2 = L8_2.create
            L9_2 = L7_2
            L10_2 = A2_2
            L11_2 = L3_2
            L8_2 = L8_2(L9_2, L10_2, L11_2)
            L10_2 = A2_2
            L9_2 = A2_2.add_buff
            L11_2 = L8_2
            L12_2 = L3_2
            L9_2(L10_2, L11_2, L12_2)
          end
        end
    end
  end
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = 0
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[3]
  L4_2 = 1.2
  L5_2 = A1_2.buff_def
  L5_2 = L5_2.shield_value
  L5_2 = L5_2 * L3_2
  L5_2 = L5_2 * L4_2
  L2_2 = L2_2 + L5_2
  return L2_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A2_2
  L4_2 = A2_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L5_2 = A2_2
  L4_2 = A2_2.is_invulnerable
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A2_2
    L4_2 = A2_2.add_invulnerable_popup
    L4_2(L5_2)
    L4_2 = false
    return L4_2
  end
  L4_2 = A1_2.affected_unit
  L4_2 = L4_2[A2_2]
  if L4_2 then
    L5_2 = A1_2.buff_def
    L5_2 = L5_2.time
    L4_2.timer = L5_2
    L5_2 = L4_2.max_shield
    L4_2.shield = L5_2
  else
    L6_2 = A1_2
    L5_2 = A1_2.create_buff
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.skill_field = "HeroGaige_atk2"
    L6_2 = L5_2.shield
    L5_2.max_shield = L6_2
    L6_2 = override_method
    L7_2 = L5_2.on_removed
    L8_2 = L3_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.on_removed = L6_2
    L6_2 = override_method
    L7_2 = L5_2.on_added
    L8_2 = L4_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.on_added = L6_2
    L7_2 = A2_2
    L6_2 = A2_2.add_buff
    L8_2 = L5_2
    L9_2 = A1_2.unit
    L6_2(L7_2, L8_2, L9_2)
  end
  L5_2 = A2_2.attribs
  L5_2 = L5_2.HP
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L5_2 = L5_2 * L6_2
  L5_2 = L5_2 * 0.01
  L6_2 = A2_2.hp
  if L5_2 > L6_2 then
    L6_2 = Defs
    L6_2 = L6_2.buffs
    L6_2 = L6_2.by_id
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[2]
    L6_2 = L6_2[L7_2]
    L7_2 = Buff
    L7_2 = L7_2.create
    L8_2 = L6_2
    L9_2 = A2_2
    L10_2 = A1_2.unit
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L9_2 = A2_2
    L8_2 = A2_2.add_buff
    L10_2 = L7_2
    L11_2 = A1_2.unit
    L8_2(L9_2, L10_2, L11_2)
  end
  L6_2 = true
  L7_2 = 0
  return L6_2, L7_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.target
  L3_2 = A1_2.unit
  if L2_2 == L3_2 then
    L3_2 = A1_2
    L2_2 = A1_2.take_effect_on
    L4_2 = A1_2.unit
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2
    L3_2 = A1_2
    L2_2(L3_2)
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.pasv_trigger
  if L3_2 then
    L3_2 = A1_2.skills
    L3_2 = L3_2.HeroGaige_pasv
    L4_2 = ipairs
    L5_2 = A1_2.pasv_trigger
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L10_2 = L3_2
      L9_2 = L3_2.take_effect_at
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
    A1_2.pasv_trigger = nil
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.shield
  if L2_2 then
    L2_2 = A1_2.shield
    if L2_2 <= 0 then
      L2_2 = A1_2.caster
      L3_2 = A1_2.unit
      L3_2 = L3_2.position
      L4_2 = L2_2.pasv_trigger
      if not L4_2 then
        L4_2 = {}
        L2_2.pasv_trigger = L4_2
      end
      L4_2 = table
      L4_2 = L4_2.insert
      L5_2 = L2_2.pasv_trigger
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
    end
  end
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.buff_def
  L3_2 = L3_2.shield_value
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L3_2 = L3_2 + L4_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroGaige_pasv
  if L4_2 then
    L5_2 = L4_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    L3_2 = L3_2 + L5_2
  end
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = A1_2.buff_def
  L7_2 = {}
  L7_2.shield_value = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = Buff
  L7_2 = L5_2
  L8_2 = A2_2
  L9_2 = A1_2.unit
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = override_method
  L8_2 = L6_2.on_removed_damage
  L9_2 = L10_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.on_removed_damage = L7_2
  return L6_2
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.def
  L3_2 = L3_2.skelet
  L5_2 = A2_2
  L4_2 = A2_2.load_art
  L6_2 = L0_1[L3_2]
  L6_2 = L6_2.sp3_beam
  L4_2(L5_2, L6_2)
end

L13_1 = hero
L14_1 = override_method
L15_1 = hero
L15_1 = L15_1.reset
L16_1 = L1_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.reset = L14_1
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroGaige_ult
if L13_1 then
  L14_1 = {}
  L13_1.affected_unit = L14_1
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L16_1 = L16_1.HeroDemonHunter_sword
  L14_1(L15_1, L16_1)
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L17_1 = hero
  L17_1 = L17_1.def
  L17_1 = L17_1.skelet
  L17_1 = L0_1[L17_1]
  L17_1 = L17_1.ult_goal
  L16_1 = L16_1[L17_1]
  L14_1(L15_1, L16_1)
  L14_1 = override_method
  L15_1 = L13_1.take_effect_on
  L16_1 = L5_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_on = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroGaige_atk
if L14_1 then
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_effect
  L17_1 = Defs
  L17_1 = L17_1.effects
  L17_1 = L17_1.by_name
  L18_1 = hero
  L18_1 = L18_1.def
  L18_1 = L18_1.skelet
  L18_1 = L0_1[L18_1]
  L18_1 = L18_1.atk_goal
  L17_1 = L17_1[L18_1]
  L15_1(L16_1, L17_1)
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroGaige_atk2
if L15_1 then
  L16_1 = {}
  L15_1.affected_unit = L16_1
  L16_1 = override_method
  L17_1 = L15_1.gs_by_buff
  L18_1 = L6_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.gs_by_buff = L16_1
  L16_1 = override_method
  L17_1 = L15_1.take_effect_on
  L18_1 = L7_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_on = L16_1
  L16_1 = hero
  L16_1 = L16_1.skills
  L16_1 = L16_1.HeroGaige_pasv
  if L16_1 then
    L17_1 = override_method
    L18_1 = L15_1.create_buff
    L19_1 = L11_1
    L17_1 = L17_1(L18_1, L19_1)
    L15_1.create_buff = L17_1
    L17_1 = hero
    L18_1 = override_method
    L19_1 = hero
    L19_1 = L19_1.do_delay_damage
    L20_1 = L9_1
    L18_1 = L18_1(L19_1, L20_1)
    L17_1.do_delay_damage = L18_1
  end
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroGaige_atk3
if L16_1 then
  L17_1 = override_method
  L18_1 = L16_1.preload_resources
  L19_1 = L12_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.preload_resources = L17_1
  L17_1 = override_method
  L18_1 = L16_1.do_attack
  L19_1 = L8_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.do_attack = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroGaige_pasv2
if L17_1 then
  L19_1 = L13_1
  L18_1 = L13_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L20_1 = L20_1.Harpy_smoke
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L13_1.power
  L20_1 = L2_1
  L18_1 = L18_1(L19_1, L20_1)
  L13_1.power = L18_1
end
