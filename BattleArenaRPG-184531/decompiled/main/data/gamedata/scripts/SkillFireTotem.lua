local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = 3
L1_1 = require
L2_1 = "model.battle.buffs.fear"
L1_1 = L1_1(L2_1)

function L2_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L9_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = relic
  L5_2 = L5_2.active_in_battle
  if not L5_2 then
    L5_2 = A1_2.manually_casting
    if L5_2 then
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.cast_manual_skill
    L5_2 = L2_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.cast_manual_skill = L3_2
  end
end

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = L1_2
  L2_2 = L1_2.get_affected_camp
  L4_2 = L1_2.opp_camp
  L5_2 = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = nil
  L4_2 = nil
  L5_2 = ipairs
  L6_2 = L2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = Engine
    L10_2 = L10_2.calc_distance_sq
    L11_2 = L9_2.position
    L12_2 = L1_2.position
    L10_2 = L10_2(L11_2, L12_2)
    L10_2 = L10_2 ^ 0.5
    if not L4_2 or L4_2 > L10_2 then
      L3_2 = L9_2
      L4_2 = L10_2
    end
  end
  if L3_2 then
    L5_2 = {}
    L7_2 = A0_2
    L6_2 = A0_2.get_arg0
    L6_2 = L6_2(L7_2)
    L5_2.amount = L6_2
    L6_2 = Constants
    L6_2 = L6_2.damage_type
    L6_2 = L6_2.holy
    L5_2.damage_type = L6_2
    L5_2.field = "hp"
    L5_2.source = L1_2
    L7_2 = A0_2
    L6_2 = A0_2.do_damage
    L8_2 = L3_2
    L9_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 then
      L8_2 = L3_2
      L7_2 = L3_2.is_alive
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L7_2 = A0_2.def
        L7_2 = L7_2.skill
        L7_2 = L7_2.buff
        if L7_2 then
          L7_2 = A0_2.def
          L7_2 = L7_2.skill
          L7_2 = L7_2.buff
          L7_2 = L7_2.id
          if L7_2 then
            goto lbl_64
          end
        end
        L7_2 = 4245
        ::lbl_64::
        L8_2 = common
        L8_2 = L8_2.wraptable
        L9_2 = Defs
        L9_2 = L9_2.buffs
        L9_2 = L9_2.by_id
        L9_2 = L9_2[L7_2]
        L10_2 = {}
        L11_2 = A0_2.def
        L11_2 = L11_2.skill
        L11_2 = L11_2.script_args
        L11_2 = L11_2[3]
        L10_2.time = L11_2
        L8_2 = L8_2(L9_2, L10_2)
        L9_2 = L1_1.create
        L10_2 = L8_2
        L11_2 = L3_2
        L12_2 = L1_2
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        L11_2 = L3_2
        L10_2 = L3_2.add_buff
        L12_2 = L9_2
        L13_2 = L1_2
        L10_2(L11_2, L12_2, L13_2)
      end
    end
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.aura_time
  if L3_2 then
    L3_2 = A1_2.aura_time
    L3_2 = L3_2 - A2_2
    A1_2.aura_time = L3_2
    L3_2 = A1_2.aura_time
    if L3_2 <= 0 then
      A1_2.aura_time = nil
      L3_2 = A1_2.firetotem_effect
      if L3_2 then
        L3_2 = A1_2.firetotem_effect
        L4_2 = L3_2
        L3_2 = L3_2.destroy
        L3_2(L4_2)
        A1_2.firetotem_effect = nil
      end
    end
    L3_2 = A1_2.tick_time
    if L3_2 then
      L3_2 = A1_2.tick_time
      L3_2 = L3_2 + A2_2
      A1_2.tick_time = L3_2
      L3_2 = A1_2.tick_time
      L4_2 = L0_1
      if L3_2 >= L4_2 then
        L3_2 = A1_2.tick_time
        L4_2 = L0_1
        L3_2 = L3_2 - L4_2
        A1_2.tick_time = L3_2
        L3_2 = L4_1
        L4_2 = A1_2
        L3_2(L4_2)
      end
    end
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.update_all_time = true
  L2_2 = A0_2.def
  L2_2 = L2_2.skill
  L2_2 = L2_2.script_args
  L2_2 = L2_2[2]
  L0_1 = L2_2
  L2_2 = A0_2.def
  L2_2 = L2_2.skill
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  A0_2.aura_time = L2_2
  A0_2.tick_time = 0
  L2_2 = A0_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.add_effect
  L4_2 = {}
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroFast_sp1_aura
  L4_2.def = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.firetotem_effect = L2_2
  L2_2 = L4_1
  L3_2 = A0_2
  L2_2(L3_2)
end

function L7_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroFast_sp1_aura
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroJackVlad_sp3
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
L10_1 = L10_1.apply_start_change
L11_1 = L3_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.apply_start_change = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.update
L11_1 = L5_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.update = L9_1
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "activate"
L11_1.on_start = L6_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
