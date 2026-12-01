local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = 0.8

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.config
  L4_2 = L4_2.is_summoned
  if L4_2 then
    return L3_2
  end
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

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L1_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
  L3_2 = A1_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.script_args
  L3_2 = L3_2[2]
  A1_2.timer = L3_2
end

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if not A0_2 then
    return
  end
  L1_2 = A0_2.affected_unit
  L2_2 = pairs
  L3_2 = L1_2 or L3_2
  if not L1_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if L5_2 then
      L8_2 = L5_2
      L7_2 = L5_2.is_alive
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L8_2 = L5_2
        L7_2 = L5_2.remove_buff
        L9_2 = L6_2
        L7_2(L8_2, L9_2)
      end
    end
  end
  L2_2 = A0_2.aura_effect
  if L2_2 then
    L2_2 = A0_2.aura_effect
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
    A0_2.aura_effect = nil
  end
  A0_2.finished = true
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = relic
  L2_2 = L2_2.affected_unit
  if L2_2 then
    L2_2 = relic
    L2_2 = L2_2.affected_unit
    L3_2 = A1_2.unit
    L2_2[L3_2] = nil
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = relic
  L2_2 = L2_2.affected_unit
  if L2_2 then
    L2_2 = relic
    L2_2 = L2_2.affected_unit
    L3_2 = A1_2.unit
    L2_2[L3_2] = A1_2
  end
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L3_1
  L5_2 = relic
  L4_2(L5_2)
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 + A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A1_2.attack_timer
  L4_2 = A1_2.interval
  if L3_2 >= L4_2 then
    L3_2 = relic
    if L3_2 then
      L3_2 = {}
      L4_2 = Constants
      L4_2 = L4_2.damage_type
      L4_2 = L4_2.holy
      L3_2.damage_type = L4_2
      L3_2.field = "hp"
      L4_2 = A1_2.caster
      L3_2.source = L4_2
      L4_2 = relic
      L5_2 = L4_2
      L4_2 = L4_2.get_arg0
      L4_2 = L4_2(L5_2)
      L3_2.amount = L4_2
      L4_2 = relic
      L5_2 = L4_2
      L4_2 = L4_2.do_damage
      L6_2 = A1_2.unit
      L7_2 = L3_2
      L4_2(L5_2, L6_2, L7_2)
      L4_2 = A1_2.unit
      L5_2 = L4_2
      L4_2 = L4_2.add_effect
      L6_2 = {}
      L7_2 = Defs
      L7_2 = L7_2.effects
      L7_2 = L7_2.by_name
      L7_2 = L7_2.hit
      L6_2.def = L7_2
      L4_2(L5_2, L6_2)
    end
    L3_2 = A1_2.attack_timer
    L4_2 = A1_2.interval
    L3_2 = L3_2 - L4_2
    A1_2.attack_timer = L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = relic
  L3_2 = L3_2.active_in_battle
  if L3_2 then
    L3_2 = relic
    L3_2 = L3_2.timer
    if L3_2 then
      L3_2 = relic
      L3_2 = L3_2.timer
      if 0 < L3_2 then
        L3_2 = relic
        L3_2 = L3_2.finished
        if not L3_2 then
          L3_2 = relic
          L4_2 = relic
          L4_2 = L4_2.timer
          L4_2 = L4_2 - A2_2
          L3_2.timer = L4_2
          L3_2 = relic
          L3_2 = L3_2.timer
          if 0 < L3_2 then
            L3_2 = A1_2.battle
            L4_2 = L3_2
            L3_2 = L3_2.foreach_alive_unit
            L5_2 = A1_2.opp_camp
            L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
            for L6_2 in L3_2, L4_2, L5_2 do
              if L6_2 == A1_2 then
              else
                L7_2 = Engine
                L7_2 = L7_2.calc_distance_sq
                L8_2 = L6_2.position
                L9_2 = A1_2.position
                L7_2 = L7_2(L8_2, L9_2)
                L7_2 = L7_2 ^ 0.5
                L8_2 = relic
                L8_2 = L8_2.def
                L8_2 = L8_2.skill
                L8_2 = L8_2.script_args
                L8_2 = L8_2[1]
                if L7_2 < L8_2 then
                  L8_2 = relic
                  L8_2 = L8_2.affected_unit
                  L8_2 = L8_2[L6_2]
                  if not L8_2 then
                    L8_2 = Buff
                    L8_2 = L8_2.create
                    L9_2 = relic
                    L9_2 = L9_2.def
                    L9_2 = L9_2.skill
                    L9_2 = L9_2.buff
                    L10_2 = L6_2
                    L11_2 = A1_2
                    L8_2 = L8_2(L9_2, L10_2, L11_2)
                    L8_2.attack_timer = 0
                    L8_2.interval = 1
                    L9_2 = override_method
                    L10_2 = L8_2.update
                    L11_2 = L7_1
                    L9_2 = L9_2(L10_2, L11_2)
                    L8_2.update = L9_2
                    L9_2 = override_method
                    L10_2 = L8_2.on_added
                    L11_2 = L5_1
                    L9_2 = L9_2(L10_2, L11_2)
                    L8_2.on_added = L9_2
                    L9_2 = override_method
                    L10_2 = L8_2.on_removed
                    L11_2 = L4_1
                    L9_2 = L9_2(L10_2, L11_2)
                    L8_2.on_removed = L9_2
                    L10_2 = L6_2
                    L9_2 = L6_2.add_buff
                    L11_2 = L8_2
                    L12_2 = A1_2
                    L9_2(L10_2, L11_2, L12_2)
                  end
                else
                  L8_2 = relic
                  L8_2 = L8_2.affected_unit
                  L8_2 = L8_2[L6_2]
                  if L8_2 then
                    L9_2 = L6_2
                    L8_2 = L6_2.remove_buff
                    L10_2 = relic
                    L10_2 = L10_2.affected_unit
                    L10_2 = L10_2[L6_2]
                    L8_2(L9_2, L10_2)
                  end
                end
              end
            end
          else
            L3_2 = L3_1
            L4_2 = relic
            L3_2(L4_2)
          end
        end
      end
    end
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = {}
  A0_2.affected_unit = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.add_effect
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.HeroOverlord_epic_1_sp1_aura
  L5_2.def = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.aura_effect = L3_2
  L3_2 = override_method
  L4_2 = L2_2.do_die
  L5_2 = L6_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.do_die = L3_2
  L3_2 = override_method
  L4_2 = L2_2.do_delay_damage
  L5_2 = L8_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.do_delay_damage = L3_2
end

function L10_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.hit
  L3_2(L4_2, L5_2)
end

L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.preload_resources
L14_1 = L10_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.preload_resources = L12_1
L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.apply_start_change
L14_1 = L2_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.apply_start_change = L12_1
L11_1 = relic
L12_1 = {}
L13_1 = {}
L13_1.time = 0.5
L13_1.name = "wait"
L14_1 = {}
L14_1.time = 0
L14_1.name = "apply"
L14_1.on_start = L9_1
L12_1[1] = L13_1
L12_1[2] = L14_1
L11_1.stages = L12_1
