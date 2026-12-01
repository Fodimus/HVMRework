local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = 500
L2_1 = 0.007
L3_1 = 400

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = relic
  if L2_2 then
    L2_2 = relic
    L2_2 = L2_2.active_in_battle
    if not L2_2 then
      L2_2 = relic
      L3_2 = L2_2
      L2_2 = L2_2.activate
      L2_2(L3_2)
    end
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = L2_2.manual_skill
    L4_2 = override_method
    L5_2 = L2_2.manual_skill
    L5_2 = L5_2.finish
    L6_2 = L4_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = L3_1
  L3_2 = L2_1
  L2_2 = L2_2 / L3_2
  L3_2 = A1_2.start_x
  L4_2 = A1_2.position
  L4_2 = L4_2[1]
  L5_2 = L1_1
  L6_2 = A1_2.direction
  L5_2 = L5_2 * L6_2
  L4_2 = L4_2 - L5_2
  L5_2 = A1_2.start_x
  L4_2 = L4_2 - L5_2
  L4_2 = L4_2 * L2_2
  L3_2 = L3_2 + L4_2
  L4_2 = {}
  L5_2 = L3_2
  L6_2 = A1_2.position
  L6_2 = L6_2[2]
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L7_2 = A1_2.affect_camp
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L9_2 = L8_2.buff_effects
    L9_2 = L9_2.untargetable
    if L9_2 then
    else
      L9_2 = Engine
      L9_2 = L9_2.calc_distance_linear
      L10_2 = L8_2.position
      L11_2 = L4_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = A1_2.radius
      if L9_2 < L10_2 then
        L10_2 = A1_2.wave_affected_units
        L10_2 = L10_2[L8_2]
        if not L10_2 then
          L10_2 = A1_2.wave_affected_units
          L10_2[L8_2] = true
          L11_2 = L8_2
          L10_2 = L8_2.add_effect
          L12_2 = {}
          L13_2 = Defs
          L13_2 = L13_2.effects
          L13_2 = L13_2.by_name
          L13_2 = L13_2.HeroSeaTriton_Atk_Explosion_Wave
          L12_2.def = L13_2
          L10_2(L11_2, L12_2)
          L10_2 = nil
          L11_2 = L8_2.self_camp
          L12_2 = A1_2.caster
          L12_2 = L12_2.self_camp
          if L11_2 == L12_2 then
            L11_2 = common
            L11_2 = L11_2.wraptable
            L12_2 = assert
            L13_2 = A1_2.buff
            L12_2 = L12_2(L13_2)
            L13_2 = {}
            L14_2 = A1_2.heal_mod
            L13_2.HEAL_MOD = L14_2
            L13_2.effect_name = "HeroSeaTriton_epic_1_Sp2_Heart"
            L14_2 = Defs
            L14_2 = L14_2.effects
            L14_2 = L14_2.by_name
            L14_2 = L14_2.HeroSeaTriton_epic_1_Sp2_Heart
            L13_2.effect = L14_2
            L11_2 = L11_2(L12_2, L13_2)
            L10_2 = L11_2
          else
            L11_2 = common
            L11_2 = L11_2.wraptable
            L12_2 = assert
            L13_2 = A1_2.buff
            L12_2 = L12_2(L13_2)
            L13_2 = {}
            L14_2 = A1_2.heal_mod
            L14_2 = -L14_2
            L13_2.HEAL_MOD = L14_2
            L11_2 = L11_2(L12_2, L13_2)
            L10_2 = L11_2
          end
          L11_2 = Buff
          L11_2 = L11_2.create
          L12_2 = L10_2
          L13_2 = L8_2
          L14_2 = A1_2.caster
          L11_2 = L11_2(L12_2, L13_2, L14_2)
          L13_2 = L8_2
          L12_2 = L8_2.add_buff
          L14_2 = L11_2
          L15_2 = A1_2.caster
          L12_2(L13_2, L14_2, L15_2)
        end
      end
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.get_init_dir
  L3_2 = L3_2(L4_2)
  L4_2 = -15
  L6_2 = L2_2
  L5_2 = L2_2.get_init_dir
  L5_2 = L5_2(L6_2)
  if L5_2 == 1 then
    L5_2 = -100
    if L5_2 then
      goto lbl_13
    end
  end
  L5_2 = 900
  ::lbl_13::
  L6_2 = {}
  L7_2 = L1_1
  L7_2 = L7_2 * L3_2
  L7_2 = L5_2 + L7_2
  L8_2 = L4_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = {}
  L8_2 = Constants
  L8_2 = L8_2.camp
  L8_2 = L8_2.both
  L7_2.affected_camp = L8_2
  L7_2.effect = "HeroSeaTriton#animation_HeroSeaTriton_Wave"
  L7_2.interval = 0.1
  L7_2.time = 3
  L7_2.position = L6_2
  L7_2.effect_scale = 0.14
  L7_2.z = 5
  L9_2 = L2_2
  L8_2 = L2_2.get_init_dir
  L8_2 = L8_2(L9_2)
  L8_2 = L8_2 == -1
  L7_2.reflection = L8_2
  L8_2 = {}
  L8_2.caster = L2_2
  L8_2.direction = L3_2
  L9_2 = {}
  L10_2 = L2_1
  L10_2 = L3_2 * L10_2
  L11_2 = 0
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.velocity = L9_2
  L9_2 = {}
  L10_2 = 800 * L3_2
  L10_2 = L5_2 + L10_2
  L11_2 = L4_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.end_position = L9_2
  L8_2.start_x = L5_2
  L9_2 = A0_2.def
  L9_2 = L9_2.skill
  L9_2 = L9_2.buff
  L8_2.buff = L9_2
  L10_2 = A0_2
  L9_2 = A0_2.get_arg0
  L9_2 = L9_2(L10_2)
  L9_2 = L9_2 * 0.01
  L8_2.heal_mod = L9_2
  L8_2.radius = 50
  L9_2 = L0_1.create
  L10_2 = L2_2
  L11_2 = L7_2
  L12_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = {}
  L9_2.wave_affected_units = L10_2
  L10_2 = override_method
  L11_2 = L9_2.take_effect_at
  L12_2 = L6_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.take_effect_at = L10_2
  L10_2 = L2_2.battle
  L11_2 = L10_2
  L10_2 = L10_2.add_area
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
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
  L5_2 = L5_2.HeroSeaTriton_Wave
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroSeaTriton_Atk_Explosion_Wave
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroSeaTriton_epic_1_Sp2_Heart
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
L11_1 = L11_1.apply_start_change
L12_1 = L5_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.apply_start_change = L10_1
L9_1 = relic
L10_1 = {}
L11_1 = {}
L11_1.time = 0.5
L11_1.name = "wait"
L12_1 = {}
L12_1.time = 0
L12_1.name = "apply"
L12_1.on_start = L7_1
L10_1[1] = L11_1
L10_1[2] = L12_1
L9_1.stages = L10_1
