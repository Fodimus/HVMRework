local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.entity"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.engine"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.attribs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()
L6_1 = {}
L6_1.frozen = true
L6_1.stun = true
L6_1.immoblilize = true
L6_1.silence = true
L6_1.disarm = true
L6_1.imprisonment = true
L6_1.enchanted = true
L6_1.taunt = true
L6_1.fear = true
L6_1.retraction = true
L6_1.unheal = true
L6_1.silenceHeal = true
L6_1.no_cast_ult = true
L6_1.onlyatk = true
L6_1.noMANA_SUPPLY = true
L6_1.ult_interrupt = true
L6_1.purge_positive = true
L7_1 = {}
L8_1 = {}
L9_1 = "stun"
L8_1[1] = L9_1
L7_1.frozen = L8_1
L8_1 = {}
L9_1 = "immoblilize"
L10_1 = "silence"
L11_1 = "disarm"
L12_1 = "disableAI"
L8_1[1] = L9_1
L8_1[2] = L10_1
L8_1[3] = L11_1
L8_1[4] = L12_1
L7_1.stun = L8_1
L8_1 = {}
L7_1.immoblilize = L8_1
L8_1 = {}
L7_1.silence = L8_1
L8_1 = {}
L7_1.disarm = L8_1
L8_1 = {}
L7_1.disableAI = L8_1
L8_1 = {}
L9_1 = "stun"
L10_1 = "untargetable"
L11_1 = "invulnerable"
L8_1[1] = L9_1
L8_1[2] = L10_1
L8_1[3] = L11_1
L7_1.imprisonment = L8_1
L8_1 = {}
L7_1.untargetable = L8_1
L8_1 = {}
L7_1.invulnerable = L8_1
L8_1 = {}
L7_1.uncontrollable = L8_1
L8_1 = {}
L7_1.enchanted = L8_1
L8_1 = {}
L9_1 = "stable"
L10_1 = "fix"
L8_1[1] = L9_1
L8_1[2] = L10_1
L7_1.building = L8_1
L8_1 = {}
L7_1.stable = L8_1
L8_1 = {}
L7_1.fix = L8_1
L8_1 = {}
L7_1.unheal = L8_1
L8_1 = {}
L7_1.silenceHeal = L8_1
L8_1 = {}
L7_1.noHEALTH_SUPPLY = L8_1
L8_1 = {}
L7_1.noMANA_SUPPLY = L8_1
L8_1 = {}
L7_1.death_bringer = L8_1
L8_1 = {}
L7_1.un_death_bringer = L8_1
L8_1 = {}
L7_1.onlyatk = L8_1
L8_1 = {}
L7_1.taunt = L8_1
L8_1 = {}
L9_1 = "silence"
L10_1 = "disarm"
L11_1 = "disableAI"
L8_1[1] = L9_1
L8_1[2] = L10_1
L8_1[3] = L11_1
L7_1.fear = L8_1
L8_1 = {}
L9_1 = "silence"
L10_1 = "disarm"
L11_1 = "disableAI"
L8_1[1] = L9_1
L8_1[2] = L10_1
L8_1[3] = L11_1
L7_1.retraction = L8_1
L8_1 = {}
L9_1 = "stable"
L10_1 = "noHEALTH_SUPPLY"
L8_1[1] = L9_1
L8_1[2] = L10_1
L7_1.noheal = L8_1
L8_1 = {}
L7_1.no_cast_ult = L8_1
L8_1 = {}
L9_1 = "untargetable"
L8_1[1] = L9_1
L7_1.teleport_defend = L8_1
L8_1 = {}
L7_1.ult_interrupt = L8_1
L8_1 = {}
L7_1.purge_positive = L8_1
L8_1 = {}
L7_1.invincible = L8_1
L8_1 = {}
L7_1.uninvincible = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  if not (A0_2 and A1_2) or not A2_2 then
    L3_2 = 0
    return L3_2
  end
  L3_2 = A1_2.self_camp
  L4_2 = A2_2.self_camp
  if L3_2 == L4_2 then
    L3_2 = 0
    return L3_2
  end
  L3_2 = A0_2.tenacity
  if L3_2 and L3_2 ~= "" then
    L4_2 = A1_2.attribs
    L4_2 = L4_2[L3_2]
    return L4_2
  end
  L4_2 = 0
  return L4_2
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.time
  if L3_2 then
    L4_2 = L8_1
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L4_2 = L4_2 / 100
    L4_2 = 1 - L4_2
    L4_2 = L3_2 * L4_2
    return L4_2
  end
  L4_2 = nil
  return L4_2
end

function L10_1(A0_2, A1_2)
  local L2_2
  if A0_2 then
    L2_2 = L4_1.shield_type
    L2_2 = L2_2.all
    L2_2 = A0_2 == L2_2
    return L2_2
  else
    L2_2 = false
    return L2_2
  end
end

L5_1.is_shield_affected = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L5_1
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L5_1.create = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.name
  A0_2.name = L4_2
  A0_2.def = A1_2
  A0_2.unit = A2_2
  A0_2.caster = A3_2
  if A3_2 then
    L4_2 = A3_2.attribs
    if L4_2 then
      goto lbl_12
    end
  end
  L4_2 = nil
  ::lbl_12::
  A0_2.caster_attribs = L4_2
  L4_2 = L9_1
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  A0_2.timer = L4_2
  L4_2 = A1_2.shield_value
  if 0 < L4_2 then
    L4_2 = A1_2.shield_value
    if L4_2 then
      goto lbl_26
    end
  end
  L4_2 = nil
  ::lbl_26::
  A0_2.shield = L4_2
  L4_2 = A1_2.impact_effect
  A0_2.impact_effect = L4_2
  L4_2 = A2_2.config
  L4_2 = L4_2.hp_mod
  if L4_2 then
    L4_2 = A0_2.shield
    if L4_2 then
      L4_2 = A0_2.def
      L4_2 = L4_2.not_need_mod
      if not L4_2 then
        L4_2 = A0_2.shield
        L5_2 = A2_2.config
        L5_2 = L5_2.hp_mod
        L4_2 = L4_2 * L5_2
        A0_2.shield = L4_2
      end
    end
  end
end

L5_1._init = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.timer
  if L2_2 then
    L2_2 = A0_2.timer
    L2_2 = L2_2 - A1_2
    A0_2.timer = L2_2
    L2_2 = A0_2.timer
    if L2_2 < 0 then
      L2_2 = A0_2.unit
      L3_2 = L2_2
      L2_2 = L2_2.remove_buff
      L4_2 = A0_2
      L2_2(L3_2, L4_2)
    end
  end
end

L5_1.update = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = ipairs
  L2_2 = A0_2.def
  L2_2 = L2_2.control_effects
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    if L5_2 == "uncontrollable" then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

L5_1.is_has_uncontrollable_effect = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = ipairs
  L2_2 = A0_2.def
  L2_2 = L2_2.control_effects
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    if L5_2 == "invincible" then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

L5_1.is_has_invincible_effect = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = ipairs
  L2_2 = A0_2.def
  L2_2 = L2_2.control_effects
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    if L5_2 == "invulnerable" then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

L5_1.is_has_invulnerable_effect = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = ipairs
  L2_2 = A0_2.def
  L2_2 = L2_2.control_effects
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    if L5_2 == "purge_positive" then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

L5_1.is_has_purge_positive_effect = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_conflict_with_unctontrolable
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = A0_2.def
    L1_2 = L1_2.MAGIC_SPEEDER
    L1_2 = L1_2 < 0
  end
  return L1_2
end

L5_1.has_negative_controll_effect = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = ipairs
  L2_2 = A0_2.def
  L2_2 = L2_2.control_effects
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L6_1[L5_2]
    if L6_2 then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

L5_1.is_conflict_with_unctontrolable = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L5_1.is_conflict_invulnerable = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_has_invincible_effect
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.is_has_invulnerable_effect
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      goto lbl_11
    end
  end
  L1_2 = false
  do return L1_2 end
  ::lbl_11::
  L1_2 = true
  return L1_2
end

L5_1.is_conflict_invincible = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  L2_2 = "PHYSICAL_DAMAGE"
  L3_2 = "MAGIC_STRENGTH"
  L4_2 = "PHYSICAL_ARMOR"
  L5_2 = "MAGIC_RESISTANCE"
  L6_2 = "PHYSICAL_CRIT"
  L7_2 = "MAGICAL_CRIT"
  L8_2 = "DODGE"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L1_2[6] = L7_2
  L1_2[7] = L8_2
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.def
    L7_2 = L7_2[L6_2]
    if L7_2 then
      L7_2 = A0_2.def
      L7_2 = L7_2[L6_2]
      if 0 < L7_2 then
        L7_2 = true
        return L7_2
      end
    end
  end
  L2_2 = A0_2.def
  L2_2 = L2_2.shield_type
  if L2_2 then
    L2_2 = A0_2.shield
    if L2_2 then
      L2_2 = A0_2.shield
      if 0 < L2_2 then
        L2_2 = A0_2.def
        L2_2 = L2_2.shield_with_charges
        if not L2_2 then
          L2_2 = true
          return L2_2
        end
      end
    end
  end
end

L5_1.is_positive_buff = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.unit
  L2_2 = L2_2.buff_effects
  L3_2 = L2_2.uncontrollable
  if L3_2 then
    L3_2 = L6_1[A1_2]
    if L3_2 then
      return
    end
  end
  L3_2 = L2_2[A1_2]
  if L3_2 then
    return
  end
  L2_2[A1_2] = true
  L3_2 = ipairs
  L4_2 = assert
  L5_2 = L7_1[A1_2]
  L6_2 = "unexpected effect "
  L7_2 = A1_2
  L6_2 = L6_2 .. L7_2
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L4_2(L5_2, L6_2)
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.apply_effect
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  if A1_2 == "uncontrollable" then
    L3_2 = pairs
    L4_2 = L6_1
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L2_2[L6_2] = nil
    end
  end
end

L5_1.apply_effect = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.unit
  L1_2 = L1_2.attribs
  L2_2 = A0_2.def
  L3_2 = ipairs
  L4_2 = L3_1.attrib_names
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L2_2[L7_2]
    if not L8_2 then
      L8_2 = 0
    end
    if L8_2 ~= 0 then
      L9_2 = L1_2[L7_2]
      L9_2 = L9_2 + L8_2
      L1_2[L7_2] = L9_2
    end
  end
  L3_2 = ipairs
  L4_2 = L2_2.control_effects
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.apply_effect
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
end

L5_1.apply = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = ipairs
  L2_2 = A0_2.def
  L2_2 = L2_2.control_effects
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    if L5_2 == "stun" then
      L6_2 = A0_2.unit
      L7_2 = L6_2
      L6_2 = L6_2.hurt
      L6_2(L7_2)
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.add_effect_and_shader
  L1_2(L2_2)
  L1_2 = A0_2.def
  L2_2 = false
  L3_2 = {}
  L4_2 = L1_2.PHYSICAL_DAMAGE
  if not (0 < L4_2) then
    L4_2 = L1_2["PHYSICAL_DAMAGE.a"]
    if not (0 < L4_2) then
      goto lbl_40
    end
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = {}
  L6_2.str = "attack_enhanced"
  L7_2 = A0_2.unit
  L7_2 = L7_2.self_camp
  L8_2 = L4_1.camp
  L8_2 = L8_2.left
  L7_2 = L7_2 == L8_2
  L6_2.camp = L7_2
  L4_2(L5_2, L6_2)
  goto lbl_61
  ::lbl_40::
  L4_2 = L1_2.PHYSICAL_DAMAGE
  if not (L4_2 < 0) then
    L4_2 = L1_2["PHYSICAL_DAMAGE.a"]
    if not (L4_2 < 0) then
      goto lbl_61
    end
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = {}
  L6_2.str = "attack_weakened"
  L7_2 = A0_2.unit
  L7_2 = L7_2.self_camp
  L8_2 = L4_1.camp
  L8_2 = L8_2.right
  L7_2 = L7_2 == L8_2
  L6_2.camp = L7_2
  L4_2(L5_2, L6_2)
  ::lbl_61::
  L4_2 = L1_2.MAGIC_RESISTANCE
  if not (0 < L4_2) then
    L4_2 = L1_2["MAGIC_RESISTANCE.a"]
    if not (0 < L4_2) then
      goto lbl_83
    end
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = {}
  L6_2.str = "resist_enhanced"
  L7_2 = A0_2.unit
  L7_2 = L7_2.self_camp
  L8_2 = L4_1.camp
  L8_2 = L8_2.left
  L7_2 = L7_2 == L8_2
  L6_2.camp = L7_2
  L4_2(L5_2, L6_2)
  goto lbl_104
  ::lbl_83::
  L4_2 = L1_2.MAGIC_RESISTANCE
  if not (L4_2 < 0) then
    L4_2 = L1_2["MAGIC_RESISTANCE.a"]
    if not (L4_2 < 0) then
      goto lbl_104
    end
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = {}
  L6_2.str = "resist_impaired"
  L7_2 = A0_2.unit
  L7_2 = L7_2.self_camp
  L8_2 = L4_1.camp
  L8_2 = L8_2.right
  L7_2 = L7_2 == L8_2
  L6_2.camp = L7_2
  L4_2(L5_2, L6_2)
  ::lbl_104::
  L4_2 = L1_2.PHYSICAL_ARMOR
  if not (0 < L4_2) then
    L4_2 = L1_2["PHYSICAL_ARMOR.a"]
    if not (0 < L4_2) then
      goto lbl_126
    end
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = {}
  L6_2.str = "armor_enhanced"
  L7_2 = A0_2.unit
  L7_2 = L7_2.self_camp
  L8_2 = L4_1.camp
  L8_2 = L8_2.left
  L7_2 = L7_2 == L8_2
  L6_2.camp = L7_2
  L4_2(L5_2, L6_2)
  goto lbl_147
  ::lbl_126::
  L4_2 = L1_2.PHYSICAL_ARMOR
  if not (L4_2 < 0) then
    L4_2 = L1_2["PHYSICAL_ARMOR.a"]
    if not (L4_2 < 0) then
      goto lbl_147
    end
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = {}
  L6_2.str = "armor_impaired"
  L7_2 = A0_2.unit
  L7_2 = L7_2.self_camp
  L8_2 = L4_1.camp
  L8_2 = L8_2.right
  L7_2 = L7_2 == L8_2
  L6_2.camp = L7_2
  L4_2(L5_2, L6_2)
  ::lbl_147::
  L4_2 = L1_2.HASTEV
  if not (0 < L4_2) then
    L4_2 = L1_2["HASTEV.a"]
    if not (0 < L4_2) then
      goto lbl_169
    end
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = {}
  L6_2.str = "haste"
  L7_2 = A0_2.unit
  L7_2 = L7_2.self_camp
  L8_2 = L4_1.camp
  L8_2 = L8_2.left
  L7_2 = L7_2 == L8_2
  L6_2.camp = L7_2
  L4_2(L5_2, L6_2)
  goto lbl_190
  ::lbl_169::
  L4_2 = L1_2.HASTEV
  if not (L4_2 < 0) then
    L4_2 = L1_2["HASTEV.a"]
    if not (L4_2 < 0) then
      goto lbl_190
    end
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = {}
  L6_2.str = "slow_down"
  L7_2 = A0_2.unit
  L7_2 = L7_2.self_camp
  L8_2 = L4_1.camp
  L8_2 = L8_2.right
  L7_2 = L7_2 == L8_2
  L6_2.camp = L7_2
  L4_2(L5_2, L6_2)
  ::lbl_190::
  L4_2 = L1_2.HIT
  if not (0 < L4_2) then
    L4_2 = L1_2["HIT.a"]
    if not (0 < L4_2) then
      goto lbl_212
    end
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = {}
  L6_2.str = "accurucy_up"
  L7_2 = A0_2.unit
  L7_2 = L7_2.self_camp
  L8_2 = L4_1.camp
  L8_2 = L8_2.left
  L7_2 = L7_2 == L8_2
  L6_2.camp = L7_2
  L4_2(L5_2, L6_2)
  goto lbl_233
  ::lbl_212::
  L4_2 = L1_2.HIT
  if not (L4_2 < 0) then
    L4_2 = L1_2["HIT.a"]
    if not (L4_2 < 0) then
      goto lbl_233
    end
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = {}
  L6_2.str = "accurucy_down"
  L7_2 = A0_2.unit
  L7_2 = L7_2.self_camp
  L8_2 = L4_1.camp
  L8_2 = L8_2.right
  L7_2 = L7_2 == L8_2
  L6_2.camp = L7_2
  L4_2(L5_2, L6_2)
  ::lbl_233::
  L4_2 = L1_2.MAGIC_STRENGTH
  if not (0 < L4_2) then
    L4_2 = L1_2["MAGIC_STRENGTH.a"]
    if not (0 < L4_2) then
      goto lbl_255
    end
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = {}
  L6_2.str = "magic_strenght_up"
  L7_2 = A0_2.unit
  L7_2 = L7_2.self_camp
  L8_2 = L4_1.camp
  L8_2 = L8_2.left
  L7_2 = L7_2 == L8_2
  L6_2.camp = L7_2
  L4_2(L5_2, L6_2)
  goto lbl_276
  ::lbl_255::
  L4_2 = L1_2.MAGIC_STRENGTH
  if not (L4_2 < 0) then
    L4_2 = L1_2["MAGIC_STRENGTH.a"]
    if not (L4_2 < 0) then
      goto lbl_276
    end
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = {}
  L6_2.str = "magic_strenght_down"
  L7_2 = A0_2.unit
  L7_2 = L7_2.self_camp
  L8_2 = L4_1.camp
  L8_2 = L8_2.right
  L7_2 = L7_2 == L8_2
  L6_2.camp = L7_2
  L4_2(L5_2, L6_2)
  ::lbl_276::
  L4_2 = L1_2.INTELLIGENCE
  if not (0 < L4_2) then
    L4_2 = L1_2["INTELLIGENCE.a"]
    if not (0 < L4_2) then
      goto lbl_297
    end
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = {}
  L6_2.str = "intelligence_up"
  L7_2 = A0_2.unit
  L7_2 = L7_2.self_camp
  L8_2 = L4_1.camp
  L8_2 = L8_2.left
  L7_2 = L7_2 == L8_2
  L6_2.camp = L7_2
  L4_2(L5_2, L6_2)
  ::lbl_297::
  L4_2 = L1_2.popup_text
  if L4_2 then
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = L3_2
    L6_2 = {}
    L7_2 = L1_2.popup_text
    L6_2.str = L7_2
    L7_2 = A0_2.unit
    L7_2 = L7_2.self_camp
    L8_2 = L4_1.camp
    L8_2 = L8_2.left
    L7_2 = L7_2 == L8_2
    L6_2.camp = L7_2
    L4_2(L5_2, L6_2)
  end
  L4_2 = 1
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2.unit
    L11_2 = L10_2
    L10_2 = L10_2.add_info_popup
    L12_2 = {}
    L12_2.field = "buff"
    L13_2 = "battle.popup."
    L14_2 = L9_2.str
    L13_2 = L13_2 .. L14_2
    L12_2.key = L13_2
    L13_2 = 0.5 * L4_2
    L12_2.pause = L13_2
    L13_2 = L9_2.my_hero
    L12_2.my_hero = L13_2
    L10_2(L11_2, L12_2)
    L4_2 = L4_2 + 1
  end
end

L5_1.on_added = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2.def
  L4_2 = A0_2.unit
  L5_2 = A0_2.shield
  if L5_2 then
    L5_2 = false
    L6_2 = L3_2.shield_type
    L7_2 = L5_1.is_shield_affected
    L8_2 = L6_2
    L9_2 = A2_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L8_2 = A0_2
      L7_2 = A0_2.add_absorb_stat
      L9_2 = A1_2
      L7_2(L8_2, L9_2)
      L7_2 = A0_2.shield
      L7_2 = L7_2 - A1_2
      A0_2.shield = L7_2
      L7_2 = A0_2.shield
      if L7_2 < 0 then
        L8_2 = L4_2
        L7_2 = L4_2.remove_buff
        L9_2 = A0_2
        L7_2(L8_2, L9_2)
        L7_2 = A0_2.shield
        L7_2 = -L7_2
        return L7_2
      end
      L7_2 = {}
      L8_2 = L4_1.shield_type
      L8_2 = L8_2.phisical
      L7_2[L8_2] = "physical_immune"
      L8_2 = L4_1.shield_type
      L8_2 = L8_2.magic
      L7_2[L8_2] = "magic_immune"
      L8_2 = L4_1.shield_type
      L8_2 = L8_2.all
      L7_2[L8_2] = "immune"
      L8_2 = L7_2[L6_2]
      L7_2 = L8_2 or L7_2
      if not L8_2 then
        L7_2 = "immune"
      end
      L9_2 = L4_2
      L8_2 = L4_2.add_info_popup
      L10_2 = {}
      L10_2.field = "damage"
      L11_2 = "battle.popup."
      L12_2 = L7_2
      L11_2 = L11_2 .. L12_2
      L10_2.key = L11_2
      L10_2.pause = 0.5
      L8_2(L9_2, L10_2)
      L8_2 = 0
      return L8_2
    end
  end
  return A1_2
end

L5_1.on_damaged = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.caster
  if L2_2 then
    L3_2 = A0_2.shield
    if L3_2 then
      L3_2 = math
      L3_2 = L3_2.min
      L4_2 = A1_2
      L5_2 = A0_2.shield
      L3_2 = L3_2(L4_2, L5_2)
      L5_2 = L2_2
      L4_2 = L2_2.add_shield_stat
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
    end
  end
end

L5_1.add_absorb_stat = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  return A1_2
end

L5_1.on_count_damaged = L10_1

function L10_1(A0_2)
  local L1_2
end

L5_1.on_removed_damage = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.unit
  L2_2 = L1_2
  L1_2 = L1_2.on_buff_removed
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.effect_ref
  if L1_2 then
    L1_2 = A0_2.effect_ref
    L1_2 = L1_2.count
    if L1_2 then
      L1_2 = A0_2.effect_ref
      L1_2 = L1_2.count
      if 1 < L1_2 then
        L1_2 = A0_2.effect_ref
        L2_2 = A0_2.effect_ref
        L2_2 = L2_2.count
        L2_2 = L2_2 - 1
        L1_2.count = L2_2
    end
    else
      L1_2 = A0_2.effect_ref
      L2_2 = L1_2
      L1_2 = L1_2.destroy
      L1_2(L2_2)
      A0_2.effect_ref = nil
    end
  end
  L1_2 = A0_2.unit
  L1_2 = L1_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.is_finished
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.on_removed_damage
    L1_2(L2_2)
  end
end

L5_1.on_removed = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.unit
  L1_2 = L1_2.delegate
  if L1_2 then
    L2_2 = A0_2.def
    L3_2 = A0_2.effect_ref
    if L3_2 then
      L3_2 = A0_2.effect_ref
      L3_2 = L3_2.count
      if L3_2 then
        L3_2 = A0_2.effect_ref
        L3_2 = L3_2.count
        if 1 < L3_2 then
          L3_2 = A0_2.effect_ref
          L4_2 = A0_2.effect_ref
          L4_2 = L4_2.count
          L4_2 = L4_2 - 1
          L3_2.count = L4_2
      end
      else
        L3_2 = A0_2.effect_ref
        L4_2 = L3_2
        L3_2 = L3_2.destroy
        L3_2(L4_2)
        A0_2.effect_ref = nil
      end
    end
  end
end

L5_1.remove_effect_and_shader = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.unit
  L1_2 = L1_2.delegate
  if L1_2 then
    L2_2 = A0_2.def
    L2_2 = L2_2.effect
    if L2_2 then
      L2_2 = {}
      L3_2 = A0_2.shield
      if L3_2 then
        L2_2[1] = "shield_type"
        L3_2 = A0_2.def
        L3_2 = L3_2.shield_type
        L2_2[2] = L3_2
        L3_2 = A0_2.def
        L3_2 = L3_2.id
        L2_2[3] = L3_2
      end
      L3_2 = A0_2.unit
      L4_2 = L3_2
      L3_2 = L3_2.add_effect
      L5_2 = {}
      L6_2 = A0_2.def
      L6_2 = L6_2.effect
      L5_2.def = L6_2
      L5_2.external = true
      L5_2.need_owner_stack = true
      L5_2.type = L2_2
      L3_2 = L3_2(L4_2, L5_2)
      A0_2.effect_ref = L3_2
    end
  end
end

L5_1.add_effect_and_shader = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2
  L6_2 = A0_2
  L5_2 = A0_2.rand
  L5_2 = L5_2(L6_2)
  if L5_2 < 0.3 then
    L5_2 = true
    return L5_2
  end
  L5_2 = A1_2.level_check_probe
  if L5_2 == 0 then
    L6_2 = true
    return L6_2
  end
  if A2_2 < 30 then
    L6_2 = A2_2 / 30
    L6_2 = L6_2 * 20
    A2_2 = 10 + L6_2
  end
  L7_2 = A0_2
  L6_2 = A0_2.rand
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 * L6_2
  L6_2 = A2_2 + L5_2
  L6_2 = A3_2 <= L6_2
  return L6_2
end

L5_1.check_level = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  if not A2_2 then
    L3_2 = true
    return L3_2
  end
  L3_2 = A1_2.resist_attribute
  if L3_2 and L3_2 ~= "" then
    L4_2 = A2_2[L3_2]
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.rand
      L4_2 = L4_2(L5_2)
      L5_2 = A2_2[L3_2]
      L5_2 = L5_2 / 100
      if L4_2 < L5_2 then
        L5_2 = false
        return L5_2
      end
    end
  end
  L4_2 = true
  return L4_2
end

L5_1.check_resist_attribute = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.target_tag
  if not L3_2 or L3_2 == "" then
    L4_2 = true
    return L4_2
  end
  L4_2 = L0_1.is_element_in_table
  L5_2 = A2_2
  L6_2 = L3_2
  return L4_2(L5_2, L6_2)
end

L5_1.check_hero_tag = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  if not A3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L5_1.check_level
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2.level
  L9_2 = A3_2.attribs
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  if not L4_2 then
    L5_2 = false
    L6_2 = "level"
    return L5_2, L6_2
  end
  L5_2 = L5_1.check_resist_attribute
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A3_2.attribs
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if not L5_2 then
    L6_2 = false
    L7_2 = "resist"
    return L6_2, L7_2
  end
  L6_2 = L5_1.check_hero_tag
  L7_2 = A0_2
  L8_2 = A1_2
  L9_2 = A3_2.def
  L9_2 = L9_2.tags
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if not L6_2 then
    L7_2 = false
    L8_2 = "tag"
    return L7_2, L8_2
  end
  L7_2 = A3_2.buff_effects
  L7_2 = L7_2.un_death_bringer
  if L7_2 then
    L7_2 = ipairs
    L8_2 = A1_2.control_effects
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      if L11_2 == "death_bringer" then
        L12_2 = false
        L13_2 = "un_death_bringer"
        return L12_2, L13_2
      end
    end
  end
  L7_2 = true
  return L7_2
end

L5_1.check_add_buff = L10_1
return L5_1
