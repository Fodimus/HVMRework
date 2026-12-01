local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = 7
L1_1 = 0.1
L2_1 = {}
L3_1 = 0.3
L4_1 = 0.6
L5_1 = 0.9
L6_1 = 1.2
L7_1 = 1.5
L2_1[1] = L3_1
L2_1[2] = L4_1
L2_1[3] = L5_1
L2_1[4] = L6_1
L2_1[5] = L7_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2.buff_effects
  L4_2 = L4_2.stun
  if L4_2 then
    L4_2 = A1_2.active_in_battle
    if not L4_2 then
      L4_2 = L3_2.relic_ban
      if not L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.activate
        L4_2(L5_2)
      end
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = {}
  L3_2 = -1
  L4_2 = 0
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L3_2 = A1_2.position
  L3_2 = L3_2[1]
  if 400 < L3_2 then
    L3_2 = {}
    L4_2 = 1
    L5_2 = 0
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L2_2 = L3_2
  end
  L4_2 = A1_2
  L3_2 = A1_2.knock_up
  L5_2 = L1_1
  L6_2 = Engine
  L6_2 = L6_2.vec_mult
  L7_2 = L2_2
  L8_2 = L0_1
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.is_alive
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A1_2.source_relic
    if L2_2 then
      goto lbl_13
    end
  end
  do return end
  ::lbl_13::
  L2_2 = {}
  L3_2 = Constants
  L3_2 = L3_2.damage_type
  L3_2 = L3_2.holy
  L2_2.damage_type = L3_2
  L2_2.field = "hp"
  L3_2 = A1_2.caster
  L2_2.source = L3_2
  L3_2 = A1_2.source_relic
  L4_2 = L3_2
  L3_2 = L3_2.get_arg0
  L3_2 = L3_2(L4_2)
  L2_2.amount = L3_2
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = A1_2.caster
  L4_2 = L4_2.relic48_reflection_damage
  L5_2 = {}
  L6_2 = A1_2.unit
  L5_2.target = L6_2
  L5_2.dmg_data = L2_2
  L3_2(L4_2, L5_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.position
  L2_2 = L2_2[1]
  if 400 < L2_2 then
    L2_2 = 1
    if L2_2 then
      goto lbl_13
    end
  end
  L2_2 = -1
  ::lbl_13::
  L3_2 = {}
  L4_2 = Defs
  L4_2 = L4_2.effects
  L4_2 = L4_2.by_name
  L4_2 = L4_2.SkillColdRevenge_Explosion
  L3_2.def = L4_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.position
  L3_2.origin = L4_2
  L3_2.dir = L2_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L4_2 = L4_2.delegate
  if L4_2 then
    L4_2 = A1_2.unit
    L4_2 = L4_2.battle
    L4_2 = L4_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.add_effect
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 + A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = L2_1
  L3_2 = #L3_2
  if L3_2 < 1 then
    L3_2 = math
    L3_2 = L3_2.huge
    A1_2.time_snow = L3_2
  end
  L3_2 = A1_2.attack_timer
  L4_2 = A1_2.time_snow
  if L3_2 >= L4_2 then
    L3_2 = table
    L3_2 = L3_2.remove
    L4_2 = L2_1
    L5_2 = 1
    L3_2(L4_2, L5_2)
    L3_2 = L2_1[1]
    A1_2.time_snow = L3_2
    L3_2 = A1_2.source_relic
    L4_2 = L3_2
    L3_2 = L3_2.search_all_targets
    L5_2 = A1_2.unit
    L5_2 = L5_2.opp_camp
    L6_2 = {}
    L6_2.enchanted = true
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L4_2 = A1_2.source_relic
    L5_2 = L4_2
    L4_2 = L4_2.get_random_target
    L6_2 = L3_2
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      return
    end
    L6_2 = Defs
    L6_2 = L6_2.buffs
    L6_2 = L6_2.by_id
    L6_2 = L6_2[4008]
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L6_2
    L9_2 = {}
    L9_2.time = 0.6
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = Buff
    L8_2 = L8_2.create
    L9_2 = L7_2
    L10_2 = L4_2
    L11_2 = A1_2.caster
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = A1_2.damage
    L8_2.damage = L9_2
    L9_2 = A1_2.source_relic
    L8_2.source_relic = L9_2
    L9_2 = override_method
    L10_2 = L8_2.on_removed_damage
    L11_2 = L5_1
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.on_removed_damage = L9_2
    L9_2 = override_method
    L10_2 = L8_2.on_added
    L11_2 = L6_1
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.on_added = L9_2
    L10_2 = L4_2
    L9_2 = L4_2.add_buff
    L11_2 = L8_2
    L12_2 = A1_2.caster
    L9_2(L10_2, L11_2, L12_2)
  end
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.def
  L2_2 = L2_2.skill
  L2_2 = L2_2.buff
  L3_2 = Buff
  L3_2 = L3_2.create
  L4_2 = L2_2
  L5_2 = A0_2.unit
  L6_2 = A0_2.unit
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L3_2.attack_timer = 0
  L4_2 = L2_1[1]
  L3_2.time_snow = L4_2
  L3_2.source_relic = A0_2
  L4_2 = override_method
  L5_2 = L3_2.update
  L6_2 = L7_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.update = L4_2
  L4_2 = A0_2.unit
  L5_2 = L4_2
  L4_2 = L4_2.add_buff
  L6_2 = L3_2
  L7_2 = A0_2.unit
  L4_2(L5_2, L6_2, L7_2)
end

function L9_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.SkillColdRevenge_Explosion
  L3_2(L4_2, L5_2)
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.relic48_reflection_damage
  L3_2 = L3_2[1]
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = ipairs
      L4_2 = A1_2.relic48_reflection_damage
      if not L4_2 then
        L4_2 = {}
      end
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = L7_2.target
        if L8_2 then
          L8_2 = L7_2.target
          if L8_2 ~= A1_2 then
            L8_2 = L7_2.target
            L9_2 = L8_2
            L8_2 = L8_2.is_alive
            L8_2 = L8_2(L9_2)
            if L8_2 then
              L8_2 = L7_2.target
              L9_2 = L8_2
              L8_2 = L8_2.take_damage
              L10_2 = L7_2.dmg_data
              L8_2 = L8_2(L9_2, L10_2)
              if L8_2 then
                L9_2 = L4_1
                L10_2 = A1_2
                L11_2 = L7_2.target
                L9_2(L10_2, L11_2)
                L9_2 = L7_2.target
                L9_2 = L9_2.frozen_buff
                if not L9_2 then
                  L9_2 = L7_2.target
                  L9_2.frozen_buff = true
                  L9_2 = Defs
                  L9_2 = L9_2.buffs
                  L9_2 = L9_2.by_id
                  L9_2 = L9_2[4005]
                  L10_2 = common
                  L10_2 = L10_2.wraptable
                  L11_2 = L9_2
                  L12_2 = {}
                  L12_2.time = 0.5
                  L12_2.MAGIC_SPEEDER = -70
                  L10_2 = L10_2(L11_2, L12_2)
                  L11_2 = L7_2.target
                  L12_2 = L11_2
                  L11_2 = L11_2.add_buff
                  L13_2 = L10_2
                  L14_2 = A1_2
                  L11_2(L12_2, L13_2, L14_2)
                end
              end
            end
          end
        end
      end
    end
  end
  L3_2 = {}
  A1_2.relic48_reflection_damage = L3_2
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = {}
    L2_2.relic48_reflection_damage = L3_2
    L3_2 = override_method
    L4_2 = L2_2.do_delay_damage
    L5_2 = L10_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.do_delay_damage = L3_2
  end
end

L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.preload_resources
L15_1 = L9_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.preload_resources = L13_1
L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.update
L15_1 = L3_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.update = L13_1
L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.apply_start_change
L15_1 = L11_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.apply_start_change = L13_1
L12_1 = relic
L13_1 = {}
L14_1 = {}
L14_1.time = 0.5
L14_1.name = "wait"
L15_1 = {}
L15_1.time = 0
L15_1.name = "activate"
L15_1.on_start = L8_1
L13_1[1] = L14_1
L13_1[2] = L15_1
L12_1.stages = L13_1
