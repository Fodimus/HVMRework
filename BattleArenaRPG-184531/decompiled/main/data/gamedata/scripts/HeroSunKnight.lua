local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = {}
L0_1.HeroSunKnight = "animation_HeroSunKnight_sp2_bullet"
L0_1.HeroSunKnight_epic_1 = "animation_HeroSunKnight_epic_1_sp2_bullet"
L0_1.HeroSunKnight_epic_2 = "animation_HeroSunKnight_epic_2_sp2_bullet"
L0_1.HeroSunKnight_epic_3 = "animation_HeroSunKnight_epic_3_sp2_bullet"
L0_1.HeroSunKnight_epic_4 = "animation_HeroSunKnight_epic_4_sp2_bullet"
L0_1.HeroSunKnight_epic_5 = "animation_HeroSunKnight_epic_5_sp2_bullet"
L0_1.HeroSunKnight_epic_6 = "animation_HeroSunKnight_epic_6_sp2_bullet"
L0_1.HeroSunKnight_epic_7 = "animation_HeroSunKnight_epic_7_sp2_bullet"
L0_1.HeroSunKnight_epic_8 = "animation_HeroSunKnight_epic_8_sp2_bullet"
L0_1.HeroSunKnight_epic_9 = "animation_HeroSunKnight_epic_9_sp2_bullet"
L0_1.HeroSunKnight_epic_10 = "animation_HeroSunKnight_epic_10_sp2_bullet"

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = A1_2.unit
  L5_2 = L5_2.def
  L5_2 = L5_2.skelet
  L5_2 = L0_1[L5_2]
  L3_2(L4_2, L5_2)
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.HeroSunKnight_atk2
  if L2_2 then
    L3_2 = L2_2.def
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2
    L6_2 = {}
    L7_2 = A1_2.def
    L7_2 = L7_2.skelet
    L7_2 = L0_1[L7_2]
    L6_2.tile_art = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L2_2.def = L4_2
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 + A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A1_2.attack_timer
  if 1 <= L3_2 then
    L3_2 = math
    L3_2 = L3_2.floor
    L4_2 = math
    L4_2 = L4_2.min
    L5_2 = A1_2.shield_value_increase
    L6_2 = A1_2.max_shield
    L7_2 = A1_2.shield
    L6_2 = L6_2 - L7_2
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L4_2(L5_2, L6_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    if 0 < L3_2 then
      L4_2 = A1_2.shield
      L4_2 = L4_2 + L3_2
      A1_2.shield = L4_2
      L5_2 = A1_2.unit
      L6_2 = L5_2
      L5_2 = L5_2.add_info_popup
      L7_2 = {}
      L7_2.field = "buff"
      L8_2 = {}
      L9_2 = {}
      L9_2.key = "battle.popup.shield_damage"
      L10_2 = " +"
      L11_2 = L3_2
      L10_2 = L10_2 .. L11_2
      L8_2[1] = L9_2
      L8_2[2] = L10_2
      L7_2.str = L8_2
      L5_2(L6_2, L7_2)
    end
    A1_2.attack_timer = 0
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = 0
  L7_2 = A1_2.unit
  L7_2 = L7_2.skills
  L7_2 = L7_2.HeroSunKnight_atk5
  if L7_2 then
    L9_2 = L7_2
    L8_2 = L7_2.take_effect_on
    L10_2 = A2_2
    L11_2 = A1_2
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = L7_2.def
    L8_2 = L8_2.script_args
    L6_2 = L8_2[1]
  end
  L8_2 = 452
  L9_2 = A1_2.def
  L9_2 = L9_2.script_args
  L9_2 = L9_2[1]
  L9_2 = L9_2 + L6_2
  L10_2 = common
  L10_2 = L10_2.wraptable
  L11_2 = Defs
  L11_2 = L11_2.buffs
  L11_2 = L11_2.by_id
  L11_2 = L11_2[L8_2]
  L12_2 = {}
  L12_2.shield_value = L9_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A1_2.unit
  L11_2 = L11_2.battle
  L12_2 = L11_2
  L11_2 = L11_2.foreach_alive_unit
  L14_2 = A1_2
  L13_2 = A1_2.affected_camp
  L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L13_2(L14_2)
  L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  for L14_2 in L11_2, L12_2, L13_2 do
    L15_2 = L14_2.config
    L15_2 = L15_2.is_summoned
    if not L15_2 then
      L15_2 = Buff
      L15_2 = L15_2.create
      L16_2 = L10_2
      L17_2 = L14_2
      L18_2 = A1_2.unit
      L15_2 = L15_2(L16_2, L17_2, L18_2)
      if L7_2 then
        L15_2.attack_timer = 0
        L16_2 = L10_2.shield_value
        L15_2.max_shield = L16_2
        L16_2 = A1_2.unit
        L16_2 = L16_2.config
        L16_2 = L16_2.hp_mod
        if not L16_2 then
          L16_2 = 1
        end
        L17_2 = L7_2.def
        L17_2 = L17_2.base_value
        L17_2 = L17_2 * L16_2
        L15_2.shield_value_increase = L17_2
        L17_2 = override_method
        L18_2 = L15_2.update
        L19_2 = L3_1
        L17_2 = L17_2(L18_2, L19_2)
        L15_2.update = L17_2
      end
      L17_2 = L14_2
      L16_2 = L14_2.add_buff
      L18_2 = L15_2
      L19_2 = A1_2.unit
      L16_2(L17_2, L18_2, L19_2)
    end
  end
  L11_2 = L4_2
  L12_2 = L5_2
  return L11_2, L12_2
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L5_2 = L3_2
    L6_2 = L4_2
    return L5_2, L6_2
  end
  L5_2 = A2_2.herosunknight_atk2_buffs
  if L5_2 then
    L5_2 = A2_2.herosunknight_atk2_buffs
    L6_2 = A1_2.max_buff_apply
    if not (L5_2 < L6_2) then
      goto lbl_40
    end
  end
  L5_2 = 453
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[2]
  L7_2 = common
  L7_2 = L7_2.wraptable
  L8_2 = Defs
  L8_2 = L8_2.buffs
  L8_2 = L8_2.by_id
  L8_2 = L8_2[L5_2]
  L9_2 = {}
  L9_2.PHYSICAL_DAMAGE = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A2_2
  L8_2 = A2_2.add_buff
  L10_2 = L7_2
  L11_2 = A1_2.unit
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = A2_2.herosunknight_atk2_buffs
  if not L8_2 then
    L8_2 = 0
  end
  L8_2 = L8_2 + 1
  A2_2.herosunknight_atk2_buffs = L8_2
  ::lbl_40::
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L6_1(A0_2, A1_2)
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

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = {}
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L7_2 = A1_2
  L6_2 = A1_2.affected_camp
  L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2)
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = L7_2.config
    L8_2 = L8_2.is_summoned
    if not L8_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L3_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L3_2
  
  function L6_2(A0_3, A1_3)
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
  
  L4_2(L5_2, L6_2)
  L4_2 = #L3_2
  if L4_2 == 0 then
    return
  end
  L4_2 = L3_2[1]
  A1_2.target = L4_2
  L4_2 = A1_2.target
  return L4_2
end

L8_1 = hero
L9_1 = override_method
L10_1 = hero
L10_1 = L10_1.reset
L11_1 = L2_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.reset = L9_1
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroSunKnight_ult
if L8_1 then
  L9_1 = override_method
  L10_1 = L8_1.take_effect_on
  L11_1 = L4_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.take_effect_on = L9_1
end
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroSunKnight_atk2
if L9_1 then
  L11_1 = L9_1
  L10_1 = L9_1.register_additional_buff
  L12_1 = 453
  L10_1(L11_1, L12_1)
  L10_1 = L9_1.def
  L10_1 = L10_1.script_args
  L10_1 = L10_1[1]
  L9_1.max_buff_apply = L10_1
  L10_1 = override_method
  L11_1 = L9_1.preload_resources
  L12_1 = L1_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.preload_resources = L10_1
  L10_1 = override_method
  L11_1 = L9_1.take_effect_on
  L12_1 = L5_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.take_effect_on = L10_1
  L10_1 = override_method
  L11_1 = L9_1.create_projectile
  L12_1 = L6_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.create_projectile = L10_1
end
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroSunKnight_atk3
if L10_1 then
  L11_1 = override_method
  L12_1 = L10_1.select_target
  L13_1 = L7_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.select_target = L11_1
end
