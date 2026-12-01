local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.buffs.retract"
L1_1 = L1_1(L2_1)

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  A1_2.cast_after_death = true
  L3_2 = A1_2
  L2_2 = A1_2.activate
  L2_2(L3_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = A1_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.time
  if L3_2 <= 0 then
    L4_2 = A1_2
    L3_2 = A1_2.terminate
    L3_2(L4_2)
    return
  end
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = A1_2.affect_camp
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = L6_2.config
    L7_2 = L7_2.relic_untargetable
    if not L7_2 then
      L7_2 = Engine
      L7_2 = L7_2.calc_distance_sq
      L8_2 = L6_2.position
      L9_2 = A1_2.position
      L7_2 = L7_2(L8_2, L9_2)
      L7_2 = L7_2 ^ 0.5
      L8_2 = A1_2.aoe
      if L7_2 < L8_2 then
        L8_2 = A1_2.affected_unit
        L8_2 = L8_2[L6_2]
        if not L8_2 then
          L8_2 = L6_2.self_camp
          L9_2 = A1_2.self_camp
          if L8_2 == L9_2 then
            L8_2 = Buff
            L8_2 = L8_2.create
            L9_2 = A1_2.buff
            L10_2 = L6_2
            L11_2 = A1_2.unit
            L8_2 = L8_2(L9_2, L10_2, L11_2)
            L8_2.area = A1_2
            L9_2 = override_method
            L10_2 = L8_2.on_added
            L11_2 = L3_1
            L9_2 = L9_2(L10_2, L11_2)
            L8_2.on_added = L9_2
            L10_2 = L6_2
            L9_2 = L6_2.add_buff
            L11_2 = L8_2
            L12_2 = A1_2.unit
            L9_2(L10_2, L11_2, L12_2)
          else
            L9_2 = L6_2
            L8_2 = L6_2.take_damage
            L10_2 = A1_2.dmg_data
            L8_2 = L8_2(L9_2, L10_2)
            if L8_2 then
              L10_2 = L6_2
              L9_2 = L6_2.is_invulnerable
              L9_2 = L9_2(L10_2)
              if not L9_2 then
                L9_2 = L6_2.def
                L9_2 = L9_2.no_retraction
                if not L9_2 then
                  L9_2 = L1_1.create
                  L10_2 = Defs
                  L10_2 = L10_2.buffs
                  L10_2 = L10_2.by_id
                  L11_2 = A1_2.retract_id
                  L10_2 = L10_2[L11_2]
                  L11_2 = L6_2
                  L12_2 = A1_2.caster
                  L13_2 = 70
                  L14_2 = A1_2
                  L15_2 = 5
                  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
                  L11_2 = L6_2
                  L10_2 = L6_2.add_buff
                  L12_2 = L9_2
                  L13_2 = A1_2.caster
                  L10_2(L11_2, L12_2, L13_2)
                end
              end
            end
            L9_2 = A1_2.affected_unit
            L9_2[L6_2] = true
          end
        end
      end
    end
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.delegate
  if L2_2 then
    L2_2 = A1_2.delegate
    L2_2 = L2_2._show_end
    if L2_2 then
      return
    else
      L2_2 = A1_2.delegate
      L3_2 = L2_2
      L2_2 = L2_2.show_end_anim
      L2_2(L3_2)
      return
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.unit
  L2_2 = A0_2.def
  L2_2 = L2_2.skill
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  L3_2 = A0_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.script_args
  L3_2 = L3_2[2]
  L4_2 = common
  L4_2 = L4_2.copy
  L5_2 = L1_2.position
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = Constants
  L6_2 = L6_2.camp
  L6_2 = L6_2.both
  L5_2.affected_camp = L6_2
  L5_2.position = L4_2
  L5_2.effect_scale = 0.22
  L5_2.effect = "HeroOverlord_epic_1#animation_HeroOverlord_epic_1_sp1_aura"
  L6_2 = L3_2 + 1
  L5_2.interval = L6_2
  L5_2.time = L3_2
  L6_2 = {}
  L7_2 = Constants
  L7_2 = L7_2.damage_type
  L7_2 = L7_2.holy
  L6_2.damage_type = L7_2
  L6_2.field = "hp"
  L6_2.source = L1_2
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2.amount = L7_2
  L7_2 = common
  L7_2 = L7_2.wraptable
  L8_2 = A0_2.def
  L8_2 = L8_2.skill
  L8_2 = L8_2.buff
  L9_2 = {}
  L11_2 = A0_2
  L10_2 = A0_2.get_arg0
  L10_2 = L10_2(L11_2)
  L9_2.shield_value = L10_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L8_2.aoe = L2_2
  L9_2 = L1_2.self_camp
  L8_2.self_camp = L9_2
  L8_2.buff = L7_2
  L8_2.dmg_data = L6_2
  L9_2 = A0_2.def
  L9_2 = L9_2.skill
  L9_2 = L9_2.script_args
  L9_2 = L9_2[3]
  L8_2.retract_id = L9_2
  L9_2 = L0_1.create
  L10_2 = L1_2
  L11_2 = L5_2
  L12_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = override_method
  L11_2 = L9_2.terminate
  L12_2 = L5_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.terminate = L10_2
  L10_2 = override_method
  L11_2 = L9_2.update
  L12_2 = L4_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.update = L10_2
  L10_2 = {}
  L9_2.affected_unit = L10_2
  L10_2 = L1_2.battle
  L11_2 = L10_2
  L10_2 = L10_2.add_area
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
  return L9_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L6_1
  L3_2 = A0_2
  L2_2(L3_2)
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
  L5_2 = L5_2.HeroOverlord_epic_1_sp1_aura
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.spin_shields_blue
  L3_2(L4_2, L5_2)
end

L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.on_die
L12_1 = L2_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.on_die = L10_1
L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.preload_resources
L12_1 = L8_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.preload_resources = L10_1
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
