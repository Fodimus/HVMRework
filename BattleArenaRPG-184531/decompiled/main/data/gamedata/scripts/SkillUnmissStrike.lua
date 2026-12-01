local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = 3
L1_1 = 14
L2_1 = require
L3_1 = "model.battle.area"
L2_1 = L2_1(L3_1)
L3_1 = {}
L4_1 = "animation_Fairy_arrow_green"
L5_1 = "animation_Fairy_arrow_lightning"
L6_1 = "animation_Fairy_arrow_red"
L3_1[1] = L4_1
L3_1[2] = L5_1
L3_1[3] = L6_1
L4_1 = {}
L5_1 = 0
L6_1 = -10
L7_1 = 10
L4_1[1] = L5_1
L4_1[2] = L6_1
L4_1[3] = L7_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = relic
  L5_2 = L5_2.active_in_battle
  if not L5_2 then
    L5_2 = relic
    L5_2 = L5_2.def
    L5_2 = L5_2.skill
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    L5_2 = L5_2 * 0.01
    if L4_2 <= L5_2 then
      L6_2 = relic
      L7_2 = L6_2
      L6_2 = L6_2.activate
      L6_2(L7_2)
    end
  end
  return L3_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L5_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.position
  L2_2 = L2_2[1]
  L3_2 = A1_2.position
  L3_2 = L3_2[1]
  L2_2 = L2_2 - L3_2
  L3_2 = A0_2.direction
  L3_2 = L3_2 * L2_2
  if 0 < L3_2 then
    L3_2 = true
    return L3_2
  end
  L3_2 = Engine
  L3_2 = L3_2.calc_distance_linear
  L4_2 = A1_2.position
  L5_2 = A0_2.position
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2 < 30
  return L4_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.projectile_target
  if L2_2 then
    L2_2 = A1_2.projectile_target
    L3_2 = L2_2
    L2_2 = L2_2.is_alive
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = Engine
      L2_2 = L2_2.calc_distance_linear
      L3_2 = A1_2.projectile_target
      L3_2 = L3_2.position
      L4_2 = A1_2.position
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = L7_1
      L4_2 = A1_2
      L5_2 = A1_2.projectile_target
      L3_2 = L3_2(L4_2, L5_2)
      if L3_2 then
        L4_2 = A1_2
        L3_2 = A1_2.take_effect_on
        L5_2 = A1_2.projectile_target
        L3_2(L4_2, L5_2)
        L4_2 = A1_2
        L3_2 = A1_2.terminate
        L3_2(L4_2)
      end
  end
  else
    L2_2 = A1_2.unit
    L2_2 = L2_2.battle
    L3_2 = L2_2
    L2_2 = L2_2.foreach_alive_unit
    L4_2 = A1_2.affect_camp
    L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
    for L5_2 in L2_2, L3_2, L4_2 do
      L6_2 = Engine
      L6_2 = L6_2.calc_distance_linear
      L7_2 = L5_2.position
      L8_2 = A1_2.position
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L5_2.buff_effects
      L7_2 = L7_2.untargetable
      if not L7_2 then
        L7_2 = L7_1
        L8_2 = A1_2
        L9_2 = L5_2
        L7_2 = L7_2(L8_2, L9_2)
        if L7_2 then
          L8_2 = A1_2
          L7_2 = A1_2.take_effect_on
          L9_2 = L5_2
          L7_2(L8_2, L9_2)
          L8_2 = A1_2
          L7_2 = A1_2.terminate
          L7_2(L8_2)
          return
        end
      end
    end
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.source_relic
    if L4_2 then
      L4_2 = A1_2.source_relic
      L5_2 = {}
      L6_2 = Constants
      L6_2 = L6_2.damage_type
      L6_2 = L6_2.holy
      L5_2.damage_type = L6_2
      L5_2.field = "hp"
      L6_2 = A1_2.unit
      L5_2.source = L6_2
      L7_2 = L4_2
      L6_2 = L4_2.get_arg0
      L6_2 = L6_2(L7_2)
      L5_2.amount = L6_2
      L7_2 = L4_2
      L6_2 = L4_2.do_damage
      L8_2 = A2_2
      L9_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      if L6_2 then
        L8_2 = A2_2
        L7_2 = A2_2.is_alive
        L7_2 = L7_2(L8_2)
        if L7_2 then
          L7_2 = A1_2.projectile_type
          if L7_2 == 1 then
            L7_2 = common
            L7_2 = L7_2.wraptable
            L8_2 = Defs
            L8_2 = L8_2.buffs
            L8_2 = L8_2.by_id
            L9_2 = L1_1
            L8_2 = L8_2[L9_2]
            L9_2 = {}
            L10_2 = L4_2.def
            L10_2 = L10_2.skill
            L10_2 = L10_2.script_args
            L10_2 = L10_2[2]
            L9_2.time = L10_2
            L7_2 = L7_2(L8_2, L9_2)
            L8_2 = Buff
            L8_2 = L8_2.create
            L9_2 = L7_2
            L10_2 = A2_2
            L11_2 = A1_2.unit
            L8_2 = L8_2(L9_2, L10_2, L11_2)
            L10_2 = A2_2
            L9_2 = A2_2.add_buff
            L11_2 = L8_2
            L12_2 = A1_2.unit
            L9_2(L10_2, L11_2, L12_2)
          else
            L7_2 = A1_2.projectile_type
            if L7_2 == 2 then
              L8_2 = L4_2
              L7_2 = L4_2.do_damage
              L9_2 = A2_2
              L10_2 = L5_2
              L7_2(L8_2, L9_2, L10_2)
            else
              L7_2 = A2_2.mp
              if not L7_2 then
                L7_2 = 0
              end
              L8_2 = {}
              L9_2 = Constants
              L9_2 = L9_2.damage_type
              L9_2 = L9_2.holy
              L8_2.damage_type = L9_2
              L8_2.field = "mp"
              L9_2 = A1_2.unit
              L8_2.source = L9_2
              L8_2.amount = L7_2
              L10_2 = L4_2
              L9_2 = L4_2.do_damage
              L11_2 = A2_2
              L12_2 = L8_2
              L9_2(L10_2, L11_2, L12_2)
            end
          end
        end
      end
    end
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L5_2 = A0_2
  L4_2 = A0_2.search_camp_targets
  L6_2 = L2_2.opp_camp
  L7_2 = {}
  L7_2.enchanted = true
  L8_2 = Constants
  L8_2 = L8_2.unit_type
  L8_2 = L8_2.hero
  L7_2.unit_type = L8_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = #L4_2
  L6_2 = L0_1
  if L5_2 < L6_2 then
    L5_2 = L0_1
    L6_2 = #L4_2
    L5_2 = L5_2 - L6_2
    L7_2 = A0_2
    L6_2 = A0_2.search_camp_targets
    L8_2 = L2_2.opp_camp
    L9_2 = {}
    L9_2.enchanted = true
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L7_2 = common
    L7_2 = L7_2.filter
    L8_2 = L6_2
    
    function L9_2(A0_3)
      local L1_3, L2_3
      L1_3 = A0_3.def
      L1_3 = L1_3.unit_type
      L1_3 = not L1_3
      L2_3 = Constants
      L2_3 = L2_3.unit_type
      L2_3 = L2_3.hero
      L1_3 = L1_3 == L2_3
      return L1_3
    end
    
    L7_2(L8_2, L9_2)
    L7_2 = 1
    L8_2 = L5_2
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L12_2 = A0_2
      L11_2 = A0_2.get_random_target
      L13_2 = L6_2
      L11_2, L12_2 = L11_2(L12_2, L13_2)
      if L11_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L4_2
        L15_2 = L11_2
        L13_2(L14_2, L15_2)
        L13_2 = table
        L13_2 = L13_2.remove
        L14_2 = L6_2
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      else
        break
      end
    end
  end
  L5_2 = common
  L5_2 = L5_2.copy_list
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2[1]
  if not L6_2 then
    return
  end
  L6_2 = 1
  L7_2 = L0_1
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L5_2[1]
    if not L10_2 then
      L10_2 = common
      L10_2 = L10_2.copy_list
      L11_2 = L4_2
      L10_2 = L10_2(L11_2)
      L5_2 = L10_2
    end
    L11_2 = A0_2
    L10_2 = A0_2.get_random_target
    L12_2 = L5_2
    L10_2, L11_2 = L10_2(L11_2, L12_2)
    L12_2 = table
    L12_2 = L12_2.remove
    L13_2 = L5_2
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
    L12_2 = {}
    L13_2 = L2_2.position
    L13_2 = L13_2[1]
    L14_2 = L2_2.position
    L14_2 = L14_2[2]
    L14_2 = L14_2 - 40
    L15_2 = L4_1[L9_2]
    L14_2 = L14_2 + L15_2
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L13_2 = {}
    L14_2 = L2_2.opp_camp
    L13_2.affected_camp = L14_2
    L13_2.position = L12_2
    L14_2 = L3_1[L9_2]
    L13_2.effect = L14_2
    L13_2.interval = 0.125
    L13_2.time = 5
    L14_2 = L10_2.position
    L14_2 = L14_2[1]
    L15_2 = L2_2.position
    L15_2 = L15_2[1]
    L14_2 = L14_2 - L15_2
    L14_2 = 0 <= L14_2
    if L14_2 then
      L15_2 = 1
      if L15_2 then
        goto lbl_111
      end
    end
    L15_2 = -1
    ::lbl_111::
    L16_2 = 400 * L15_2
    L18_2 = L2_2
    L17_2 = L2_2.get_init_dir
    L17_2 = L17_2(L18_2)
    if L17_2 == 1 then
      L13_2.reflection = false
    else
      L13_2.reflection = true
    end
    L17_2 = {}
    L18_2 = {}
    L19_2 = L16_2
    L20_2 = 0
    L18_2[1] = L19_2
    L18_2[2] = L20_2
    L17_2.velocity = L18_2
    L17_2.start_position = L12_2
    L17_2.projectile_target = L10_2
    L17_2.projectile_type = L9_2
    L17_2.direction = L15_2
    L17_2.source_relic = A0_2
    L18_2 = L2_1.create
    L19_2 = L2_2
    L20_2 = L13_2
    L21_2 = L17_2
    L18_2 = L18_2(L19_2, L20_2, L21_2)
    L19_2 = override_method
    L20_2 = L18_2.take_effect_at
    L21_2 = L8_1
    L19_2 = L19_2(L20_2, L21_2)
    L18_2.take_effect_at = L19_2
    L19_2 = override_method
    L20_2 = L18_2.take_effect_on
    L21_2 = L9_1
    L19_2 = L19_2(L20_2, L21_2)
    L18_2.take_effect_on = L19_2
    L20_2 = L3_2
    L19_2 = L3_2.add_area
    L21_2 = L18_2
    L19_2(L20_2, L21_2)
  end
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = 1
  L4_2 = 3
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L8_2 = A2_2
    L7_2 = A2_2.load_art
    L9_2 = L3_1[L6_2]
    L7_2(L8_2, L9_2)
  end
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.stun
  L3_2(L4_2, L5_2)
end

L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.preload_resources
L15_1 = L11_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.preload_resources = L13_1
L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.apply_start_change
L15_1 = L6_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.apply_start_change = L13_1
L12_1 = relic
L12_1.cast_after_death = true
L12_1 = relic
L13_1 = {}
L14_1 = {}
L14_1.time = 0.5
L14_1.name = "wait"
L15_1 = {}
L15_1.time = 0
L15_1.name = "apply"
L15_1.on_start = L10_1
L13_1[1] = L14_1
L13_1[2] = L15_1
L12_1.stages = L13_1
