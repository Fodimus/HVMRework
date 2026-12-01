local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = hero
L0_1.company_boss = true

function L0_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.shield
  if L5_2 then
    L6_2 = A1_2
    L5_2 = A1_2.add_absorb_stat
    L7_2 = A2_2
    L5_2(L6_2, L7_2)
    L5_2 = A1_2.shield
    L5_2 = -L5_2
    L6_2 = A1_2.shield
    L6_2 = L6_2 - A2_2
    A1_2.shield = L6_2
    L6_2 = A1_2.shield
    if L6_2 < 0 then
      L7_2 = L4_2
      L6_2 = L4_2.remove_buff
      L8_2 = A1_2
      L6_2(L7_2, L8_2)
      L7_2 = L4_2
      L6_2 = L4_2.add_info_popup
      L8_2 = {}
      L8_2.field = "hp"
      L9_2 = {}
      L10_2 = {}
      L10_2.key = "battle.popup.shield_damage"
      L11_2 = " "
      L12_2 = math
      L12_2 = L12_2.modf
      L13_2 = L5_2
      L12_2 = L12_2(L13_2)
      L11_2 = L11_2 .. L12_2
      L9_2[1] = L10_2
      L9_2[2] = L11_2
      L8_2.str = L9_2
      L6_2(L7_2, L8_2)
      L6_2 = A1_2.shield
      L6_2 = -L6_2
      return L6_2
    else
      L5_2 = -A2_2
    end
    L7_2 = L4_2
    L6_2 = L4_2.add_info_popup
    L8_2 = {}
    L8_2.field = "hp"
    L9_2 = {}
    L10_2 = {}
    L10_2.key = "battle.popup.shield_damage"
    L11_2 = " "
    L12_2 = math
    L12_2 = L12_2.modf
    L13_2 = L5_2
    L12_2 = L12_2(L13_2)
    L11_2 = L11_2 .. L12_2
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L8_2.str = L9_2
    L6_2(L7_2, L8_2)
    L6_2 = 0
    return L6_2
  end
  return A2_2
end

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L5_2 = 242
    L6_2 = L4_2.attribs
    L6_2 = L6_2.HP
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L6_2 = L6_2 * L7_2
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = Defs
    L8_2 = L8_2.buffs
    L8_2 = L8_2.by_id
    L8_2 = L8_2[L5_2]
    L9_2 = {}
    L9_2.shield_value = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = Buff
    L8_2 = L8_2.create
    L9_2 = L7_2
    L10_2 = L4_2
    L11_2 = L4_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L10_2 = L4_2
    L9_2 = L4_2.add_buff
    L11_2 = L8_2
    L12_2 = L4_2
    L9_2(L10_2, L11_2, L12_2)
    L4_2.shield = true
    L9_2 = override_method
    L10_2 = L8_2.on_damaged
    L11_2 = L0_1
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.on_damaged = L9_2
  else
    L6_2 = L4_2
    L5_2 = L4_2.remove_buff_by_id
    L7_2 = 242
    L5_2(L6_2, L7_2)
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  if not A2_2 then
    A2_2 = A0_2.unit
  end
  L3_2 = assert
  L4_2 = A2_2
  L3_2(L4_2)
  L3_2 = assert
  L4_2 = A1_2
  L3_2(L4_2)
  L4_2 = A1_2
  L3_2 = A1_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[2]
  L5_2 = A1_2
  L4_2 = A1_2.is_invulnerable
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.add_invulnerable_popup
    L4_2(L5_2)
    L4_2 = false
    return L4_2
  end
  L4_2 = A0_2.unit
  L5_2 = A0_2.def
  L6_2 = L5_2.damage_type
  L7_2 = common
  L7_2 = L7_2.iif
  L8_2 = L5_2.affect_mp
  L9_2 = "mp"
  L10_2 = "hp"
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = 0
  L9_2 = L5_2.impact_effect
  if L9_2 and 0 < L3_2 then
    L9_2 = {}
    L10_2 = L5_2.impact_effect
    L9_2.def = L10_2
    L9_2.external = true
    L9_2.shader_finish = true
    L11_2 = A1_2
    L10_2 = A1_2.add_effect
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  if L6_2 ~= 0 then
    L10_2 = A0_2
    L9_2 = A0_2.power
    L11_2 = A2_2
    L12_2 = A1_2
    L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2)
    L9_2 = L9_2 * L3_2
    L11_2 = Constants
    L11_2 = L11_2.damage_type
    L11_2 = L11_2.phisical
    if L6_2 == L11_2 then
      L11_2 = L5_2.no_dodge
      if not L11_2 then
        L11_2 = math
        L11_2 = L11_2.max
        L12_2 = 0
        L13_2 = A1_2.attribs
        L13_2 = L13_2.DODGE
        L14_2 = L4_2.attribs
        L14_2 = L14_2.HIT
        L13_2 = L13_2 - L14_2
        L11_2 = L11_2(L12_2, L13_2)
        L12_2 = 100 + L11_2
        L12_2 = L11_2 / L12_2
        L13_2 = A0_2.unit
        L13_2 = L13_2.battle
        L13_2 = L13_2.rand
        L14_2 = L13_2
        L13_2 = L13_2.rand
        L13_2 = L13_2(L14_2)
        L14_2 = L12_2 <= L13_2
        if not L14_2 then
          L16_2 = A1_2
          L15_2 = A1_2.on_hit_miss
          L17_2 = A0_2
          L15_2(L16_2, L17_2)
          L16_2 = A1_2
          L15_2 = A1_2.add_dodge_popup
          L15_2(L16_2)
          L15_2 = false
          return L15_2
        end
      end
    end
    L12_2 = A0_2
    L11_2 = A0_2.get_damage
    L13_2 = A1_2
    L14_2 = L9_2
    L15_2 = L6_2
    L16_2 = L7_2
    L17_2 = L4_2
    L18_2 = L5_2.crit
    L18_2 = L18_2 / 100
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L8_2 = L11_2
    if not L8_2 or L8_2 == 0 then
      L11_2 = false
      return L11_2
    end
  end
  L9_2 = true
  L10_2 = L8_2
  return L9_2, L10_2
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = false
  L5_2 = ipairs
  L6_2 = A2_2.def
  L6_2 = L6_2.tags
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    if L9_2 == "fly" then
      L4_2 = true
      break
    end
  end
  if L4_2 then
    L5_2 = L2_1
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
  else
    L5_2 = 243
    L6_2 = Defs
    L6_2 = L6_2.buffs
    L6_2 = L6_2.by_id
    L6_2 = L6_2[L5_2]
    L7_2 = 246
    L8_2 = Defs
    L8_2 = L8_2.buffs
    L8_2 = L8_2.by_id
    L8_2 = L8_2[L7_2]
    L10_2 = A2_2
    L9_2 = A2_2.add_buff
    L11_2 = L6_2
    L12_2 = A1_2.unit
    L9_2(L10_2, L11_2, L12_2)
    L10_2 = A2_2
    L9_2 = A2_2.add_buff
    L11_2 = L8_2
    L12_2 = A1_2.unit
    L9_2(L10_2, L11_2, L12_2)
    L9_2 = A0_2
    L10_2 = A1_2
    L11_2 = A2_2
    L12_2 = A3_2
    L9_2(L10_2, L11_2, L12_2)
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.casting
  if L4_2 then
    L4_2 = A1_2.attack_counter
    if L4_2 == 1 then
      L4_2 = A1_2.unit
      L5_2 = false
      L6_2 = ipairs
      L7_2 = L4_2.buff_list
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        L11_2 = L10_2.def
        L11_2 = L11_2.id
        if L11_2 == 242 then
          L5_2 = true
          break
        end
      end
      if not L5_2 then
        L7_2 = A1_2
        L6_2 = A1_2.interrupt
        L6_2(L7_2)
        L4_2.change_damage = true
      end
    end
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.add_projectile
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = nil
  return L3_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = 245
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L7_2 = A2_2
  L6_2 = A2_2.add_buff
  L8_2 = L5_2
  L9_2 = A1_2.unit
  L6_2(L7_2, L8_2, L9_2)
end

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2, A7_2)
  local L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L8_2 = A1_2.skills
  L8_2 = L8_2.BossDefiler_atk2
  if L8_2 and A2_2 then
    L9_2 = ipairs
    L10_2 = A1_2.buff_list
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L13_2.def
      L14_2 = L14_2.id
      if L14_2 == 242 then
        L14_2 = A2_2.source
        L14_2 = L14_2.current_skill
        if L14_2 then
          L14_2 = A2_2.source
          L14_2 = L14_2.current_skill
          L14_2 = L14_2.def
          L14_2 = L14_2.track_type
          if L14_2 == 0 then
            L14_2 = 244
            L15_2 = Defs
            L15_2 = L15_2.buffs
            L15_2 = L15_2.by_id
            L15_2 = L15_2[L14_2]
            L16_2 = A2_2.source
            L17_2 = L16_2
            L16_2 = L16_2.add_buff
            L18_2 = L15_2
            L19_2 = A1_2
            L16_2(L17_2, L18_2, L19_2)
          end
        end
        L14_2 = L13_2.shield
        L15_2 = A2_2.amount
        L14_2 = L14_2 - L15_2
        if L14_2 <= 0 then
          A1_2.shield = false
        end
      end
    end
  end
  L9_2 = A0_2
  L10_2 = A1_2
  L11_2 = A2_2
  L12_2 = A3_2
  L13_2 = A4_2
  L14_2 = A5_2
  L15_2 = A6_2
  L16_2 = A7_2
  return L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
end

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  if A2_2 == "Idle" then
    L5_2 = A1_2.change_damage
    if L5_2 then
      A2_2 = "Damaged2"
      A1_2.change_damage = nil
      A3_2 = false
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L9_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.stable
  if not L3_2 then
    A1_2.stable = true
    L3_2 = 247
    L4_2 = Defs
    L4_2 = L4_2.buffs
    L4_2 = L4_2.by_id
    L4_2 = L4_2[L3_2]
    L6_2 = A1_2
    L5_2 = A1_2.add_buff
    L7_2 = L4_2
    L8_2 = A1_2
    L5_2(L6_2, L7_2, L8_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L10_1 = hero
L11_1 = override_method
L12_1 = hero
L12_1 = L12_1.take_damage
L13_1 = L7_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.take_damage = L11_1
L10_1 = hero
L11_1 = override_method
L12_1 = hero
L12_1 = L12_1.set_action
L13_1 = L8_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.set_action = L11_1
L10_1 = hero
L11_1 = override_method
L12_1 = hero
L12_1 = L12_1.update
L13_1 = L9_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.update = L11_1
L10_1 = hero
L10_1.shield = false
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.BossDefiler_atk2
if L10_1 then
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_buff
  L13_1 = 242
  L11_1(L12_1, L13_1)
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_buff
  L13_1 = 243
  L11_1(L12_1, L13_1)
  L11_1 = override_method
  L12_1 = L10_1.take_effect_at
  L13_1 = L1_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_at = L11_1
  L11_1 = override_method
  L12_1 = L10_1.take_effect_on
  L13_1 = L3_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_on = L11_1
  L11_1 = override_method
  L12_1 = L10_1.update
  L13_1 = L4_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.update = L11_1
end
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.BossDefiler_atk3
if L11_1 then
  L12_1 = override_method
  L13_1 = L11_1.create_projectile
  L14_1 = L5_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.create_projectile = L12_1
  L12_1 = override_method
  L13_1 = L11_1.take_effect_on
  L14_1 = L6_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_on = L12_1
end
