local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1
L0_1 = 3001
L1_1 = require
L2_1 = "model.battle.buffs.retract"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.atk_goal = "HeroSuperheroine_atk_goal"
L3_1.atk3_bullet = "animation_HeroSuperheroine_sp3_bullet"
L3_1.atk3_goal = "HeroSuperheroine_sp3_goal"
L2_1.HeroSuperheroine = L3_1
L3_1 = {}
L3_1.atk_goal = "HeroSuperheroine_atk_goal"
L3_1.atk3_bullet = "animation_HeroSuperheroine_sp3_bullet"
L3_1.atk3_goal = "HeroSuperheroine_sp3_goal"
L2_1.HeroSuperheroine_epic_1 = L3_1
L3_1 = {}
L3_1.atk_goal = "HeroSuperheroine_epic_2_atk_goal"
L3_1.atk3_bullet = "animation_HeroSuperheroine_epic_2_sp3_bullet"
L3_1.atk3_goal = "HeroSuperheroine_epic_2_sp3_goal"
L2_1.HeroSuperheroine_epic_2 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroSuperheroine_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroSuperheroine_atk3
  if L3_2 then
    L5_2 = L3_2.def
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L7_2 = L2_1[L2_2]
    L7_2 = L7_2.atk_goal
    L6_2 = L6_2[L7_2]
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L5_2
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L2_1[L2_2]
    L11_2 = L11_2.atk_goal
    L10_2 = L10_2[L11_2]
    L9_2.impact_effect = L10_2
    L10_2 = L2_1[L2_2]
    L10_2 = L10_2.atk_goal
    L9_2.impact_effect_name = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L3_2.def = L7_2
  end
  if L4_2 then
    L5_2 = L4_2.def
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2
    L8_2 = {}
    L9_2 = L2_1[L2_2]
    L9_2 = L9_2.atk3_bullet
    L8_2.tile_art = L9_2
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L2_1[L2_2]
    L10_2 = L10_2.atk3_goal
    L9_2 = L9_2[L10_2]
    L8_2.point_effect = L9_2
    L9_2 = L2_1[L2_2]
    L9_2 = L9_2.atk3_goal
    L8_2.point_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.def = L6_2
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.need_pasv_cast
  if L3_2 then
    L3_2 = ipairs
    L4_2 = A1_2.need_pasv_cast
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = A1_2.skills
      L8_2 = L8_2.HeroSuperheroine_pasv
      if L8_2 then
        L10_2 = L7_2
        L9_2 = L7_2.is_alive
        L9_2 = L9_2(L10_2)
        if L9_2 then
          L10_2 = L8_2
          L9_2 = L8_2.take_effect_on
          L11_2 = L7_2
          L9_2(L10_2, L11_2)
        end
      end
    end
    A1_2.need_pasv_cast = nil
  end
  L3_2 = A1_2.need_pasv2_cast
  if L3_2 then
    L3_2 = ipairs
    L4_2 = A1_2.need_pasv2_cast
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = A1_2.skills
      L8_2 = L8_2.HeroSuperheroine_pasv2
      if L8_2 then
        L10_2 = L7_2
        L9_2 = L7_2.is_alive
        L9_2 = L9_2(L10_2)
        if L9_2 then
          L10_2 = L8_2
          L9_2 = L8_2.take_effect_on
          L11_2 = L7_2
          L9_2(L10_2, L11_2)
        end
      end
    end
    A1_2.need_pasv2_cast = nil
  end
  L3_2 = A1_2.need_pasv2_silence_cast
  if L3_2 then
    L3_2 = ipairs
    L4_2 = A1_2.need_pasv2_silence_cast
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = A1_2.skills
      L8_2 = L8_2.HeroSuperheroine_pasv2
      if L8_2 then
        L10_2 = L7_2
        L9_2 = L7_2.is_alive
        L9_2 = L9_2(L10_2)
        if L9_2 then
          L9_2 = Buff
          L9_2 = L9_2.create
          L10_2 = Defs
          L10_2 = L10_2.buffs
          L10_2 = L10_2.by_id
          L11_2 = L8_2.def
          L11_2 = L11_2.script_args
          L11_2 = L11_2[2]
          L10_2 = L10_2[L11_2]
          L11_2 = L7_2
          L12_2 = A1_2
          L9_2 = L9_2(L10_2, L11_2, L12_2)
          L11_2 = L7_2
          L10_2 = L7_2.add_buff
          L12_2 = L9_2
          L13_2 = A1_2
          L10_2(L11_2, L12_2, L13_2)
        end
      end
    end
    A1_2.need_pasv2_silence_cast = nil
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroSuperheroine_pasv
  L4_2 = L3_2.affected_unit
  L5_2 = A1_2.unit
  L4_2[L5_2] = nil
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroSuperheroine_pasv
  L4_2 = L3_2.affected_unit
  L5_2 = A1_2.unit
  L4_2[L5_2] = A1_2
  L4_2 = A0_2
  L5_2 = A1_2
  return L4_2(L5_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.affected_unit
  if L3_2 then
    L3_2 = A1_2.affected_unit
    L3_2 = L3_2[A2_2]
    if L3_2 then
      L3_2 = A1_2.affected_unit
      L3_2 = L3_2[A2_2]
      L4_2 = A1_2.buff_def
      L4_2 = L4_2.time
      L3_2.timer = L4_2
  end
  else
    L4_2 = A1_2
    L3_2 = A1_2.create_buff
    L5_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = override_method
    L5_2 = L3_2.on_removed
    L6_2 = L5_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.on_removed = L4_2
    L4_2 = override_method
    L5_2 = L3_2.on_added
    L6_2 = L6_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.on_added = L4_2
    L5_2 = A2_2
    L4_2 = A2_2.add_buff
    L6_2 = L3_2
    L7_2 = A1_2.unit
    L4_2(L5_2, L6_2, L7_2)
  end
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.skills
  L2_2 = L2_2.HeroSuperheroine_pasv
  if L2_2 then
    L3_2 = A0_2.need_pasv_cast
    if not L3_2 then
      L3_2 = {}
      A0_2.need_pasv_cast = L3_2
    end
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = A0_2.need_pasv_cast
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.take_damage
    L8_2 = {}
    L9_2 = A1_2.def
    L9_2 = L9_2.script_args
    L9_2 = L9_2[1]
    L8_2.amount = L9_2
    L9_2 = Constants
    L9_2 = L9_2.damage_type
    L9_2 = L9_2.holy
    L8_2.damage_type = L9_2
    L8_2.field = "mp"
    L9_2 = A1_2.unit
    L8_2.source = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A1_2.unit
    L7_2 = L7_2.skills
    L7_2 = L7_2.HeroSuperheroine_pasv2
    if L7_2 and L6_2 and 0 < L6_2 then
      L8_2 = A1_2.unit
      L8_2 = L8_2.need_pasv2_cast
      if not L8_2 then
        L8_2 = A1_2.unit
        L9_2 = {}
        L8_2.need_pasv2_cast = L9_2
      end
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A1_2.unit
      L9_2 = L9_2.need_pasv2_cast
      L10_2 = A2_2
      L8_2(L9_2, L10_2)
    end
    L8_2 = L8_1
    L9_2 = A1_2.unit
    L10_2 = A2_2
    L8_2(L9_2, L10_2)
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroSuperheroine_atk2
  L4_2 = L3_2.affected_unit
  L5_2 = A1_2.unit
  L4_2[L5_2] = nil
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroSuperheroine_atk2
  L4_2 = L3_2.affected_unit
  L5_2 = A1_2.unit
  L4_2[L5_2] = A1_2
  L4_2 = A0_2
  L5_2 = A1_2
  return L4_2(L5_2)
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.affected_unit
  if L3_2 then
    L3_2 = A1_2.affected_unit
    L3_2 = L3_2[A2_2]
    if L3_2 then
      L3_2 = A1_2.affected_unit
      L3_2 = L3_2[A2_2]
      L4_2 = A1_2.buff_def
      L4_2 = L4_2.time
      L3_2.timer = L4_2
  end
  else
    L4_2 = A1_2
    L3_2 = A1_2.create_buff
    L5_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = override_method
    L5_2 = L3_2.on_removed
    L6_2 = L10_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.on_removed = L4_2
    L4_2 = override_method
    L5_2 = L3_2.on_added
    L6_2 = L11_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.on_added = L4_2
    L5_2 = A2_2
    L4_2 = A2_2.add_buff
    L6_2 = L3_2
    L7_2 = A1_2.unit
    L4_2(L5_2, L6_2, L7_2)
  end
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = A1_2.dmg_mod
  A2_2 = A2_2 * L4_2
  L4_2 = A2_2
  L5_2 = A3_2
  return L4_2, L5_2
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_damaged
  L6_2 = L13_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_damaged = L4_2
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L3_2.dmg_mod = L4_2
  return L3_2
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L8_1
    L5_2 = A1_2.unit
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
  end
end

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A2_2
    L4_2 = A2_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A1_2.target
      if A2_2 ~= L4_2 then
        L5_2 = A2_2
        L4_2 = A2_2.is_alive
        L4_2 = L4_2(L5_2)
        if L4_2 then
          L4_2 = A2_2.def
          L4_2 = L4_2.no_retraction
          if not L4_2 then
            L5_2 = A2_2
            L4_2 = A2_2.is_invulnerable
            L4_2 = L4_2(L5_2)
            if not L4_2 then
              L4_2 = A1_2.unit
              L5_2 = Defs
              L5_2 = L5_2.buffs
              L5_2 = L5_2.by_id
              L6_2 = L0_1
              L5_2 = L5_2[L6_2]
              L6_2 = Buff
              L6_2 = L6_2.check_add_buff
              L7_2 = L4_2.battle
              L7_2 = L7_2.rand
              L8_2 = L5_2
              L9_2 = A1_2.level
              L10_2 = A2_2
              L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
              if L6_2 then
                L8_2 = L1_1.create
                L9_2 = L5_2
                L10_2 = A2_2
                L11_2 = L4_2
                L12_2 = 70
                L13_2 = A1_2.target
                L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
                L10_2 = A2_2
                L9_2 = A2_2.add_buff
                L11_2 = L8_2
                L12_2 = L4_2
                L9_2(L10_2, L11_2, L12_2)
              end
            end
          end
        end
      end
      L4_2 = L8_1
      L5_2 = A1_2.unit
      L6_2 = A2_2
      L4_2(L5_2, L6_2)
    end
  end
end

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroSuperheroine_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.plus_mul
    L8_2 = A1_2.unit
    L8_2 = L8_2.attribs
    L9_2 = L6_2.def
    L9_2 = L9_2.plus_attr
    L8_2 = L8_2[L9_2]
    if not L8_2 then
      L8_2 = 0
    end
    L9_2 = L7_2 * L8_2
    L10_2 = L6_2.def
    L10_2 = L10_2.script_args
    L10_2 = L10_2[1]
    L9_2 = L9_2 + L10_2
    L4_2 = L4_2 + L9_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.need_pasv2_silence_cast
  if not L3_2 then
    L3_2 = {}
    L2_2.need_pasv2_silence_cast = L3_2
  end
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = L2_2.need_pasv2_silence_cast
  L5_2 = A1_2.unit
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L18_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  return L3_2
end

function L20_1(A0_2, A1_2, A2_2)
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
  L6_2 = L2_1[L3_2]
  L6_2 = L6_2.atk3_bullet
  L4_2(L5_2, L6_2)
end

L21_1 = hero
L22_1 = override_method
L23_1 = hero
L23_1 = L23_1.reset
L24_1 = L3_1
L22_1 = L22_1(L23_1, L24_1)
L21_1.reset = L22_1
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroSuperheroine_atk
if L21_1 then
  L23_1 = L21_1
  L22_1 = L21_1.register_additional_effect
  L24_1 = Defs
  L24_1 = L24_1.effects
  L24_1 = L24_1.by_name
  L25_1 = hero
  L25_1 = L25_1.def
  L25_1 = L25_1.skelet
  L25_1 = L2_1[L25_1]
  L25_1 = L25_1.atk_goal
  L24_1 = L24_1[L25_1]
  L22_1(L23_1, L24_1)
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroSuperheroine_ult
if L22_1 then
  L23_1 = override_method
  L24_1 = L22_1.take_effect_on
  L25_1 = L9_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.take_effect_on = L23_1
end
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroSuperheroine_atk2
if L23_1 then
  L24_1 = {}
  L23_1.affected_unit = L24_1
  L24_1 = override_method
  L25_1 = L23_1.try_apply_buff
  L26_1 = L12_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.try_apply_buff = L24_1
  L24_1 = override_method
  L25_1 = L23_1.create_buff
  L26_1 = L14_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.create_buff = L24_1
end
L24_1 = hero
L24_1 = L24_1.skills
L24_1 = L24_1.HeroSuperheroine_atk3
if L24_1 then
  L26_1 = L24_1
  L25_1 = L24_1.register_additional_effect
  L27_1 = Defs
  L27_1 = L27_1.effects
  L27_1 = L27_1.by_name
  L28_1 = hero
  L28_1 = L28_1.def
  L28_1 = L28_1.skelet
  L28_1 = L2_1[L28_1]
  L28_1 = L28_1.atk3_goal
  L27_1 = L27_1[L28_1]
  L25_1(L26_1, L27_1)
  L25_1 = override_method
  L26_1 = L24_1.preload_resources
  L27_1 = L20_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.preload_resources = L25_1
  L25_1 = override_method
  L26_1 = L24_1.take_effect_on
  L27_1 = L16_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.take_effect_on = L25_1
end
L25_1 = hero
L25_1 = L25_1.skills
L25_1 = L25_1.HeroSuperheroine_pasv
if L25_1 then
  L26_1 = {}
  L25_1.affected_unit = L26_1
  L26_1 = override_method
  L27_1 = L23_1.take_effect_on
  L28_1 = L15_1
  L26_1 = L26_1(L27_1, L28_1)
  L23_1.take_effect_on = L26_1
  L26_1 = override_method
  L27_1 = L25_1.try_apply_buff
  L28_1 = L7_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.try_apply_buff = L26_1
end
L26_1 = hero
L26_1 = L26_1.skills
L26_1 = L26_1.HeroSuperheroine_pasv2
if L26_1 and L22_1 then
  L28_1 = L26_1
  L27_1 = L26_1.register_additional_buff
  L29_1 = L26_1.def
  L29_1 = L29_1.script_args
  L29_1 = L29_1[2]
  L27_1(L28_1, L29_1)
  L27_1 = override_method
  L28_1 = L22_1.power
  L29_1 = L17_1
  L27_1 = L27_1(L28_1, L29_1)
  L22_1.power = L27_1
  L27_1 = override_method
  L28_1 = L26_1.create_buff
  L29_1 = L19_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.create_buff = L27_1
end
if L25_1 or L26_1 then
  L27_1 = hero
  L28_1 = override_method
  L29_1 = hero
  L29_1 = L29_1.do_delay_damage
  L30_1 = L4_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.do_delay_damage = L28_1
end
