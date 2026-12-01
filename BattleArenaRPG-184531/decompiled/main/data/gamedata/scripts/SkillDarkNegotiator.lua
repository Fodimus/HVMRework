local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = 0.5

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.is_alive
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.hp
    L4_2 = A1_2.unit
    L4_2 = L4_2.attribs
    L4_2 = L4_2.HP
    L3_2 = L3_2 / L4_2
    L4_2 = L0_1
    if L3_2 <= L4_2 then
      L4_2 = A1_2.active_in_battle
      if not L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.activate
        L4_2(L5_2)
      end
    end
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L6_2 = A1_2.no_popup
  if L6_2 then
    return
  end
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2
  L11_2 = A5_2
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A1_2.hp
  L5_2 = 0
  A1_2.no_popup = false
  if A3_2 and A3_2 == A1_2 then
    L6_2 = A0_2
    L7_2 = A1_2
    L8_2 = A2_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L6_2
    return L5_2
  end
  if A2_2 < L4_2 then
    L6_2 = ipairs
    L7_2 = A1_2.buff_list
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.def
      L11_2 = L11_2.HEALTH_SUPPLY
      if L11_2 and L11_2 < 0 then
        L12_2 = L10_2.caster
        if L12_2 == A1_2 then
          L12_2 = A0_2
          L13_2 = A1_2
          L14_2 = A2_2
          L12_2 = L12_2(L13_2, L14_2)
          L5_2 = L12_2
          return L5_2
        end
      end
    end
  end
  if A2_2 < L4_2 then
    L6_2 = A1_2.negotiator
    if L6_2 then
      L6_2 = A1_2.negotiator
      L7_2 = L6_2
      L6_2 = L6_2.is_alive
      L6_2 = L6_2(L7_2)
      if L6_2 then
        L6_2 = L4_2 - A2_2
        L7_2 = A1_2.negotiator
        L8_2 = L7_2
        L7_2 = L7_2.set_hp
        L9_2 = A1_2.negotiator
        L9_2 = L9_2.hp
        L9_2 = L9_2 - L6_2
        L7_2 = L7_2(L8_2, L9_2)
        L5_2 = L7_2
        if L5_2 ~= 0 then
          L7_2 = math
          L7_2 = L7_2.floor
          L8_2 = L5_2 + 0.5
          L7_2 = L7_2(L8_2)
          L8_2 = A1_2.negotiator
          L9_2 = L8_2
          L8_2 = L8_2.add_info_popup
          L10_2 = {}
          L10_2.field = "hp"
          L10_2.str = L7_2
          L8_2(L9_2, L10_2)
        end
        L7_2 = A1_2.negotiator
        L8_2 = L7_2
        L7_2 = L7_2.add_info_popup
        L9_2 = {}
        L9_2.field = "action"
        L9_2.key = "battle.popup.absorbed"
        L7_2(L8_2, L9_2)
        if L5_2 == 0 then
          L7_2 = A1_2.negotiator
          L8_2 = L7_2
          L7_2 = L7_2.do_die
          L7_2(L8_2)
          A1_2.negotiator = nil
        end
        A1_2.no_popup = true
    end
  end
  else
    L6_2 = A0_2
    L7_2 = A1_2
    L8_2 = A2_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L6_2
  end
  return L5_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L3_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
    L3_2 = override_method
    L4_2 = L2_2.add_damage_popup
    L5_2 = L2_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.add_damage_popup = L3_2
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_init_dir
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.stage_rect
  L3_2 = L3_2.maxX
  L3_2 = L3_2 * 0.5
  L4_2 = {}
  L5_2 = 450 * L2_2
  L5_2 = L3_2 - L5_2
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  return L4_2
end

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.unit
  L2_2 = {}
  L2_2.id = 1017
  L4_2 = A0_2
  L3_2 = A0_2.get_arg0
  L3_2 = L3_2(L4_2)
  L2_2.level = L3_2
  L3_2 = L1_2.stars
  L2_2.stars = L3_2
  L3_2 = L1_2.rank
  L2_2.rank = L3_2
  L3_2 = {}
  L3_2.is_monster = true
  L3_2.estimate_rank = true
  L3_2.estimate_skill = true
  L4_2 = L1_2.config
  L4_2 = L4_2.hp_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.hp_mod = L4_2
  L4_2 = L1_2.config
  L4_2 = L4_2.dps_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.dps_mod = L4_2
  L4_2 = L1_2.battle
  L5_2 = L5_1
  L6_2 = L1_2
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = Unit
  L6_2 = L6_2.create
  L7_2 = L2_2
  L8_2 = L1_2.self_camp
  L9_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L1_2.self_camp
  L6_2.direction = L7_2
  L8_2 = L4_2
  L7_2 = L4_2.summon_unit
  L9_2 = L6_2
  L10_2 = L5_2
  L11_2 = L1_2
  L12_2 = "Idle"
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  L1_2.negotiator = L6_2
  L7_2 = L6_2.skills
  L7_2 = L7_2.MonsImp_atk
  L9_2 = A0_2
  L8_2 = A0_2.search_all_targets
  L10_2 = L1_2.opp_camp
  L11_2 = {}
  L11_2.enchanted = true
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = #L8_2
  L9_2 = L8_2[L9_2]
  L11_2 = L6_2
  L10_2 = L6_2.cast_skill
  L12_2 = L7_2
  L13_2 = L9_2
  L10_2(L11_2, L12_2, L13_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.check_alive_ally
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.check_alive_opponent
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.unit
  L5_2 = L4_2
  L4_2 = L4_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 and not L2_2 then
    return
  end
  if not L3_2 then
    return
  end
  L4_2 = L6_1
  L5_2 = A0_2
  L4_2(L5_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_skelet
  L5_2 = "MonsImp"
  L6_2 = {}
  L7_2 = "Damaged"
  L8_2 = "Death"
  L9_2 = "Move"
  L10_2 = "Idle"
  L11_2 = "atk"
  L12_2 = "atk2"
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L6_2[5] = L11_2
  L6_2[6] = L12_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.MonsImp_atk_explosion
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.MonsImp_sp_explosion
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_MonsImp_atk_bullet"
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_MonsImp_sp_bullet"
  L3_2(L4_2, L5_2)
end

L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.preload_resources
L12_1 = L8_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.preload_resources = L10_1
L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.update
L12_1 = L1_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.update = L10_1
L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.apply_start_change
L12_1 = L4_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.apply_start_change = L10_1
L9_1 = relic
L10_1 = {}
L11_1 = {}
L11_1.time = 0.5
L11_1.name = "wait"
L12_1 = {}
L12_1.time = 0
L12_1.name = "activate"
L12_1.on_start = L7_1
L10_1[1] = L11_1
L10_1[2] = L12_1
L9_1.stages = L10_1
