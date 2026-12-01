local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = 250
L1_1 = 0.15
L2_1 = 0.5
L3_1 = 4038

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  if 0 < L4_2 then
    L5_2 = L2_1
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
  end
  return L3_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.add_effect
  L4_2 = {}
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroFrozenHeart_Atk_Explosion
  L4_2.def = L5_2
  L2_2(L3_2, L4_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.relic_reflection_damage_83
  L3_2 = L3_2[1]
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L4_2 = A1_2
      L3_2 = A1_2.add_effect
      L5_2 = {}
      L6_2 = Defs
      L6_2 = L6_2.effects
      L6_2 = L6_2.by_name
      L6_2 = L6_2.Lily_sp2_impact_effect
      L5_2.def = L6_2
      L3_2(L4_2, L5_2)
      L3_2 = ipairs
      L4_2 = A1_2.relic_reflection_damage_83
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
                L9_2 = Buff
                L9_2 = L9_2.create
                L10_2 = Defs
                L10_2 = L10_2.buffs
                L10_2 = L10_2.by_id
                L11_2 = L3_1
                L10_2 = L10_2[L11_2]
                L11_2 = L7_2.target
                L12_2 = A1_2
                L9_2 = L9_2(L10_2, L11_2, L12_2)
                L10_2 = override_method
                L11_2 = L9_2.on_added
                L12_2 = L5_1
                L10_2 = L10_2(L11_2, L12_2)
                L9_2.on_added = L10_2
                L10_2 = L7_2.target
                L11_2 = L10_2
                L10_2 = L10_2.add_buff
                L12_2 = L9_2
                L13_2 = A1_2
                L10_2(L11_2, L12_2, L13_2)
              end
            end
          end
        end
      end
    end
  end
  L3_2 = {}
  A1_2.relic_reflection_damage_83 = L3_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L4_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
    L3_2 = {}
    L2_2.relic_reflection_damage_83 = L3_2
    L3_2 = override_method
    L4_2 = L2_2.do_delay_damage
    L5_2 = L6_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.do_delay_damage = L3_2
  end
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
  L5_2 = L5_2.Lily_sp2_impact_effect
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroFrozenHeart_Atk_Explosion
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Druid_shield
  L3_2(L4_2, L5_2)
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2.shield
  if L2_2 then
    L2_2 = A1_2.shield
    if L2_2 < 0 then
      L2_2 = A1_2.caster
      if L2_2 then
        L4_2 = L2_2
        L3_2 = L2_2.is_alive
        L3_2 = L3_2(L4_2)
        if L3_2 then
          L4_2 = L2_2
          L3_2 = L2_2.get_affected_camp
          L5_2 = L2_2.opp_camp
          L3_2 = L3_2(L4_2, L5_2)
          L4_2 = ipairs
          L5_2 = L3_2
          L4_2, L5_2, L6_2 = L4_2(L5_2)
          for L7_2, L8_2 in L4_2, L5_2, L6_2 do
            L9_2 = Engine
            L9_2 = L9_2.calc_distance_linear
            L10_2 = L8_2.position
            L11_2 = L2_2.position
            L9_2 = L9_2(L10_2, L11_2)
            L10_2 = L0_1
            if L9_2 <= L10_2 then
              L10_2 = L8_2.attribs
              L10_2 = L10_2.HP
              L11_2 = L1_1
              L10_2 = L10_2 * L11_2
              L11_2 = table
              L11_2 = L11_2.insert
              L12_2 = L2_2.relic_reflection_damage_83
              L13_2 = {}
              L13_2.target = L8_2
              L14_2 = {}
              L14_2.amount = L10_2
              L15_2 = Constants
              L15_2 = L15_2.damage_type
              L15_2 = L15_2.holy
              L14_2.damage_type = L15_2
              L14_2.field = "hp"
              L14_2.source = L2_2
              L13_2.dmg_data = L14_2
              L11_2(L12_2, L13_2)
            end
          end
        end
      end
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L10_1(A0_2, A1_2)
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
  L4_2 = assert
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.buff
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2.shield_value = L6_2
  L6_2 = Constants
  L6_2 = L6_2.shield_type
  L6_2 = L6_2.all
  L5_2.shield_type = L6_2
  L5_2.not_need_mod = true
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = L2_2
  L7_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = override_method
  L6_2 = L4_2.on_removed_damage
  L7_2 = L9_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.on_removed_damage = L5_2
  L6_2 = L2_2
  L5_2 = L2_2.add_buff
  L7_2 = L4_2
  L8_2 = L2_2
  L5_2(L6_2, L7_2, L8_2)
end

L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.apply_start_change
L14_1 = L7_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.apply_start_change = L12_1
L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.preload_resources
L14_1 = L8_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.preload_resources = L12_1
L11_1 = relic
L12_1 = {}
L13_1 = {}
L13_1.time = 0.5
L13_1.name = "wait"
L14_1 = {}
L14_1.time = 0
L14_1.name = "activate"
L14_1.on_start = L10_1
L12_1[1] = L13_1
L12_1[2] = L14_1
L11_1.stages = L12_1
