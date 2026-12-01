local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "model.battle.buffs.retract"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.caster
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroLich_atk4
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.is_alive
  L3_2 = L3_2(L4_2)
  if L3_2 and L2_2 then
    L3_2 = A1_2.caster
    L3_2 = L3_2.skills
    L3_2 = L3_2.HeroLich_ult
    L5_2 = L2_2
    L4_2 = L2_2.take_effect_on
    L6_2 = A1_2.unit
    L4_2(L5_2, L6_2)
    L4_2 = L3_2.retractioners
    L4_2 = L4_2 - 1
    L3_2.retractioners = L4_2
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.timer
  if L3_2 then
    L3_2 = A1_2.caster
    L3_2 = L3_2.skills
    L3_2 = L3_2.HeroLich_ult
    L4_2 = A1_2.timer
    L4_2 = L4_2 - A2_2
    A1_2.timer = L4_2
    L4_2 = L3_2.retractioners
    L4_2 = L4_2 == 0
    L5_2 = A1_2.timer
    if L5_2 < 0 or L4_2 then
      L5_2 = A1_2.unit
      L6_2 = L5_2
      L5_2 = L5_2.remove_buff
      L7_2 = A1_2
      L5_2(L6_2, L7_2)
    end
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.manual_target
  if not L4_2 then
    L4_2 = A1_2.target
  end
  A1_2.orig_target = L4_2
  A1_2.retractioners = 0
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.orig_target
  if A2_2 == L5_2 then
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L5_2 = L5_2[3002]
    L6_2 = Buff
    L6_2 = L6_2.create
    L7_2 = L5_2
    L8_2 = A1_2.orig_target
    L9_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L7_2 = override_method
    L8_2 = L6_2.on_removed
    L9_2 = L1_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.on_removed = L7_2
    L7_2 = override_method
    L8_2 = L6_2.update
    L9_2 = L2_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.update = L7_2
    L7_2 = A1_2.orig_target
    L8_2 = L7_2
    L7_2 = L7_2.add_buff
    L9_2 = L6_2
    L10_2 = L4_2
    L7_2(L8_2, L9_2, L10_2)
  else
    L5_2 = A2_2.def
    L5_2 = L5_2.no_retraction
    L5_2 = L5_2 == true
    L7_2 = A2_2
    L6_2 = A2_2.is_invulnerable
    L6_2 = L6_2(L7_2)
    if not L5_2 and not L6_2 then
      L7_2 = A1_2.orig_target
      L4_2.target = L7_2
      L7_2 = Defs
      L7_2 = L7_2.buffs
      L7_2 = L7_2.by_id
      L7_2 = L7_2[3001]
      L8_2 = L0_1.create
      L9_2 = L7_2
      L10_2 = A2_2
      L11_2 = A1_2.unit
      L12_2 = 70
      L13_2 = A1_2.orig_target
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
      L9_2 = override_method
      L10_2 = L8_2.on_removed
      L11_2 = L1_1
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.on_removed = L9_2
      L10_2 = A2_2
      L9_2 = A2_2.add_buff
      L11_2 = L8_2
      L12_2 = L4_2
      L9_2(L10_2, L11_2, L12_2)
      L10_2 = A2_2
      L9_2 = A2_2.add_effect
      L11_2 = {}
      L12_2 = Defs
      L12_2 = L12_2.effects
      L12_2 = L12_2.by_name
      L12_2 = L12_2.HeroLich_Sp1_Ring
      L11_2.def = L12_2
      L9_2(L10_2, L11_2)
      L9_2 = A1_2.retractioners
      L9_2 = L9_2 + 1
      A1_2.retractioners = L9_2
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroLich_atk4
  L7_2 = L6_2.def
  L7_2 = L7_2.base_value
  L4_2 = L4_2 + L7_2
  L8_2 = L4_2
  L9_2 = L5_2
  return L8_2, L9_2
end

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.caster
  L2_2 = L1_2.skills
  L2_2 = L2_2.HeroLich_atk2
  L3_2 = A0_2.unit
  L3_2 = L3_2.position
  L4_2 = L2_2.def
  L4_2 = L4_2.base_value
  A0_2.power = L4_2
  L5_2 = L1_2
  L4_2 = L1_2.get_affected_camp
  L7_2 = L2_2
  L6_2 = L2_2.affected_camp
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L5_2 = {}
  L6_2 = A0_2.power
  L5_2.amount = L6_2
  L6_2 = Constants
  L6_2 = L6_2.damage_type
  L6_2 = L6_2.phisical
  L5_2.damage_type = L6_2
  L5_2.field = "hp"
  L6_2 = A0_2.caster
  L5_2.source = L6_2
  L6_2 = ipairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L2_2.def
    L11_2 = L11_2.script_args
    L11_2 = L11_2[1]
    if not L11_2 then
      L11_2 = 100
    end
    L12_2 = Engine
    L12_2 = L12_2.calc_distance_linear
    L13_2 = L10_2.position
    L14_2 = L3_2
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L2_2.min_range
    if L12_2 >= L13_2 and L11_2 >= L12_2 then
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L1_2.reflection_damage
      L15_2 = {}
      L15_2.target = L10_2
      L15_2.dmg_data = L5_2
      L13_2(L14_2, L15_2)
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L6_1
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_removed_damage
  L6_2 = L7_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed_damage = L4_2
  return L3_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroLich_atk5
  if L6_2 and L5_2 then
    L8_2 = L6_2
    L7_2 = L6_2.take_effect_on
    L9_2 = A2_2
    L7_2(L8_2, L9_2)
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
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
      L3_2 = ipairs
      L4_2 = A1_2.reflection_damage
      if not L4_2 then
        L4_2 = {}
      end
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = L7_2.target
        if L8_2 then
          L8_2 = L7_2.target
          if L8_2 ~= A1_2 then
            L8_2 = L7_2.target
            L9_2 = L8_2
            L8_2 = L8_2.is_alive
            L8_2 = L8_2(L9_2)
            if L8_2 then
              L8_2 = L7_2.target
              L9_2 = L8_2
              L8_2 = L8_2.take_damage
              L10_2 = L7_2.dmg_data
              L8_2 = L8_2(L9_2, L10_2)
              if L8_2 then
                L9_2 = L7_2.target
                L10_2 = L9_2
                L9_2 = L9_2.add_effect
                L11_2 = {}
                L12_2 = Defs
                L12_2 = L12_2.effects
                L12_2 = L12_2.by_name
                L12_2 = L12_2.HeroRagnaros_Sp3_Explosion_snd
                L11_2.def = L12_2
                L9_2(L10_2, L11_2)
              end
            end
          end
        end
      end
    end
  end
  L3_2 = {}
  A1_2.reflection_damage = L3_2
end

L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroLich_ult
L13_1 = L11_1
L12_1 = L11_1.register_additional_buff
L14_1 = 3001
L12_1(L13_1, L14_1)
L13_1 = L11_1
L12_1 = L11_1.register_additional_buff
L14_1 = 3002
L12_1(L13_1, L14_1)
L13_1 = L11_1
L12_1 = L11_1.register_additional_effect
L14_1 = Defs
L14_1 = L14_1.effects
L14_1 = L14_1.by_name
L14_1 = L14_1.HeroLich_Sp1_Ring
L12_1(L13_1, L14_1)
L11_1.retractioners = 0
L12_1 = override_method
L13_1 = L11_1.take_effect_on
L14_1 = L4_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.take_effect_on = L12_1
L12_1 = override_method
L13_1 = L11_1.take_effect_at
L14_1 = L3_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.take_effect_at = L12_1
L12_1 = hero
L13_1 = {}
L12_1.reflection_damage = L13_1
L12_1 = hero
L13_1 = override_method
L14_1 = hero
L14_1 = L14_1.do_delay_damage
L15_1 = L10_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.do_delay_damage = L13_1
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroLich_atk2
if L12_1 then
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L15_1 = L15_1.HeroRagnaros_Sp3_Explosion_snd
  L13_1(L14_1, L15_1)
  L13_1 = override_method
  L14_1 = L12_1.create_buff
  L15_1 = L8_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.create_buff = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroLich_atk3
if L13_1 then
  L14_1 = override_method
  L15_1 = L13_1.take_effect_on
  L16_1 = L9_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_on = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroLich_atk4
if L14_1 then
  L15_1 = override_method
  L16_1 = L11_1.power
  L17_1 = L5_1
  L15_1 = L15_1(L16_1, L17_1)
  L11_1.power = L15_1
end
