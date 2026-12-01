local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = {}
L1_1 = {}
L1_1.atk_goal = "HeroTalos_atk_goal"
L1_1.sp1_goal = "HeroTalos_sp1_goal"
L1_1.sp2_goal = "HeroTalos_sp2_goal"
L1_1.sp3_goal = "HeroTalos_sp3_goal"
L0_1.HeroTalos = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroTalos_epic_1_atk_goal"
L1_1.sp1_goal = "HeroTalos_sp1_goal"
L1_1.sp2_goal = "HeroTalos_sp2_goal"
L1_1.sp3_goal = "HeroTalos_sp3_goal"
L0_1.HeroTalos_epic_1 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroTalos_epic_2_atk_goal"
L1_1.sp1_goal = "HeroTalos_epic_2_sp1_goal"
L1_1.sp2_goal = "HeroTalos_epic_2_sp2_goal"
L1_1.sp3_goal = "HeroTalos_epic_2_sp3_goal"
L0_1.HeroTalos_epic_2 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroTalos_epic_3_atk_goal"
L1_1.sp1_goal = "HeroTalos_epic_3_sp1_goal"
L1_1.sp2_goal = "HeroTalos_epic_3_sp2_goal"
L1_1.sp3_goal = "HeroTalos_epic_3_sp3_goal"
L0_1.HeroTalos_epic_3 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroTalos_heroic_1_atk_goal"
L1_1.sp1_goal = "HeroTalos_heroic_1_sp1_goal"
L1_1.sp2_goal = "HeroTalos_heroic_1_sp2_goal"
L1_1.sp3_goal = "HeroTalos_heroic_1_sp3_goal"
L0_1.HeroTalos_heroic_1 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroTalos_ult
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroTalos_atk
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroTalos_atk2
  L6_2 = A1_2.skills
  L6_2 = L6_2.HeroTalos_atk3
  if L4_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L4_2.def
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L0_1[L2_2]
    L11_2 = L11_2.atk_goal
    L10_2 = L10_2[L11_2]
    L9_2.impact_effect = L10_2
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.atk_goal
    L9_2.impact_effect_name = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L4_2.def = L7_2
  end
  if L3_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L3_2.buff_def
    L9_2 = {}
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp1_goal
    L9_2.effect_name = L10_2
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L0_1[L2_2]
    L11_2 = L11_2.sp1_goal
    L10_2 = L10_2[L11_2]
    L9_2.effect = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L3_2.buff_def = L7_2
  end
  if L5_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L5_2.def
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L0_1[L2_2]
    L11_2 = L11_2.sp2_goal
    L10_2 = L10_2[L11_2]
    L9_2.impact_effect = L10_2
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp2_goal
    L9_2.impact_effect_name = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L5_2.def = L7_2
  end
  if L6_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L6_2.def
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L0_1[L2_2]
    L11_2 = L11_2.sp3_goal
    L10_2 = L10_2[L11_2]
    L9_2.impact_effect = L10_2
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp3_goal
    L9_2.impact_effect_name = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.def = L7_2
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.def
    L6_2 = L6_2.plus_mul
    L7_2 = A1_2.unit
    L7_2 = L7_2.attribs
    L8_2 = A1_2.def
    L8_2 = L8_2.plus_attr
    L7_2 = L7_2[L8_2]
    if not L7_2 then
      L7_2 = 0
    end
    L8_2 = L6_2 * L7_2
    L9_2 = A1_2.def
    L9_2 = L9_2.script_args
    L9_2 = L9_2[1]
    L8_2 = L8_2 + L9_2
    L9_2 = A1_2.unit
    L9_2 = L9_2.skills
    L9_2 = L9_2.HeroTalos_pasv2
    if L9_2 then
      L10_2 = L9_2.def
      L6_2 = L10_2.plus_mul
      L10_2 = A1_2.unit
      L10_2 = L10_2.attribs
      L11_2 = L9_2.def
      L11_2 = L11_2.plus_attr
      L10_2 = L10_2[L11_2]
      L7_2 = L10_2 or L7_2
      if not L10_2 then
        L7_2 = 0
      end
      L10_2 = L6_2 * L7_2
      L10_2 = L8_2 + L10_2
      L11_2 = L9_2.def
      L11_2 = L11_2.script_args
      L11_2 = L11_2[3]
      L8_2 = L10_2 + L11_2
    end
    L10_2 = A1_2.unit
    L11_2 = L10_2
    L10_2 = L10_2.take_heal
    L12_2 = L8_2
    L13_2 = "hp"
    L14_2 = A1_2.unit
    L10_2(L11_2, L12_2, L13_2, L14_2)
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L3_1(A0_2, A1_2, ...)
  local L2_2
  L2_2 = A1_2.atk2_shield_buff_active
  L2_2 = 0 < L2_2
  return L2_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.caster
  L3_2 = A1_2.caster
  L3_2 = L3_2.atk2_shield_buff_active
  L3_2 = L3_2 + 1
  L2_2.atk2_shield_buff_active = L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.caster
  L3_2 = A1_2.caster
  L3_2 = L3_2.atk2_shield_buff_active
  L3_2 = L3_2 - 1
  L2_2.atk2_shield_buff_active = L3_2
  L2_2 = A1_2.caster
  L3_2 = A1_2.caster
  L3_2 = L3_2.atk2_shield_buff_active
  if L3_2 < 0 then
    L3_2 = 0
    if L3_2 then
      goto lbl_16
    end
  end
  L3_2 = A1_2.caster
  L3_2 = L3_2.atk2_shield_buff_active
  ::lbl_16::
  L2_2.atk2_shield_buff_active = L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L6_2 = L4_2.skills
  L6_2 = L6_2.HeroTalos_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L5_2 = L5_2 + L7_2
  end
  L7_2 = common
  L7_2 = L7_2.wraptable
  L8_2 = Defs
  L8_2 = L8_2.buffs
  L8_2 = L8_2.by_id
  L9_2 = A1_2.def
  L9_2 = L9_2.script_args
  L9_2 = L9_2[2]
  L8_2 = L8_2[L9_2]
  L9_2 = {}
  L9_2.shield_value = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = Buff
  L8_2 = L8_2.create
  L9_2 = L7_2
  L10_2 = L4_2
  L11_2 = L4_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = override_method
  L10_2 = L8_2.on_added
  L11_2 = L4_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.on_added = L9_2
  L9_2 = override_method
  L10_2 = L8_2.on_removed
  L11_2 = L5_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.on_removed = L9_2
  L10_2 = L4_2
  L9_2 = L4_2.add_buff
  L11_2 = L8_2
  L12_2 = L4_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = A0_2
  L10_2 = A1_2
  L11_2 = A2_2
  L12_2 = A3_2
  L9_2(L10_2, L11_2, L12_2)
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A3_2.jumps_remaining
    if L6_2 then
      L6_2 = A3_2.jumps_remaining
      L7_2 = A1_2.def
      L7_2 = L7_2.chain_jumps
      L7_2 = L7_2 - 1
      if L6_2 == L7_2 then
        L6_2 = Defs
        L6_2 = L6_2.buffs
        L6_2 = L6_2.by_id
        L7_2 = A1_2.def
        L7_2 = L7_2.script_args
        L7_2 = L7_2[3]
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
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[2]
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = A1_2.buff_def
  L6_2 = {}
  L7_2 = A2_2.attribs
  L7_2 = L7_2.PHYSICAL_ARMOR
  L7_2 = -L7_2
  L7_2 = L7_2 * L3_2
  L6_2.PHYSICAL_ARMOR = L7_2
  L7_2 = A2_2.attribs
  L7_2 = L7_2.MAGIC_RESISTANCE
  L7_2 = -L7_2
  L7_2 = L7_2 * L3_2
  L6_2.MAGIC_RESISTANCE = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = Buff
  L5_2 = L5_2.create
  L6_2 = L4_2
  L7_2 = A2_2
  L8_2 = A1_2.unit
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  return L5_2
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = nil
  if 0 < L3_2 then
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = A1_2.reflection_damage
    L7_2 = {}
    L8_2 = A2_2.source
    L7_2.target = L8_2
    L7_2.dmg = L3_2
    L5_2(L6_2, L7_2)
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.reflection_damage
  L3_2 = L3_2[1]
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = A1_2.skills
      L3_2 = L3_2.HeroTalos_pasv
      L4_2 = ipairs
      L5_2 = A1_2.reflection_damage
      if not L5_2 then
        L5_2 = {}
      end
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = L8_2.target
        if L9_2 then
          L9_2 = L8_2.target
          if L9_2 ~= A1_2 then
            L9_2 = L8_2.target
            L10_2 = L9_2
            L9_2 = L9_2.is_alive
            L9_2 = L9_2(L10_2)
            if L9_2 then
              L9_2 = L8_2.dmg
              L10_2 = L3_2.def
              L10_2 = L10_2.script_args
              L10_2 = L10_2[1]
              L9_2 = L9_2 * L10_2
              L10_2 = L3_2.def
              L10_2 = L10_2.base_value
              L9_2 = L9_2 + L10_2
              L10_2 = L8_2.target
              L11_2 = L10_2
              L10_2 = L10_2.take_damage
              L12_2 = {}
              L12_2.amount = L9_2
              L13_2 = Constants
              L13_2 = L13_2.damage_type
              L13_2 = L13_2.magic
              L12_2.damage_type = L13_2
              L12_2.field = "hp"
              L12_2.source = A1_2
              L10_2(L11_2, L12_2)
              L11_2 = A1_2
              L10_2 = A1_2.take_heal
              L12_2 = L3_2.def
              L12_2 = L12_2.script_args
              L12_2 = L12_2[2]
              L12_2 = L9_2 * L12_2
              L13_2 = "hp"
              L14_2 = A1_2
              L10_2(L11_2, L12_2, L13_2, L14_2)
              L11_2 = A1_2
              L10_2 = A1_2.add_effect
              L12_2 = {}
              L13_2 = Defs
              L13_2 = L13_2.effects
              L13_2 = L13_2.by_name
              L13_2 = L13_2.heal_plus
              L12_2.def = L13_2
              L10_2(L11_2, L12_2)
            end
          end
        end
      end
    end
  end
  L3_2 = {}
  A1_2.reflection_damage = L3_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroTalos_pasv2
  if L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.power
    L9_2 = A2_2
    L10_2 = A3_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L7_2 = L4_2 + L7_2
    L8_2 = A1_2.unit
    L8_2 = L8_2.attribs
    L8_2 = L8_2.HP
    L9_2 = L6_2.def
    L9_2 = L9_2.script_args
    L9_2 = L9_2[2]
    L8_2 = L8_2 * L9_2
    L4_2 = L7_2 + L8_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L12_1 = hero
L13_1 = override_method
L14_1 = hero
L14_1 = L14_1.reset
L15_1 = L1_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.reset = L13_1
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroTalos_atk
if L12_1 then
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L16_1 = hero
  L16_1 = L16_1.def
  L16_1 = L16_1.skelet
  L16_1 = L0_1[L16_1]
  L16_1 = L16_1.atk_goal
  L15_1 = L15_1[L16_1]
  L13_1(L14_1, L15_1)
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroTalos_ult
if L13_1 then
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L17_1 = hero
  L17_1 = L17_1.def
  L17_1 = L17_1.skelet
  L17_1 = L0_1[L17_1]
  L17_1 = L17_1.sp1_goal
  L16_1 = L16_1[L17_1]
  L14_1(L15_1, L16_1)
  L14_1 = override_method
  L15_1 = L13_1.take_effect_on
  L16_1 = L2_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_on = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroTalos_atk2
if L14_1 then
  L15_1 = hero
  L15_1.atk2_shield_buff_active = 0
  L15_1 = hero
  L16_1 = override_method
  L17_1 = hero
  L17_1 = L17_1.is_force_target
  L18_1 = L3_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.is_force_target = L16_1
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_buff
  L17_1 = L14_1.def
  L17_1 = L17_1.script_args
  L17_1 = L17_1[2]
  L15_1(L16_1, L17_1)
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_effect
  L17_1 = Defs
  L17_1 = L17_1.effects
  L17_1 = L17_1.by_name
  L18_1 = hero
  L18_1 = L18_1.def
  L18_1 = L18_1.skelet
  L18_1 = L0_1[L18_1]
  L18_1 = L18_1.sp2_goal
  L17_1 = L17_1[L18_1]
  L15_1(L16_1, L17_1)
  L15_1 = override_method
  L16_1 = L14_1.take_effect_at
  L17_1 = L6_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.take_effect_at = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroTalos_atk3
if L15_1 then
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_buff
  L18_1 = L15_1.def
  L18_1 = L18_1.script_args
  L18_1 = L18_1[3]
  L16_1(L17_1, L18_1)
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L19_1 = hero
  L19_1 = L19_1.def
  L19_1 = L19_1.skelet
  L19_1 = L0_1[L19_1]
  L19_1 = L19_1.sp3_goal
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
  L16_1 = override_method
  L17_1 = L15_1.create_buff
  L18_1 = L8_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.create_buff = L16_1
  L16_1 = override_method
  L17_1 = L15_1.take_effect_on
  L18_1 = L7_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_on = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroTalos_pasv
if L16_1 then
  L17_1 = hero
  L18_1 = {}
  L17_1.reflection_damage = L18_1
  L17_1 = hero
  L18_1 = override_method
  L19_1 = hero
  L19_1 = L19_1.take_damage
  L20_1 = L9_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_damage = L18_1
  L17_1 = hero
  L18_1 = override_method
  L19_1 = hero
  L19_1 = L19_1.do_delay_damage
  L20_1 = L10_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.do_delay_damage = L18_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroTalos_pasv2
if L13_1 and L17_1 then
  L18_1 = override_method
  L19_1 = L13_1.power
  L20_1 = L11_1
  L18_1 = L18_1(L19_1, L20_1)
  L13_1.power = L18_1
end
