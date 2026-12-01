local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroValkyrie_atk4
  if L3_2 then
    L4_2 = A1_2.atk4_casting
    if L4_2 then
      L4_2 = L3_2.unit
      L5_2 = L3_2.def
      L6_2 = A1_2.direction
      L7_2 = A1_2.position
      L8_2 = {}
      L9_2 = L7_2[1]
      L10_2 = L5_2.x_shift
      L10_2 = L10_2 * L6_2
      L9_2 = L9_2 + L10_2
      L10_2 = L7_2[2]
      L8_2[1] = L9_2
      L8_2[2] = L10_2
      L9_2 = L4_2.battle
      L10_2 = L9_2
      L9_2 = L9_2.foreach_alive_unit
      L12_2 = L3_2
      L11_2 = L3_2.affected_camp
      L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L11_2(L12_2)
      L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      for L12_2 in L9_2, L10_2, L11_2 do
        L13_2 = L4_2.skillatk4_affected_units
        L14_2 = L13_2[L12_2]
        if not L14_2 then
          L14_2 = Engine
          L14_2 = L14_2.vec_sub
          L15_2 = L12_2.position
          L16_2 = L8_2
          L14_2 = L14_2(L15_2, L16_2)
          L15_2 = L14_2[1]
          L15_2 = L15_2 * L6_2
          L14_2[1] = L15_2
          L15_2 = L3_2.test_point_in_shape
          L16_2 = L14_2
          L15_2 = L15_2(L16_2)
          if L15_2 then
            L13_2[L12_2] = true
            L16_2 = L3_2
            L15_2 = L3_2.take_effect_on
            L17_2 = L12_2
            L18_2 = A1_2
            L15_2(L16_2, L17_2, L18_2)
          end
        end
      end
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.attack_count
  if L3_2 == nil then
    A1_2.attack_count = 1
  else
    L3_2 = A1_2.attack_count
    L3_2 = L3_2 + 1
    A1_2.attack_count = L3_2
  end
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroValkyrie_atk4
  L4_2 = A1_2.attack_count
  L4_2 = L4_2 % 10
  if L4_2 == 0 and L3_2 then
    L4_2 = L3_2.def
    L5_2 = A1_2.attack_count
    L6_2 = L3_2.level
    L5_2 = L5_2 * L6_2
    L6_2 = L3_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    L5_2 = L5_2 * L6_2
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L4_2
    L8_2 = {}
    L8_2.base_value = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.def = L6_2
    L3_2.cd_remaining = 0.1
    A1_2.attack_count = nil
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  return L4_2(L5_2, L6_2)
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.atk4_casting = nil
  A1_2.attack_count = nil
  L2_2 = {}
  L3_2 = 0
  L4_2 = 0
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A1_2.walk_velocity = L2_2
  L2_2 = {}
  A1_2.skillatk4_affected_units = L2_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  A1_2.impact_counter = 0
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.impact_counter
  L3_2 = L3_2 + 1
  A1_2.impact_counter = L3_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.impact_counter
  if 0 < L2_2 then
    L2_2 = A1_2.unit
    L3_2 = 229
    L4_2 = Defs
    L4_2 = L4_2.buffs
    L4_2 = L4_2.by_id
    L4_2 = L4_2[L3_2]
    L5_2 = A1_2.buff_def
    A1_2.buff_def = L4_2
    L6_2 = L2_2.battle
    L7_2 = L6_2
    L6_2 = L6_2.foreach_alive_unit
    L8_2 = L2_2.self_camp
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
    for L9_2 in L6_2, L7_2, L8_2 do
      L11_2 = L9_2
      L10_2 = L9_2.add_buff
      L13_2 = A1_2
      L12_2 = A1_2.create_buff
      L14_2 = L9_2
      L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
      L10_2(L11_2, L12_2, L13_2, L14_2)
    end
    L6_2 = 90
    L8_2 = L2_2
    L7_2 = L2_2.set_mp
    L9_2 = A1_2.unit
    L9_2 = L9_2.mp
    L10_2 = A1_2.unit
    L10_2 = L10_2.battle
    L10_2 = L10_2.mp_bonus
    L10_2 = L6_2 * L10_2
    L9_2 = L9_2 + L10_2
    L7_2(L8_2, L9_2)
    A1_2.buff_def = L5_2
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.impact_counter
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[2]
  L3_2 = L3_2 * L4_2
  L4_2 = A1_2.impact_counter
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[2]
  L4_2 = L4_2 * L5_2
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.def
  L7_2 = common
  L7_2 = L7_2.wraptable
  L8_2 = L6_2
  L9_2 = {}
  L9_2.HASTEV = L3_2
  L9_2.MAGIC_SPEEDER = L4_2
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.def = L7_2
  return L5_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  A1_2.gs_cd = 20
  L2_2 = A1_2.gs_cd
  L2_2 = 5 / L2_2
  if L2_2 < 0.1 then
    L2_2 = 0.1
  end
  L3_2 = L2_2 - 0.1
  L3_2 = L3_2 * 0.2
  L3_2 = 0.2 + L3_2
  return L3_2
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  A1_2.atk4_casting = true
  L3_2 = A1_2.unit
  L4_2 = A1_2.def
  L5_2 = {}
  L3_2.skillatk4_affected_units = L5_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = 223
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  L5_2 = Buff
  L5_2 = L5_2.create
  L6_2 = L4_2
  L7_2 = L2_2
  L8_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L2_2
  L6_2 = L2_2.add_buff
  L8_2 = L5_2
  L9_2 = L2_2
  L6_2(L7_2, L8_2, L9_2)
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2.atk4_casting = nil
  L3_2 = {}
  L4_2 = 0
  L5_2 = 0
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.walk_velocity = L3_2
  L3_2 = {}
  L2_2.skillatk4_affected_units = L3_2
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.unit
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L6_2 = L4_2
    L7_2 = L5_2
    return L6_2, L7_2
  end
  L6_2 = L3_2.atk4_casting
  if L6_2 then
    L6_2 = false
    L7_2 = "atk4_casting"
    return L6_2, L7_2
  end
  L6_2 = true
  return L6_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  A1_2.gs_cd = 30
  L2_2 = A1_2.gs_cd
  L2_2 = 5 / L2_2
  if L2_2 < 0.1 then
    L2_2 = 0.1
  end
  L3_2 = L2_2 - 0.1
  L3_2 = L3_2 * 0.2
  L3_2 = 0.2 + L3_2
  return L3_2
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.manually_casting
  if L2_2 then
    L2_2 = A1_2.attack_counter
    if L2_2 == 7 then
      L2_2 = A1_2.unit
      L2_2 = L2_2.battle
      L3_2 = L2_2
      L2_2 = L2_2.unfreeze
      L2_2(L3_2)
      L2_2 = A1_2.unit
      L2_2.manually_casting = false
    end
  end
  L2_2 = A1_2.attack_counter
  L2_2 = L2_2 + 1
  A1_2.attack_counter = L2_2
  L2_2 = A1_2.def
  L2_2 = L2_2.target_type
  L3_2 = Constants
  L3_2 = L3_2.skill_target_type
  L3_2 = L3_2.random
  if L2_2 ~= L3_2 then
    L2_2 = A1_2.target
    if L2_2 ~= nil then
      L2_2 = A1_2.target
      L3_2 = L2_2
      L2_2 = L2_2.is_alive
      L2_2 = L2_2(L3_2)
      if L2_2 then
        goto lbl_38
      end
    end
  end
  L2_2 = A1_2.attack_counter
  if L2_2 == 1 then
    L3_2 = A1_2
    L2_2 = A1_2.select_target
    L4_2 = nil
    L2_2(L3_2, L4_2)
  end
  ::lbl_38::
  L2_2 = A1_2.target
  if not L2_2 then
    return
  end
  L2_2 = A1_2.def
  L3_2 = A1_2.unit
  L4_2 = L2_2.track_type
  L5_2 = Constants
  L5_2 = L5_2.skill_track_type
  L5_2 = L5_2.projectile
  if L4_2 == L5_2 then
    L6_2 = A1_2
    L5_2 = A1_2.create_projectile
    L5_2 = L5_2(L6_2)
    L6_2 = L3_2.battle
    L7_2 = L6_2
    L6_2 = L6_2.add_projectile
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  else
    L5_2 = Constants
    L5_2 = L5_2.skill_track_type
    L5_2 = L5_2.chain
    if L4_2 == L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.create_chain
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L6_2 = A1_2.unit
        L6_2 = L6_2.battle
        L7_2 = L6_2
        L6_2 = L6_2.add_chain
        L8_2 = L5_2
        L6_2(L7_2, L8_2)
        L7_2 = L5_2
        L6_2 = L5_2.start
        L6_2(L7_2)
      end
    else
      L5_2 = Constants
      L5_2 = L5_2.skill_track_type
      L5_2 = L5_2.basic
      if L4_2 == L5_2 then
        L6_2 = A1_2
        L5_2 = A1_2.take_effect_at
        L7_2 = A1_2.target
        L7_2 = L7_2.position
        L5_2(L6_2, L7_2)
      end
    end
  end
  L6_2 = L3_2
  L5_2 = L3_2.set_mp
  L7_2 = L3_2.mp
  L8_2 = L2_2.gain_mp
  L9_2 = L3_2.battle
  L9_2 = L9_2.mp_bonus
  L8_2 = L8_2 * L9_2
  L7_2 = L7_2 + L8_2
  L5_2(L6_2, L7_2)
  L5_2 = L2_2.move_forward
  if L5_2 then
    L5_2 = L2_2.move_forward
    if L5_2 ~= 0 then
      L5_2 = L3_2.position
      L6_2 = L3_2.position
      L6_2 = L6_2[1]
      L7_2 = L2_2.move_forward
      L8_2 = L3_2.direction
      L7_2 = L7_2 * L8_2
      L6_2 = L6_2 + L7_2
      L5_2[1] = L6_2
    end
  end
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.def
  L3_2 = A1_2.attack_counter
  L5_2 = A1_2
  L4_2 = A1_2.on_attack_frame_select_target
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = A1_2.manual_target
  if not L4_2 then
    L4_2 = A1_2.target
  end
  if 2 <= L3_2 and L3_2 <= 5 then
    L5_2 = A1_2.unit
    L5_2 = L5_2.target1
    if L5_2 == L4_2 then
      L5_2 = common
      L5_2 = L5_2.wraptable
      L6_2 = L2_2
      L7_2 = {}
      L7_2.aoe_radius = 351
      L7_2.knock_up = 0.2
      L7_2.knock_back = 1
      L7_2.no_dodge = true
      L5_2 = L5_2(L6_2, L7_2)
      A1_2.def = L5_2
      L5_2 = L13_1
      L6_2 = A0_2
      L7_2 = A1_2
      L5_2(L6_2, L7_2)
      A1_2.def = L2_2
  end
  elseif L3_2 == 0 then
    L6_2 = A1_2
    L5_2 = A1_2.reset_unit_manually_casting
    L5_2(L6_2)
    L5_2 = A1_2.unit
    L6_2 = L4_2
    L8_2 = L6_2
    L7_2 = L6_2.is_stable
    L7_2 = L7_2(L8_2)
    if not L7_2 then
      L7_2 = {}
      L8_2 = L5_2.position
      L8_2 = L8_2[1]
      L9_2 = L5_2.direction
      L9_2 = L9_2 * 140
      L8_2 = L8_2 + L9_2
      L9_2 = L5_2.position
      L9_2 = L9_2[2]
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L6_2.position = L7_2
    end
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L2_2
    L9_2 = {}
    L9_2.aoe_radius = 351
    L9_2.knock_up = 0.15
    L9_2.knock_back = 20
    L9_2.no_dodge = true
    L7_2 = L7_2(L8_2, L9_2)
    A1_2.def = L7_2
    L7_2 = A1_2.unit
    L7_2.target1 = L4_2
    L7_2 = L13_1
    L8_2 = A0_2
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
    A1_2.def = L2_2
    L7_2 = 237
    L8_2 = Defs
    L8_2 = L8_2.buffs
    L8_2 = L8_2.by_id
    L8_2 = L8_2[L7_2]
    L9_2 = Buff
    L9_2 = L9_2.create
    L10_2 = L8_2
    L11_2 = L5_2
    L12_2 = L5_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L11_2 = L5_2
    L10_2 = L5_2.add_buff
    L12_2 = L9_2
    L13_2 = L5_2
    L10_2(L11_2, L12_2, L13_2)
  else
    if L3_2 == 6 then
      L5_2 = A1_2.unit
      L5_2 = L5_2.target1
      if L5_2 == L4_2 then
        L5_2 = common
        L5_2 = L5_2.wraptable
        L6_2 = L2_2
        L7_2 = {}
        L7_2.aoe_radius = 351
        L7_2.knock_up = 0.2
        L7_2.knock_back = 1
        L7_2.no_dodge = true
        L5_2 = L5_2(L6_2, L7_2)
        A1_2.def = L5_2
        L5_2 = L13_1
        L6_2 = A0_2
        L7_2 = A1_2
        L5_2(L6_2, L7_2)
        A1_2.def = L2_2
    end
    else
      if L3_2 == 7 then
        L5_2 = A1_2.unit
        L5_2 = L5_2.target1
        if L5_2 == L4_2 then
          L5_2 = common
          L5_2 = L5_2.wraptable
          L6_2 = L2_2
          L7_2 = {}
          L7_2.aoe_radius = 351
          L7_2.knock_up = 0.3
          L7_2.knock_back = 100
          L8_2 = L2_2.script_args
          L8_2 = L8_2[3]
          if not L8_2 then
            L8_2 = 2.5
          end
          L7_2.plus_mul = L8_2
          L7_2.no_dodge = true
          L5_2 = L5_2(L6_2, L7_2)
          A1_2.def = L5_2
          L5_2 = L13_1
          L6_2 = A0_2
          L7_2 = A1_2
          L5_2(L6_2, L7_2)
          A1_2.def = L2_2
          L5_2 = A1_2.unit
          L6_2 = L5_2.target1
          if L6_2 then
            L6_2 = L5_2.target1
            L7_2 = L6_2
            L6_2 = L6_2.is_alive
            L6_2 = L6_2(L7_2)
            if not L6_2 then
              L6_2 = 231
              L7_2 = Defs
              L7_2 = L7_2.buffs
              L7_2 = L7_2.by_id
              L7_2 = L7_2[L6_2]
              L8_2 = A1_2.buff_def
              A1_2.buff_def = L7_2
              L10_2 = L5_2
              L9_2 = L5_2.add_buff
              L12_2 = A1_2
              L11_2 = A1_2.create_buff
              L13_2 = L5_2
              L14_2 = true
              L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2, L13_2, L14_2)
              L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
              L9_2 = 90
              L11_2 = L5_2
              L10_2 = L5_2.set_mp
              L12_2 = A1_2.unit
              L12_2 = L12_2.mp
              L13_2 = A1_2.unit
              L13_2 = L13_2.battle
              L13_2 = L13_2.mp_bonus
              L13_2 = L9_2 * L13_2
              L12_2 = L12_2 + L13_2
              L10_2(L11_2, L12_2)
              A1_2.buff_def = L8_2
            end
          end
          L6_2 = L5_2.skills
          L6_2 = L6_2.HeroValkyrie_atk2
          if L6_2 then
            L6_2.cd_remaining = 0.01
          end
          L7_2 = L5_2.battle
          L7_2 = L7_2.delegate
          if L7_2 then
            L7_2 = L5_2.battle
            L7_2 = L7_2.delegate
            L8_2 = L7_2
            L7_2 = L7_2.shake_camera_y
            L9_2 = 3
            L10_2 = 0.1
            L11_2 = 5
            L7_2(L8_2, L9_2, L10_2, L11_2)
          end
      end
      elseif L3_2 == 1 then
        L5_2 = A1_2.unit
        L5_2 = L5_2.target1
        if L5_2 == L4_2 then
          L5_2 = common
          L5_2 = L5_2.wraptable
          L6_2 = L2_2
          L7_2 = {}
          L7_2.aoe_radius = 351
          L7_2.knock_up = 0.2
          L7_2.knock_back = 1
          L7_2.no_dodge = true
          L5_2 = L5_2(L6_2, L7_2)
          A1_2.def = L5_2
          L5_2 = L13_1
          L6_2 = A0_2
          L7_2 = A1_2
          L5_2(L6_2, L7_2)
          A1_2.def = L2_2
        end
      end
    end
  end
end

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if A3_2 then
    L4_2 = A1_2.def
    L4_2 = L4_2.script_args
    L4_2 = L4_2[2]
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L5_2.def
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L6_2
    L9_2 = {}
    L9_2.PHYSICAL_DAMAGE = L4_2
    L7_2 = L7_2(L8_2, L9_2)
    L5_2.def = L7_2
    return L5_2
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    return L4_2(L5_2, L6_2)
  end
end

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  if A2_2 then
    L5_2 = A2_2
    L4_2 = A2_2.unfreeze_ui
    L4_2(L5_2)
  end
end

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = 50
  L3_2 = 20 * L2_2
  return L3_2
end

function L18_1()
  local L0_2, L1_2
  L0_2 = 7
  return L0_2
end

L19_1 = hero
L20_1 = {}
L19_1.skillatk4_affected_units = L20_1
L19_1 = hero
L20_1 = override_method
L21_1 = hero
L21_1 = L21_1.update
L22_1 = L0_1
L20_1 = L20_1(L21_1, L22_1)
L19_1.update = L20_1
L19_1 = hero
L20_1 = override_method
L21_1 = hero
L21_1 = L21_1.reset
L22_1 = L2_1
L20_1 = L20_1(L21_1, L22_1)
L19_1.reset = L20_1
L19_1 = hero
L20_1 = override_method
L21_1 = hero
L21_1 = L21_1.take_damage
L22_1 = L1_1
L20_1 = L20_1(L21_1, L22_1)
L19_1.take_damage = L20_1
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroValkyrie_ult
if L19_1 then
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_buff
  L22_1 = 231
  L20_1(L21_1, L22_1)
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_buff
  L22_1 = 237
  L20_1(L21_1, L22_1)
  L20_1 = override_method
  L21_1 = L19_1.on_attack_frame
  L22_1 = L14_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.on_attack_frame = L20_1
  L20_1 = override_method
  L21_1 = L19_1.start
  L22_1 = L16_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.start = L20_1
  L20_1 = override_method
  L21_1 = L19_1.create_buff
  L22_1 = L15_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.create_buff = L20_1
  L20_1 = override_method
  L21_1 = L19_1.gs_by_knock
  L22_1 = L17_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.gs_by_knock = L20_1
  L20_1 = override_method
  L21_1 = L19_1.calc_events_multiplier
  L22_1 = L18_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.calc_events_multiplier = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroValkyrie_atk2
if L20_1 then
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_buff
  L23_1 = 229
  L21_1(L22_1, L23_1)
  L21_1 = override_method
  L22_1 = L20_1.start
  L23_1 = L3_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.start = L21_1
  L21_1 = override_method
  L22_1 = L20_1.create_buff
  L23_1 = L6_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.create_buff = L21_1
  L21_1 = override_method
  L22_1 = L20_1.take_effect_on
  L23_1 = L4_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_on = L21_1
  L21_1 = override_method
  L22_1 = L20_1.finish
  L23_1 = L5_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.finish = L21_1
  L21_1 = override_method
  L22_1 = L20_1.calc_skill_portion
  L23_1 = L7_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.calc_skill_portion = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroValkyrie_atk4
if L21_1 then
  L23_1 = L21_1
  L22_1 = L21_1.register_additional_buff
  L24_1 = 223
  L22_1(L23_1, L24_1)
  L22_1 = L21_1.def
  L22_1.no_speeder = true
  L22_1 = override_method
  L23_1 = L21_1.start
  L24_1 = L8_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.start = L22_1
  L22_1 = override_method
  L23_1 = L21_1.do_attack
  L24_1 = L9_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.do_attack = L22_1
  L22_1 = override_method
  L23_1 = L21_1.finish
  L24_1 = L10_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.finish = L22_1
  L22_1 = override_method
  L23_1 = L21_1.can_cast_with_target
  L24_1 = L11_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.can_cast_with_target = L22_1
  L22_1 = override_method
  L23_1 = L21_1.calc_skill_portion
  L24_1 = L12_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.calc_skill_portion = L22_1
end
