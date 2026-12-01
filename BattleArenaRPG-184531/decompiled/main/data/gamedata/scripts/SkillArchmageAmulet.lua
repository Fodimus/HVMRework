local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = 3

function L1_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A1_2.killed_list
  if L3_2 then
    L3_2 = A1_2.killed_list
    L3_2 = #L3_2
    if 0 < L3_2 then
      L3_2 = A1_2.unit
      L4_2 = common
      L4_2 = L4_2.wraptable
      L5_2 = A1_2.def
      L5_2 = L5_2.skill
      L5_2 = L5_2.buff
      L6_2 = {}
      L7_2 = L3_2.attribs
      L7_2 = L7_2.MAGIC_STRENGTH
      L9_2 = A1_2
      L8_2 = A1_2.get_arg0
      L8_2 = L8_2(L9_2)
      L7_2 = L7_2 * L8_2
      L7_2 = L7_2 * 0.01
      L6_2.MAGIC_STRENGTH = L7_2
      L6_2.time = 999
      L6_2.not_need_mod = true
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = Buff
      L5_2 = L5_2.create
      L6_2 = L4_2
      L7_2 = L3_2
      L8_2 = L3_2
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L6_2 = L4_2.time
      L5_2.timer = L6_2
      L5_2.tick_time = 0
      L6_2 = override_method
      L7_2 = L5_2.is_conflict_invulnerable
      L8_2 = L1_1
      L6_2 = L6_2(L7_2, L8_2)
      L5_2.is_conflict_invulnerable = L6_2
      L6_2 = override_method
      L7_2 = L5_2.is_conflict_invincible
      L8_2 = L1_1
      L6_2 = L6_2(L7_2, L8_2)
      L5_2.is_conflict_invincible = L6_2
      L6_2 = 1
      L7_2 = A1_2.killed_list
      L7_2 = #L7_2
      L8_2 = 1
      for L9_2 = L6_2, L7_2, L8_2 do
        L11_2 = L3_2
        L10_2 = L3_2.add_buff
        L12_2 = L5_2
        L13_2 = L3_2
        L10_2(L11_2, L12_2, L13_2)
      end
      L6_2 = {}
      A1_2.killed_list = L6_2
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.self_camp
  if L4_2 ~= L5_2 then
    L4_2 = A2_2.config
    L4_2 = L4_2.is_summoned
    if not L4_2 then
      L4_2 = A1_2.active_in_battle
      if L4_2 then
        L4_2 = A1_2.dead_units_count
        L5_2 = L0_1
        if L4_2 < L5_2 then
          L5_2 = L3_2
          L4_2 = L3_2.is_alive
          L4_2 = L4_2(L5_2)
          if L4_2 then
            L4_2 = A1_2.dead_units_count
            L4_2 = L4_2 + 1
            A1_2.dead_units_count = L4_2
            L4_2 = table
            L4_2 = L4_2.insert
            L5_2 = A1_2.killed_list
            L6_2 = true
            L4_2(L5_2, L6_2)
          end
        end
      end
      L4_2 = A1_2.active_in_battle
      if not L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.activate
        L4_2(L5_2)
        L4_2 = A1_2.active_in_battle
        if L4_2 then
          A1_2.dead_units_count = 1
          L4_2 = {}
          A1_2.killed_list = L4_2
        end
      end
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = common
  L3_2 = L3_2.wraptable
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.buff
  L5_2 = {}
  L6_2 = L2_2.attribs
  L6_2 = L6_2.MAGIC_STRENGTH
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2 = L6_2 * L7_2
  L6_2 = L6_2 * 0.01
  L5_2.MAGIC_STRENGTH = L6_2
  L5_2.time = 999
  L5_2.not_need_mod = true
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = L2_2
  L7_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L3_2.time
  L4_2.timer = L5_2
  L4_2.tick_time = 0
  L6_2 = L2_2
  L5_2 = L2_2.add_effect
  L7_2 = {}
  L8_2 = Defs
  L8_2 = L8_2.effects
  L8_2 = L8_2.by_name
  L8_2 = L8_2.HeroCyberSoldier_Sp3_Charge
  L7_2.def = L8_2
  L7_2.external = true
  L5_2(L6_2, L7_2)
  L5_2 = override_method
  L6_2 = L4_2.is_conflict_invulnerable
  L7_2 = L1_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.is_conflict_invulnerable = L5_2
  L5_2 = override_method
  L6_2 = L4_2.is_conflict_invincible
  L7_2 = L1_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.is_conflict_invincible = L5_2
  L6_2 = L2_2
  L5_2 = L2_2.add_buff
  L7_2 = L4_2
  L8_2 = L2_2
  L5_2(L6_2, L7_2, L8_2)
end

function L5_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroCyberSoldier_Sp3_Charge
  L3_2(L4_2, L5_2)
end

L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.preload_resources
L9_1 = L5_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.preload_resources = L7_1
L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.on_unit_die
L9_1 = L3_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.on_unit_die = L7_1
L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.update
L9_1 = L2_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.update = L7_1
L6_1 = relic
L6_1.update_all_time = true
L6_1 = relic
L6_1.dead_units_count = 0
L6_1 = relic
L7_1 = {}
L8_1 = {}
L8_1.time = 0.5
L8_1.name = "wait"
L9_1 = {}
L9_1.time = 0
L9_1.name = "activate"
L9_1.on_start = L4_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.stages = L7_1
