local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  if L3_2 then
    L3_2 = A1_2.unit
    if L3_2 == A2_2 then
      L3_2 = ipairs
      L4_2 = A1_2.unit
      L4_2 = L4_2.buff_list
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = L7_2.def
        L8_2 = L8_2.HEALTH_SUPPLY
        if L8_2 then
          L8_2 = L7_2.def
          L8_2 = L8_2.HEALTH_SUPPLY
          if L8_2 <= 0 then
            L8_2 = L7_2.caster
            if L8_2 then
              A2_2 = L7_2.caster
              break
            end
          end
        end
      end
    end
  end
  A1_2.effect_target = A2_2
  A1_2.cast_after_death = true
  L4_2 = A1_2
  L3_2 = A1_2.activate
  L3_2(L4_2)
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.effect_target
  if L2_2 then
    L2_2 = A0_2.effect_target
    L3_2 = L2_2
    L2_2 = L2_2.is_alive
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_10
    end
  end
  do return end
  ::lbl_10::
  L2_2 = {}
  L3_2 = Defs
  L3_2 = L3_2.effects
  L3_2 = L3_2.by_name
  L3_2 = L3_2.Lightning_sp1_effect
  L2_2.def = L3_2
  L2_2.external = true
  L3_2 = A0_2.effect_target
  L4_2 = L3_2
  L3_2 = L3_2.add_effect
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = {}
  L4_2 = Constants
  L4_2 = L4_2.damage_type
  L4_2 = L4_2.magic
  L3_2.damage_type = L4_2
  L3_2.field = "hp"
  L4_2 = A0_2.unit
  L3_2.source = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.get_arg0
  L4_2 = L4_2(L5_2)
  L3_2.amount = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.do_damage
  L6_2 = A0_2.effect_target
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L2_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.Lightning_sp1_effect
  L3_2(L4_2, L5_2)
end

L3_1 = relic
L4_1 = override_method
L5_1 = relic
L5_1 = L5_1.preload_resources
L6_1 = L2_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.preload_resources = L4_1
L3_1 = relic
L4_1 = override_method
L5_1 = relic
L5_1 = L5_1.on_die
L6_1 = L0_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.on_die = L4_1
L3_1 = relic
L4_1 = {}
L5_1 = {}
L5_1.time = 0.5
L5_1.name = "wait"
L6_1 = {}
L6_1.time = 0
L6_1.name = "activate"
L6_1.on_start = L1_1
L4_1[1] = L5_1
L4_1[2] = L6_1
L3_1.stages = L4_1
