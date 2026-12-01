-- Partial decompilation of the published client. See the omissions in this file.
-- Verified full bytecode listing: ../../../../../decompiled/disassembly/main/data/gamedata/scripts/SkillEnchantedWatch.lua.disasm

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.def
  L2_2 = L2_2.skill
  L2_2 = L2_2.script_args
  L3_2 = A0_2.unit
  L4_2 = ipairs
  L5_2 = A0_2.triggered_units_list
  if not L5_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = {}
    L10_2 = Constants
    L10_2 = L10_2.damage_type
    L10_2 = L10_2.holy
    L9_2.damage_type = L10_2
    L9_2.field = "hp"
    L9_2.source = L3_2
    L10_2 = L8_2.attribs
    L10_2 = L10_2.HP
    L11_2 = L2_2[2]
    L10_2 = L10_2 * L11_2
    L10_2 = L10_2 * 0.01
    L9_2.amount = L10_2
    L11_2 = A0_2
    L10_2 = A0_2.do_damage
    L12_2 = L8_2
    L13_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    if L10_2 then
      L11_2 = L8_2
      L10_2 = L8_2.is_alive
      L10_2 = L10_2(L11_2)
      if L10_2 and not A1_2 then
        L10_2 = common
        L10_2 = L10_2.wraptable
        L11_2 = assert
        L12_2 = Defs
        L12_2 = L12_2.buffs
        L12_2 = L12_2.by_id
        L13_2 = L2_2[4]
        L12_2 = L12_2[L13_2]
        L11_2 = L11_2(L12_2)
        L12_2 = {}
        L13_2 = L2_2[1]
        L12_2.time = L13_2
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = Buff
        L11_2 = L11_2.create
        L12_2 = L10_2
        L13_2 = L8_2
        L14_2 = L3_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L13_2 = A0_2
        L12_2 = A0_2.apply_buff
        L14_2 = L8_2
        L15_2 = L11_2
        L12_2(L13_2, L14_2, L15_2)
      end
    end
  end
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = assert
  L6_2 = Defs
  L6_2 = L6_2.buffs
  L6_2 = L6_2.by_id
  L7_2 = L2_2[5]
  L6_2 = L6_2[L7_2]
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = L2_2[3]
  L6_2.time = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = Buff
  L5_2 = L5_2.create
  L6_2 = L4_2
  L7_2 = L3_2
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.apply_buff
  L8_2 = L3_2
  L9_2 = L5_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = {}
  A0_2.triggered_units_list = L6_2
end

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.target_affected
  if L1_2 then
    L2_2 = ipairs
    L3_2 = L1_2
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = ipairs
      L8_2 = L6_2.SkillEnchantedWatch_valid
      if not L8_2 then
        L8_2 = {}
      end
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        if L11_2 == A0_2 then
          L12_2 = table
          L12_2 = L12_2.remove
          L13_2 = L6_2.SkillEnchantedWatch_valid
          L14_2 = L10_2
          L12_2(L13_2, L14_2)
          break
        end
      end
      L7_2 = L6_2.SkillEnchantedWatch_valid
      L7_2 = #L7_2
      if L7_2 == 0 then
        L6_2.SkillEnchantedWatch_valid = nil
      end
    end
    A0_2.target_affected = nil
  end
  A0_2.disabled = true
  L2_2 = {}
  A0_2.triggered_units_list = L2_2
end

function L2_1(A0_2, A1_2, A2_2)
  -- The decompiler could not reconstruct this function. Refer to the full listing above.
  -- Original prototype main/f2, listing line 303, source lines 59-91.
  error("Unrecovered function: L2_1 (unluac line 131)", 2)
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = relic
  L3_2 = L3_2.triggered_units_list
  if L3_2 then
    L3_2 = relic
    L3_2 = L3_2.triggered_units_list
    L3_2 = L3_2[1]
    if L3_2 then
      L3_2 = A1_2.battle
      L4_2 = L3_2
      L3_2 = L3_2.is_finished
      L3_2 = L3_2(L4_2)
      if not L3_2 then
        L3_2 = L0_1
        L4_2 = relic
        L5_2 = false
        L3_2(L4_2, L5_2)
      end
    end
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  if A2_2 then
    L3_2 = L1_1
    L4_2 = A1_2
    L3_2(L4_2)
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.disabled
  if L2_2 then
    return
  end
  L2_2 = A1_2.unit
  L3_2 = A1_2.relic_setup
  if not L3_2 then
    L3_2 = {}
    A1_2.target_affected = L3_2
    A1_2.relic_setup = true
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L5_2 = L2_2.opp_camp
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.def
    L9_2 = L9_2.unit_type
    L10_2 = Constants
    L10_2 = L10_2.unit_type
    L10_2 = L10_2.hero
    if L9_2 == L10_2 then
      L9_2 = L8_2.config
      L9_2 = L9_2.is_summoned
      if not L9_2 then
        L9_2 = L8_2.config
        L9_2 = L9_2.is_boss
        if not L9_2 then
          L9_2 = L8_2.config
          L9_2 = L9_2.relic_untargetable
          if not L9_2 then
            L9_2 = override_method
            L10_2 = L8_2.is_ult_interrupted
            L11_2 = L2_1
            L9_2 = L9_2(L10_2, L11_2)
            L8_2.is_ult_interrupted = L9_2
            L9_2 = L8_2.SkillEnchantedWatch_valid
            if not L9_2 then
              L9_2 = {}
              L8_2.SkillEnchantedWatch_valid = L9_2
            end
            L9_2 = table
            L9_2 = L9_2.insert
            L10_2 = L8_2.SkillEnchantedWatch_valid
            L11_2 = A1_2
            L9_2(L10_2, L11_2)
            L9_2 = table
            L9_2 = L9_2.insert
            L10_2 = A1_2.target_affected
            L11_2 = L8_2
            L9_2(L10_2, L11_2)
          end
        end
      end
    end
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.trigger_timer
  if L3_2 then
    L3_2 = A1_2.trigger_timer
    L3_2 = L3_2 - A2_2
    A1_2.trigger_timer = L3_2
    L3_2 = A1_2.trigger_timer
    if L3_2 <= 0 then
      A1_2.trigger_timer = nil
    end
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = L1_1
  L4_2 = A1_2
  L3_2(L4_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.update_all_time = true
  L2_2 = A1_2.def
  L2_2 = L2_2.skill
  L2_2 = L2_2.script_args
  L2_2 = L2_2[6]
  if not L2_2 then
    L2_2 = 25
  end
  L2_2 = L2_2 * 0.1
  A1_2.trigger_interval = L2_2
  L2_2 = {}
  A1_2.triggered_units_list = L2_2
  A1_2.trigger_counter = 0
  L3_2 = A1_2
  L2_2 = A1_2.get_arg0
  L2_2 = L2_2(L3_2)
  A1_2.max_trigger_count = L2_2
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.do_delay_damage
    L5_2 = L3_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.do_delay_damage = L3_2
  end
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
  L5_2 = L5_2.stun
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroBladesKing_ult
  L3_2(L4_2, L5_2)
end

L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.preload_resources
L13_1 = L9_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.preload_resources = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.apply_start_change
L13_1 = L8_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.apply_start_change = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.deactivate
L13_1 = L4_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.deactivate = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.reset
L13_1 = L5_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.reset = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.update
L13_1 = L6_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.update = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.on_die
L13_1 = L7_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.on_die = L11_1
L10_1 = relic
L11_1 = {}
L12_1 = {}
L12_1.time = 0.5
L12_1.name = "wait"
L13_1 = {}
L13_1.time = 0
L13_1.name = "activate"
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.stages = L11_1
