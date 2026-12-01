local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = 20
L1_1 = require
L2_1 = "model.battle.area"
L1_1 = L1_1(L2_1)

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = A1_2.battle_initial_time
  if not L4_2 then
    L4_2 = L3_2.time
    L4_2 = L4_2 + A2_2
    A1_2.battle_initial_time = L4_2
  end
  L4_2 = A1_2.battle_initial_time
  L5_2 = L3_2.time
  L4_2 = L4_2 - L5_2
  L5_2 = L0_1
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L1_1.baseclass
  L3_2 = L3_2.update
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.time
  if not (L3_2 <= 0) then
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_18
    end
  end
  A1_2.timer = 0
  L4_2 = A1_2
  L3_2 = A1_2.terminate
  L3_2(L4_2)
  do return end
  ::lbl_18::
  L3_2 = A1_2.timer
  L3_2 = L3_2 + A2_2
  A1_2.timer = L3_2
  L3_2 = A1_2.time
  L3_2 = L3_2 - A2_2
  A1_2.time = L3_2
  L3_2 = A1_2.timer
  L4_2 = A1_2.start_damage
  if L3_2 > L4_2 then
    L3_2 = A1_2.timer
    L4_2 = A1_2.end_damage
    if L3_2 < L4_2 then
      L3_2 = A1_2.step
      L3_2 = L3_2 + 30
      A1_2.step = L3_2
      L3_2 = {}
      L4_2 = A1_2.position
      L4_2 = L4_2[1]
      L5_2 = A1_2.step
      L6_2 = A1_2.direction
      L5_2 = L5_2 * L6_2
      L4_2 = L4_2 + L5_2
      L5_2 = A1_2.position
      L5_2 = L5_2[2]
      L3_2[1] = L4_2
      L3_2[2] = L5_2
      L4_2 = A1_2.unit
      L4_2 = L4_2.battle
      L5_2 = L4_2
      L4_2 = L4_2.foreach_alive_unit
      L6_2 = A1_2.affect_camp
      L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
      for L7_2 in L4_2, L5_2, L6_2 do
        L8_2 = common
        L8_2 = L8_2.is_element_in_table
        L9_2 = A1_2.targets
        L10_2 = L7_2
        L8_2 = L8_2(L9_2, L10_2)
        if not L8_2 then
          L8_2 = L7_2.buff_effects
          L8_2 = L8_2.untargetable
          if not L8_2 then
            L8_2 = Engine
            L8_2 = L8_2.calc_distance_sq
            L9_2 = L7_2.position
            L10_2 = L3_2
            L8_2 = L8_2(L9_2, L10_2)
            L8_2 = L8_2 ^ 0.5
            L9_2 = A1_2.aoe
            if L8_2 < L9_2 then
              L10_2 = A1_2
              L9_2 = A1_2.take_effect_on
              L11_2 = L7_2
              L9_2(L10_2, L11_2)
            end
          end
        end
      end
    end
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.is_element_in_table
    L5_2 = A1_2.targets
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L4_2 = table
      L4_2 = L4_2.insert
      L5_2 = A1_2.targets
      L6_2 = A2_2
      L4_2(L5_2, L6_2)
      L4_2 = A1_2.unit
      L5_2 = A1_2.source_relic
      L6_2 = common
      L6_2 = L6_2.wraptable
      L7_2 = L5_2.def
      L7_2 = L7_2.skill
      L7_2 = L7_2.buff
      L8_2 = {}
      L9_2 = A2_2.attribs
      L9_2 = L9_2.PHYSICAL_DAMAGE
      L9_2 = -L9_2
      L9_2 = L9_2 * 0.3
      L8_2.PHYSICAL_DAMAGE = L9_2
      L9_2 = A2_2.attribs
      L9_2 = L9_2.MAGIC_STRENGTH
      L9_2 = -L9_2
      L9_2 = L9_2 * 0.3
      L8_2.MAGIC_STRENGTH = L9_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = Buff
      L7_2 = L7_2.create
      L8_2 = L6_2
      L9_2 = A2_2
      L10_2 = L4_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L8_2 = {}
      L9_2 = Constants
      L9_2 = L9_2.damage_type
      L9_2 = L9_2.holy
      L8_2.damage_type = L9_2
      L8_2.field = "hp"
      L8_2.source = L4_2
      L10_2 = L5_2
      L9_2 = L5_2.get_arg0
      L9_2 = L9_2(L10_2)
      L8_2.amount = L9_2
      L10_2 = A2_2
      L9_2 = A2_2.take_damage
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
      L10_2 = A2_2
      L9_2 = A2_2.add_buff
      L11_2 = L7_2
      L12_2 = L4_2
      L9_2(L10_2, L11_2, L12_2)
      L10_2 = A2_2
      L9_2 = A2_2.add_info_popup
      L11_2 = {}
      L11_2.field = "buff"
      L11_2.key = "battle.popup.attack_weakened"
      L11_2.pause = 0.25
      L9_2(L10_2, L11_2)
    end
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
  L5_2 = L3_2 * L2_2
  L5_2 = L3_2 - L5_2
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  return L4_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L4_2 = L5_1
  L5_2 = L2_2
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = L2_2.opp_camp
  L5_2.affected_camp = L6_2
  L5_2.position = L4_2
  L5_2.effect_scale = 0.14
  L5_2.effect = "HeroMummy#animation_HeroMummy_Sp1"
  L5_2.time = 10
  L5_2.z = 1
  L7_2 = L2_2
  L6_2 = L2_2.get_init_dir
  L6_2 = L6_2(L7_2)
  if L6_2 == -1 then
    L5_2.reflection = true
  else
    L5_2.reflection = false
  end
  L6_2 = {}
  L6_2.caster = L2_2
  L8_2 = L2_2
  L7_2 = L2_2.get_init_dir
  L7_2 = L7_2(L8_2)
  L6_2.direction = L7_2
  L6_2.start_damage = 1.5
  L6_2.end_damage = 4.666
  L6_2.aoe = 100
  L6_2.damage = nil
  L6_2.step = 0
  L7_2 = {}
  L6_2.targets = L7_2
  L6_2.source_relic = A0_2
  L7_2 = L1_1.create
  L8_2 = L2_2
  L9_2 = L5_2
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = override_method
  L9_2 = L7_2.update
  L10_2 = L3_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.update = L8_2
  L8_2 = override_method
  L9_2 = L7_2.take_effect_on
  L10_2 = L4_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.take_effect_on = L8_2
  L8_2 = L2_2.battle
  L9_2 = L8_2
  L8_2 = L8_2.add_area
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_HeroMummy_Sp1"
  L3_2(L4_2, L5_2)
end

L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.preload_resources
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.update
L11_1 = L2_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.update = L9_1
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "apply"
L11_1.on_start = L6_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
