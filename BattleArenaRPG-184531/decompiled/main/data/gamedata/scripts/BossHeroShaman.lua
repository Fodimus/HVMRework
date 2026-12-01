local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = hero
L0_1.company_boss = true
L0_1 = {}
L1_1 = {}
L1_1.skill_id = 50085
L2_1 = {}
L3_1 = 80
L4_1 = 20
L2_1[1] = L3_1
L2_1[2] = L4_1
L1_1.offset = L2_1
L1_1.attribs = "PHYSICAL_IMMUNE"
L1_1.aura_effect = "Shield_magic"
L2_1 = {}
L2_1.skill_id = 50086
L3_1 = {}
L4_1 = -60
L5_1 = 20
L3_1[1] = L4_1
L3_1[2] = L5_1
L2_1.offset = L3_1
L2_1.attribs = "MAGICAL_IMMUNE"
L2_1.aura_effect = "BossHeroShaman_ring"
L0_1[1] = L1_1
L0_1[2] = L2_1

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = ipairs
  L2_2 = L0_1
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.skill_id
    if L6_2 == A0_2 then
      return L4_2
    end
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.totems
  L3_2[A1_2] = A2_2
  L3_2 = A0_2.battle
  if L3_2 then
    L3_2 = L0_1[A1_2]
    L4_2 = Defs
    L4_2 = L4_2.skills
    L4_2 = L4_2.by_id
    L5_2 = L3_2.skill_id
    L4_2 = L4_2[L5_2]
    L5_2 = L4_2.active_type
    L6_2 = Constants
    L6_2 = L6_2.skill_active_type
    L6_2 = L6_2.passive
    if L5_2 == L6_2 then
      L6_2 = A0_2
      L5_2 = A0_2.rebuild
      L5_2(L6_2)
    else
      L5_2 = L4_2.active_type
      L6_2 = Constants
      L6_2 = L6_2.skill_active_type
      L6_2 = L6_2.aura
      if L5_2 == L6_2 then
        L5_2 = A0_2.battle
        L6_2 = L5_2
        L5_2 = L5_2.foreach_alive_unit
        L7_2 = A0_2.self_camp
        L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
        for L8_2 in L5_2, L6_2, L7_2 do
          L10_2 = L8_2
          L9_2 = L8_2.rebuild
          L9_2(L10_2)
        end
      else
        L5_2 = L4_2.active_type
        L6_2 = Constants
        L6_2 = L6_2.skill_active_type
        L6_2 = L6_2.negative_aura
        if L5_2 == L6_2 then
          L5_2 = A0_2.battle
          L6_2 = L5_2
          L5_2 = L5_2.foreach_alive_unit
          L7_2 = A0_2.opp_camp
          L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
          for L8_2 in L5_2, L6_2, L7_2 do
            L10_2 = L8_2
            L9_2 = L8_2.rebuild
            L9_2(L10_2)
          end
        end
      end
    end
    if A2_2 then
      L5_2 = Defs
      L5_2 = L5_2.effects
      L5_2 = L5_2.by_name
      L6_2 = L3_2.aura_effect
      L5_2 = L5_2[L6_2]
      L6_2 = A0_2.totem_effect
      L8_2 = A0_2
      L7_2 = A0_2.add_effect
      L9_2 = {}
      L9_2.def = L5_2
      L7_2 = L7_2(L8_2, L9_2)
      L6_2[A1_2] = L7_2
      L6_2 = A2_2.caster_effect
      if not L6_2 then
        L7_2 = A2_2
        L6_2 = A2_2.add_effect
        L8_2 = {}
        L8_2.def = L5_2
        L6_2 = L6_2(L7_2, L8_2)
        A2_2.caster_effect = L6_2
        A2_2.timer = 0.6
      end
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.timer
  if L3_2 then
    L3_2 = A1_2.timer
    L3_2 = L3_2 - A2_2
    A1_2.timer = L3_2
    L3_2 = A1_2.timer
    if L3_2 <= 0 then
      A1_2.timer = nil
      L3_2 = A1_2.caster_effect
      if L3_2 then
        L3_2 = A1_2.caster_effect
        L4_2 = L3_2
        L3_2 = L3_2.destroy
        L3_2(L4_2)
      end
    end
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.config
  L3_2 = L3_2.summoner
  L4_2 = A1_2.totem_id
  L6_2 = L3_2
  L5_2 = L3_2.is_alive
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = L3_2.totem_effect
    L5_2 = L5_2[L4_2]
    if L5_2 then
      L5_2 = L3_2.totem_effect
      L5_2 = L5_2[L4_2]
      L6_2 = L5_2
      L5_2 = L5_2.destroy
      L5_2(L6_2)
    end
    L6_2 = L3_2
    L5_2 = L3_2.apply_totem
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = nil
  L3_2 = Defs
  L3_2 = L3_2.skills
  L3_2 = L3_2.by_id
  L4_2 = L0_1[A1_2]
  L4_2 = L4_2.skill_id
  L3_2 = L3_2[L4_2]
  if A1_2 == 1 then
    L4_2 = A0_2.attribs
    L4_2 = L4_2.HP
    L5_2 = L3_2.script_args
    L5_2 = L5_2[1]
    L2_2 = L4_2 * L5_2
  elseif A1_2 == 2 then
    L4_2 = L3_2.script_args
    L4_2 = #L4_2
    L4_2 = L4_2 - 1
    L5_2 = 3
    L6_2 = -2
    for L7_2 = L4_2, L5_2, L6_2 do
      L8_2 = L3_2.script_args
      L9_2 = L7_2 + 1
      L8_2 = L8_2[L9_2]
      if L8_2 then
        L8_2 = A0_2.level
        L9_2 = L3_2.script_args
        L9_2 = L9_2[L7_2]
        if L8_2 > L9_2 then
          L8_2 = L3_2.script_args
          L9_2 = L7_2 + 1
          L2_2 = L8_2[L9_2]
          break
        end
      end
    end
  else
    L4_2 = log
    L4_2 = L4_2.debug
    L5_2 = "unknown totem_id: "
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
  return L2_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2
  L4_2 = 1
  return L4_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.attribs
  L2_2 = L2_2.HP
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
  L3_2 = A1_2.totem_id
  L3_2 = L0_1[L3_2]
  L3_2 = L3_2.attribs
  if L3_2 then
    L3_2 = A1_2.totem_id
    L3_2 = L0_1[L3_2]
    L3_2 = L3_2.attribs
    L4_2 = A1_2.attribs
    L4_2[L3_2] = 100
  end
  L3_2 = A1_2.attribs
  L3_2.HP = L2_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = {}
  L3_2 = A0_2.def
  L3_2 = L3_2.id
  L2_2.id = L3_2
  L3_2 = A0_2.level
  L2_2.level = L3_2
  L3_2 = A0_2.stars
  L2_2.stars = L3_2
  L3_2 = A0_2.rank
  L2_2.rank = L3_2
  L3_2 = {}
  L3_2.is_monster = true
  L3_2.estimate_skill = true
  L4_2 = A0_2.config
  L4_2 = L4_2.hp_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.hp_mod = L4_2
  L3_2.is_totem = true
  L4_2 = Unit
  L4_2 = L4_2.create
  L5_2 = L2_2
  L6_2 = A0_2.self_camp
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = {}
  L4_2.skill_list = L5_2
  L5_2 = {}
  L4_2.passive_skill_list = L5_2
  L5_2 = {}
  L4_2.aura_skill_list = L5_2
  L5_2 = {}
  L4_2.negative_aura_skill_list = L5_2
  L4_2.totem_id = A1_2
  L5_2 = override_method
  L6_2 = hero
  L6_2 = L6_2.rebuild
  L7_2 = L7_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.rebuild = L5_2
  L5_2 = 5017
  L6_2 = Defs
  L6_2 = L6_2.buffs
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L5_2]
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = A0_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = L5_1
  L8_2 = A0_2
  L9_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2)
  L4_2.hp = L7_2
  L7_2 = L4_2.attribs
  L8_2 = L4_2.hp
  L7_2.HP = L8_2
  L7_2 = L0_1[A1_2]
  L7_2 = L7_2.offset
  L8_2 = A0_2.direction
  L4_2.direction = L8_2
  L8_2 = A0_2.position
  L8_2 = L8_2[1]
  L9_2 = L7_2[1]
  L10_2 = A0_2.direction
  L9_2 = L9_2 * L10_2
  L8_2 = L8_2 + L9_2
  if not (L8_2 < 30) then
    L9_2 = A0_2.battle
    L9_2 = L9_2.stage_rect
    L9_2 = L9_2.maxX
    L9_2 = L9_2 - 30
    if not (L8_2 > L9_2) then
      goto lbl_83
    end
  end
  L9_2 = A0_2.position
  L9_2 = L9_2[1]
  L10_2 = L7_2[1]
  L11_2 = A0_2.direction
  L10_2 = L10_2 * L11_2
  L8_2 = L9_2 - L10_2
  ::lbl_83::
  L9_2 = {}
  L10_2 = L8_2
  L11_2 = A0_2.position
  L11_2 = L11_2[2]
  L12_2 = L7_2[2]
  L11_2 = L11_2 + L12_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L10_2 = A0_2.battle
  L11_2 = L10_2
  L10_2 = L10_2.summon_unit
  L12_2 = L4_2
  L13_2 = L9_2
  L14_2 = A0_2
  L15_2 = "Damaged"
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  L11_2 = L4_2
  L10_2 = L4_2.change_unit_skeleton
  L12_2 = 1
  L13_2 = "BossHeroShaman_totem_"
  L14_2 = A1_2
  L13_2 = L13_2 .. L14_2
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = common
  L10_2 = L10_2.wraptable
  L11_2 = L4_2.def
  L12_2 = {}
  L13_2 = "BossHeroShaman_totem_"
  L14_2 = A1_2
  L13_2 = L13_2 .. L14_2
  L12_2.skelet = L13_2
  L10_2 = L10_2(L11_2, L12_2)
  L4_2.def = L10_2
  
  function L10_2(A0_3, A1_3)
    local L2_3, L3_3
    L3_3 = A0_3
    L2_3 = A0_3.do_idle
    L2_3(L3_3)
  end
  
  L4_2.process_ai = L10_2
  L10_2 = override_method
  L11_2 = L4_2.do_die
  L12_2 = L4_1
  L10_2 = L10_2(L11_2, L12_2)
  L4_2.do_die = L10_2
  L10_2 = override_method
  L11_2 = L4_2.update
  L12_2 = L3_1
  L10_2 = L10_2(L11_2, L12_2)
  L4_2.update = L10_2
  if A1_2 == 2 then
    L10_2 = override_method
    L11_2 = hero
    L11_2 = L11_2.get_lost_hp_after_immunity
    L12_2 = L6_1
    L10_2 = L10_2(L11_2, L12_2)
    L4_2.get_lost_hp_after_immunity = L10_2
  end
  L11_2 = A0_2
  L10_2 = A0_2.apply_totem
  L12_2 = A1_2
  L13_2 = L4_2
  L10_2(L11_2, L12_2, L13_2)
  return L4_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L0_1
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A1_2.unit
    L10_2 = L10_2.totems
    L10_2 = L10_2[L8_2]
    if not L10_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L4_2
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
    end
  end
  L5_2 = #L4_2
  if 0 < L5_2 then
    L5_2 = A1_2.unit
    L5_2 = L5_2.battle
    L5_2 = L5_2.rand
    L6_2 = L5_2
    L5_2 = L5_2.random_element
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L8_1
    L7_2 = A1_2.unit
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A2_2.def
  L3_2 = L3_2.id
  L4_2 = L1_1
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A1_2.totems
    L5_2 = L5_2[L4_2]
    if not L5_2 then
      goto lbl_17
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  do return L5_2(L6_2, L7_2) end
  ::lbl_17::
  L5_2 = 0
  return L5_2
end

L11_1 = hero
L11_1 = L11_1.config
L11_1 = L11_1.is_totem
if not L11_1 then
  L11_1 = hero
  L11_1.apply_totem = L2_1
  L11_1 = hero
  L12_1 = {}
  L11_1.totems = L12_1
  L11_1 = hero
  L12_1 = {}
  L11_1.totem_effect = L12_1
  L11_1 = hero
  L12_1 = override_method
  L13_1 = hero
  L13_1 = L13_1.get_pasv_skill_value
  L14_1 = L10_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.get_pasv_skill_value = L12_1
  L11_1 = hero
  L11_1 = L11_1.skills
  L11_1 = L11_1.BossHeroShaman_atk4
  if L11_1 then
    function L12_1()
      local L0_2, L1_2
      
      L0_2 = true
      return L0_2
    end
    
    L11_1.target_selector = L12_1
    L12_1 = override_method
    L13_1 = L11_1.take_effect_on
    L14_1 = L9_1
    L12_1 = L12_1(L13_1, L14_1)
    L11_1.take_effect_on = L12_1
  end
end
L11_1 = 1
L12_1 = #L0_1
L13_1 = 1
for L14_1 = L11_1, L12_1, L13_1 do
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L16_1 = L0_1[L14_1]
  L16_1 = L16_1.aura_effect
  L15_1 = L15_1[L16_1]
  L16_1 = hero
  L17_1 = L16_1
  L16_1 = L16_1.register_additional_effect
  L18_1 = L15_1
  L16_1(L17_1, L18_1)
  L16_1 = hero
  L17_1 = L16_1
  L16_1 = L16_1.register_additional_skelet
  L18_1 = "BossHeroShaman_totem_"
  L19_1 = L14_1
  L18_1 = L18_1 .. L19_1
  L19_1 = {}
  L20_1 = "Idle"
  L19_1[1] = L20_1
  L16_1(L17_1, L18_1, L19_1)
end
