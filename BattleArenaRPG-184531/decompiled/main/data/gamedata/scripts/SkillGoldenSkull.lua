local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = 0.5
L1_1 = 300
L2_1 = 0.5
L3_1 = 0.075
L4_1 = 400
L5_1 = require
L6_1 = "model.battle.buffs.fear"
L5_1 = L5_1(L6_1)

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = L0_1
  if L4_2 <= L5_2 then
    L5_2 = relic
    L5_2 = L5_2.active_in_battle
    if not L5_2 then
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
  end
  return L3_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L6_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2
  L3_2 = A1_2.check_alive_ally
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    A1_2.lifetime = 0
    L4_2 = A1_2
    L3_2 = A1_2.do_die
    L3_2(L4_2)
  end
  L3_2 = A1_2.lifetime
  if L3_2 <= 0 then
    return
  end
  L3_2 = A1_2.lifetime
  L3_2 = L3_2 - A2_2
  A1_2.lifetime = L3_2
  L3_2 = A1_2.lifetime
  if L3_2 <= 0 then
    L3_2 = A1_2.source_relic
    if L3_2 then
      L3_2 = A1_2.config
      L3_2 = L3_2.summoner
      L5_2 = L3_2
      L4_2 = L3_2.get_affected_camp
      L6_2 = L3_2.opp_camp
      L7_2 = false
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L5_2 = {}
      L6_2 = A1_2.source_relic
      L7_2 = L6_2
      L6_2 = L6_2.get_arg0
      L6_2 = L6_2(L7_2)
      L5_2.amount = L6_2
      L6_2 = Constants
      L6_2 = L6_2.damage_type
      L6_2 = L6_2.holy
      L5_2.damage_type = L6_2
      L5_2.field = "hp"
      L5_2.source = L3_2
      L6_2 = ipairs
      L7_2 = L4_2
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        L11_2 = Engine
        L11_2 = L11_2.calc_distance_linear
        L12_2 = L10_2.position
        L13_2 = A1_2.position
        L11_2 = L11_2(L12_2, L13_2)
        L12_2 = L1_1
        if L11_2 <= L12_2 then
          L13_2 = L10_2
          L12_2 = L10_2.take_damage
          L14_2 = L5_2
          L12_2 = L12_2(L13_2, L14_2)
          if L12_2 then
            L12_2 = L5_1.create
            L13_2 = A1_2.source_relic
            L13_2 = L13_2.def
            L13_2 = L13_2.skill
            L13_2 = L13_2.buff
            L14_2 = L10_2
            L15_2 = L3_2
            L12_2 = L12_2(L13_2, L14_2, L15_2)
            L14_2 = L10_2
            L13_2 = L10_2.add_buff
            L15_2 = L12_2
            L16_2 = L3_2
            L13_2(L14_2, L15_2, L16_2)
            L14_2 = L10_2
            L13_2 = L10_2.add_effect
            L15_2 = {}
            L16_2 = Defs
            L16_2 = L16_2.effects
            L16_2 = L16_2.by_name
            L16_2 = L16_2.HeroExorcist_explosion_atk3
            L15_2.def = L16_2
            L13_2(L14_2, L15_2)
          end
        end
      end
      L7_2 = A1_2
      L6_2 = A1_2.do_die
      L6_2(L7_2)
  end
  else
    L3_2 = A0_2
    L4_2 = A1_2
    L5_2 = A2_2
    L3_2(L4_2, L5_2)
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_idle
  L3_2(L4_2)
end

function L11_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.unit
  L3_2 = {}
  L3_2.id = 1012
  L3_2.level = 1
  L4_2 = L2_2.proto
  L4_2 = L4_2.selected_at
  L3_2.selected_at = L4_2
  L4_2 = {}
  L4_2.is_monster = true
  L4_2.relic_untargetable = true
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.shader_gold
  L5_2.def = L6_2
  L6_2 = Unit
  L6_2 = L6_2.create
  L7_2 = L3_2
  L8_2 = L2_2.self_camp
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L2_1
  L6_2.lifetime = L7_2
  L6_2.source_relic = A0_2
  L8_2 = L6_2
  L7_2 = L6_2.add_buff
  L9_2 = Defs
  L9_2 = L9_2.buffs
  L9_2 = L9_2.by_id
  L9_2 = L9_2[165]
  L10_2 = L2_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = L3_1
  L6_2.skelet_scale = L7_2
  L7_2 = A1_2.position
  L7_2 = L7_2[1]
  L8_2 = L4_1
  if L7_2 >= L8_2 then
    L8_2 = -50
    if L8_2 then
      goto lbl_44
    end
  end
  L8_2 = 50
  ::lbl_44::
  L8_2 = L7_2 + L8_2
  L9_2 = {}
  L10_2 = L8_2
  L11_2 = A1_2.position
  L11_2 = L11_2[2]
  L11_2 = L11_2 + 1
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  if L7_2 < L8_2 then
    L10_2 = -1
    if L10_2 then
      goto lbl_57
    end
  end
  L10_2 = 1
  ::lbl_57::
  L6_2.direction = L10_2
  L10_2 = L2_2.battle
  L11_2 = L10_2
  L10_2 = L10_2.summon_unit
  L12_2 = L6_2
  L13_2 = L9_2
  L14_2 = L2_2
  L15_2 = "Birth"
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  L11_2 = L6_2
  L10_2 = L6_2.hide_hp_at_start
  L10_2(L11_2)
  L10_2 = override_method
  L11_2 = L6_2.get_hp_bar_visible
  L12_2 = L11_1
  L10_2 = L10_2(L11_2, L12_2)
  L6_2.get_hp_bar_visible = L10_2
  L11_2 = L6_2
  L10_2 = L6_2.add_hide_hp
  L10_2(L11_2)
  L10_2 = override_method
  L11_2 = L6_2.process_ai
  L12_2 = L10_1
  L10_2 = L10_2(L11_2, L12_2)
  L6_2.process_ai = L10_2
  L10_2 = override_method
  L11_2 = L6_2.update
  L12_2 = L8_1
  L10_2 = L10_2(L11_2, L12_2)
  L6_2.update = L10_2
  L10_2 = override_method
  L11_2 = L6_2.on_end_battle
  L12_2 = L9_1
  L10_2 = L10_2(L11_2, L12_2)
  L6_2.on_end_battle = L10_2
  L11_2 = L6_2
  L10_2 = L6_2.add_effect
  L12_2 = L5_2
  L10_2(L11_2, L12_2)
  return L6_2
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L5_2 = L2_2.opp_camp
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = #L3_2
  if 0 < L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_random_target
    L6_2 = L3_2
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    L6_2 = L12_1
    L7_2 = A0_2
    L8_2 = L4_2
    L6_2(L7_2, L8_2)
  end
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroJackVlad_sp3
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_skelet
  L5_2 = "HeroVladPump"
  L6_2 = {}
  L7_2 = "Birth"
  L8_2 = "Death"
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroExorcist_explosion_atk3
  L3_2(L4_2, L5_2)
end

L15_1 = relic
L16_1 = override_method
L17_1 = relic
L17_1 = L17_1.preload_resources
L18_1 = L14_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.preload_resources = L16_1
L15_1 = relic
L16_1 = override_method
L17_1 = relic
L17_1 = L17_1.apply_start_change
L18_1 = L7_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.apply_start_change = L16_1
L15_1 = relic
L16_1 = {}
L17_1 = {}
L17_1.time = 0.5
L17_1.name = "wait"
L18_1 = {}
L18_1.time = 0
L18_1.name = "summon"
L18_1.on_start = L13_1
L16_1[1] = L17_1
L16_1[2] = L18_1
L15_1.stages = L16_1
