local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = 200
L1_1 = 30
L2_1 = 0.75

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = L2_1
  if L4_2 <= L5_2 and 0 < L4_2 then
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

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L3_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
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
  L5_2 = L5_2.HeroDoublehead_atk_Explosion
  L3_2(L4_2, L5_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  if A0_2 then
    L3_2 = A0_2
    L2_2 = A0_2.is_alive
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.add_effect
      L4_2 = {}
      L5_2 = Defs
      L5_2 = L5_2.effects
      L5_2 = L5_2.by_name
      L5_2 = L5_2.HeroDoublehead_atk_Explosion
      L4_2.def = L5_2
      L2_2(L3_2, L4_2)
      L3_2 = A0_2
      L2_2 = A0_2.get_affected_camp
      L4_2 = A0_2.opp_camp
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = ipairs
      L4_2 = L2_2
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = Engine
        L8_2 = L8_2.calc_distance_linear
        L9_2 = L7_2.position
        L10_2 = A0_2.position
        L8_2 = L8_2(L9_2, L10_2)
        L9_2 = L0_1
        if L8_2 <= L9_2 then
          L10_2 = L7_2
          L9_2 = L7_2.take_damage
          L11_2 = {}
          L11_2.amount = A1_2
          L12_2 = Constants
          L12_2 = L12_2.damage_type
          L12_2 = L12_2.holy
          L11_2.damage_type = L12_2
          L11_2.field = "hp"
          L11_2.source = A0_2
          L9_2 = L9_2(L10_2, L11_2)
          if L9_2 then
            L10_2 = L7_2.mp
            L12_2 = L7_2
            L11_2 = L7_2.set_mp
            L13_2 = L7_2.mp
            L14_2 = L1_1
            L13_2 = L13_2 - L14_2
            L11_2(L12_2, L13_2)
            L11_2 = L7_2.mp
            L11_2 = L11_2 - L10_2
            if L11_2 <= -1 then
              L13_2 = L7_2
              L12_2 = L7_2.add_info_popup
              L14_2 = {}
              L14_2.field = "mp"
              L15_2 = math
              L15_2 = L15_2.modf
              L16_2 = L11_2
              L15_2 = L15_2(L16_2)
              L14_2.str = L15_2
              L12_2(L13_2, L14_2)
            end
          end
        end
      end
    end
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.dmg_timer
  L3_2 = L3_2 + A2_2
  A1_2.dmg_timer = L3_2
  L3_2 = A1_2.dmg_timer
  if 1 <= L3_2 then
    L3_2 = L6_1
    L4_2 = A1_2.caster
    L5_2 = A1_2.power
    L3_2(L4_2, L5_2)
    L3_2 = A1_2.dmg_timer
    L3_2 = L3_2 - 1
    A1_2.dmg_timer = L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = Buff
  L3_2 = L3_2.create
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.buff
  L5_2 = L2_2
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L3_2.dmg_timer = 0
  L5_2 = A0_2
  L4_2 = A0_2.get_arg0
  L4_2 = L4_2(L5_2)
  L3_2.power = L4_2
  L4_2 = override_method
  L5_2 = L3_2.update
  L6_2 = L7_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.update = L4_2
  L5_2 = L2_2
  L4_2 = L2_2.add_buff
  L6_2 = L3_2
  L7_2 = L2_2
  L4_2(L5_2, L6_2, L7_2)
end

L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.apply_start_change
L12_1 = L4_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.apply_start_change = L10_1
L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.preload_resources
L12_1 = L5_1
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
L12_1.on_start = L8_1
L10_1[1] = L11_1
L10_1[2] = L12_1
L9_1.stages = L10_1
