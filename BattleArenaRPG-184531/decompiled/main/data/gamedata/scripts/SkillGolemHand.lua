local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = 4038
L1_1 = 4141
L2_1 = require
L3_1 = "model.battle.buffs.retract"
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = relic
  L2_2 = L2_2.active_in_battle
  if not L2_2 then
    L2_2 = relic
    L3_2 = L2_2
    L2_2 = L2_2.activate
    L2_2(L3_2)
    return
  end
end

function L4_1(A0_2, A1_2)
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
    L6_2 = L3_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A1_2.source_relic
  L3_2 = L3_2.affected_targets
  L4_2 = A1_2.unit
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.active_in_battle
  if L3_2 then
    L3_2 = A1_2.affected_count
    if L3_2 then
      L3_2 = A1_2.affected_targets
      L3_2 = #L3_2
      L4_2 = 1
      L5_2 = -1
      for L6_2 = L3_2, L4_2, L5_2 do
        L7_2 = A1_2.affected_targets
        L7_2 = L7_2[L6_2]
        L8_2 = {}
        L9_2 = Constants
        L9_2 = L9_2.damage_type
        L9_2 = L9_2.holy
        L8_2.damage_type = L9_2
        L8_2.field = "hp"
        L9_2 = A1_2.unit
        L8_2.source = L9_2
        L10_2 = A1_2
        L9_2 = A1_2.get_arg0
        L9_2 = L9_2(L10_2)
        L8_2.amount = L9_2
        L10_2 = L7_2
        L9_2 = L7_2.take_damage
        L11_2 = L8_2
        L9_2 = L9_2(L10_2, L11_2)
        L10_2 = Defs
        L10_2 = L10_2.buffs
        L10_2 = L10_2.by_id
        L11_2 = L0_1
        L10_2 = L10_2[L11_2]
        L11_2 = Buff
        L11_2 = L11_2.create
        L12_2 = L10_2
        L13_2 = L7_2
        L14_2 = A1_2.unit
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L13_2 = L7_2
        L12_2 = L7_2.add_buff
        L14_2 = L11_2
        L15_2 = A1_2.unit
        L12_2(L13_2, L14_2, L15_2)
        L12_2 = table
        L12_2 = L12_2.remove
        L13_2 = A1_2.affected_targets
        L14_2 = L6_2
        L12_2(L13_2, L14_2)
        L12_2 = A1_2.affected_count
        L12_2 = L12_2 - 1
        A1_2.affected_count = L12_2
        L12_2 = A1_2.affected_count
        if L12_2 == 0 then
          A1_2.update_all_time = false
          return
        end
      end
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L5_2 = L2_2.opp_camp
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroCyberSoldier_epic7_Sp1_Explosion
  L4_2.def = L5_2
  L4_2.external = true
  L6_2 = L2_2
  L5_2 = L2_2.add_effect
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = {}
  A0_2.affected_targets = L5_2
  A0_2.affected_count = 0
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.is_invulnerable
    L10_2 = L10_2(L11_2)
    if not L10_2 then
      L10_2 = L9_2.def
      L10_2 = L10_2.no_retraction
      if not L10_2 then
        L10_2 = L2_1.create
        L11_2 = Defs
        L11_2 = L11_2.buffs
        L11_2 = L11_2.by_id
        L12_2 = L1_1
        L11_2 = L11_2[L12_2]
        L12_2 = L9_2
        L13_2 = L2_2
        L14_2 = 70
        L15_2 = L2_2
        L16_2 = 5
        L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
        L10_2.source_relic = A0_2
        L11_2 = override_method
        L12_2 = L10_2.on_removed
        L13_2 = L5_1
        L11_2 = L11_2(L12_2, L13_2)
        L10_2.on_removed = L11_2
        L12_2 = L9_2
        L11_2 = L9_2.add_buff
        L13_2 = L10_2
        L14_2 = L2_2
        L11_2(L12_2, L13_2, L14_2)
        L11_2 = A0_2.affected_count
        L11_2 = L11_2 + 1
        A0_2.affected_count = L11_2
      end
    end
  end
  A0_2.update_all_time = true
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
  L5_2 = L5_2.HeroCyberSoldier_epic7_Sp1_Explosion
  L3_2(L4_2, L5_2)
end

L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.update
L12_1 = L6_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.update = L10_1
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
