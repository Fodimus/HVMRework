local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "model.battle.buffs.retract"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.relic_chain"
L1_1 = L1_1(L2_1)
L2_1 = 0.5
L3_1 = 300
L4_1 = 4040
L5_1 = 4041
L6_1 = 4042
L7_1 = "animation_HeroWitcher_Sp1_Lightening"

function L8_1(A0_2, A1_2, A2_2)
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

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L8_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = L7_1
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroWitcher_Sp1_Explosion
  L3_2(L4_2, L5_2)
end

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.unit
  L2_2 = {}
  L4_2 = L1_2
  L3_2 = L1_2.get_affected_camp
  L5_2 = L1_2.opp_camp
  L6_2 = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L8_2
    L9_2 = L8_2.is_invulnerable
    L9_2 = L9_2(L10_2)
    if not L9_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_random_target
  L6_2 = L2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  return L4_2
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.timer
  if L3_2 then
    L3_2 = A1_2.timer
    L3_2 = L3_2 - A2_2
    A1_2.timer = L3_2
    L3_2 = A1_2.timer
    if not (L3_2 < 0) then
      L3_2 = A1_2.caster
      L3_2 = L3_2.retractioners
      if not (L3_2 <= 0) then
        goto lbl_18
      end
    end
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.remove_buff
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
  ::lbl_18::
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.caster
  L3_2 = A1_2.caster
  L3_2 = L3_2.retractioners
  L3_2 = L3_2 - 1
  L2_2.retractioners = L3_2
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = Defs
  L3_2 = L3_2.buffs
  L3_2 = L3_2.by_id
  L4_2 = L6_1
  L3_2 = L3_2[L4_2]
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = L3_2
  L6_2 = {}
  L8_2 = A2_2
  L7_2 = A2_2.get_arg0
  L7_2 = L7_2(L8_2)
  L7_2 = -L7_2
  L7_2 = L7_2 * 3
  L6_2.HEALTH_SUPPLY = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2 = L4_2
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = A1_2
  L7_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2
  L5_2 = A1_2.add_buff
  L7_2 = L4_2
  L8_2 = A0_2
  L5_2(L6_2, L7_2, L8_2)
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L2_2.retractioners = 0
  L3_2 = L11_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = {}
    L5_2 = Buff
    L5_2 = L5_2.create
    L6_2 = Defs
    L6_2 = L6_2.buffs
    L6_2 = L6_2.by_id
    L7_2 = L5_1
    L6_2 = L6_2[L7_2]
    L7_2 = L3_2
    L8_2 = L2_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L6_2 = override_method
    L7_2 = L5_2.update
    L8_2 = L12_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.update = L6_2
    L7_2 = L3_2
    L6_2 = L3_2.add_buff
    L8_2 = L5_2
    L9_2 = L2_2
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = L14_1
    L7_2 = L2_2
    L8_2 = L3_2
    L9_2 = A0_2
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = L4_2
    L8_2 = L3_2
    L6_2(L7_2, L8_2)
    L7_2 = L2_2
    L6_2 = L2_2.get_affected_camp
    L8_2 = L2_2.opp_camp
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = ipairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = Engine
      L12_2 = L12_2.calc_distance_linear
      L13_2 = L3_2.position
      L14_2 = L11_2.position
      L12_2 = L12_2(L13_2, L14_2)
      if L11_2 ~= L3_2 then
        L14_2 = L11_2
        L13_2 = L11_2.is_invulnerable
        L13_2 = L13_2(L14_2)
        if not L13_2 then
          L13_2 = L11_2.def
          L13_2 = L13_2.no_retraction
          if not L13_2 then
            L13_2 = L3_1
            if L12_2 <= L13_2 then
              L13_2 = L0_1.create
              L14_2 = Defs
              L14_2 = L14_2.buffs
              L14_2 = L14_2.by_id
              L15_2 = L4_1
              L14_2 = L14_2[L15_2]
              L15_2 = L11_2
              L16_2 = L2_2
              L17_2 = 70
              L18_2 = L3_2
              L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
              L14_2 = override_method
              L15_2 = L13_2.on_removed
              L16_2 = L13_1
              L14_2 = L14_2(L15_2, L16_2)
              L13_2.on_removed = L14_2
              L15_2 = L11_2
              L14_2 = L11_2.add_buff
              L16_2 = L13_2
              L17_2 = L2_2
              L14_2(L15_2, L16_2, L17_2)
              L14_2 = L14_1
              L15_2 = L2_2
              L16_2 = L11_2
              L17_2 = A0_2
              L14_2(L15_2, L16_2, L17_2)
              L14_2 = table
              L14_2 = L14_2.insert
              L15_2 = L4_2
              L16_2 = L11_2
              L14_2(L15_2, L16_2)
              L14_2 = L2_2.retractioners
              L14_2 = L14_2 + 1
              L2_2.retractioners = L14_2
            end
          end
        end
      end
    end
    L7_2 = L1_1
    L8_2 = A0_2
    L9_2 = L3_2
    L10_2 = L4_2
    L11_2 = {}
    L12_2 = Defs
    L12_2 = L12_2.buffs
    L12_2 = L12_2.by_id
    L13_2 = L6_1
    L12_2 = L12_2[L13_2]
    L12_2 = L12_2.time
    L11_2.time = L12_2
    L11_2.chain_gap = 0
    L12_2 = 7
    L11_2.chain_jumps = 200
    L11_2.jump_gap = 50
    L13_2 = L7_1
    L11_2.chain_effect = L13_2
    L13_2 = Defs
    L13_2 = L13_2.effects
    L13_2 = L13_2.by_name
    L13_2 = L13_2.HeroWitcher_Sp1_Explosion
    L11_2.impact_effect = L13_2
    L11_2[1] = L12_2
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
    L8_2 = L2_2.battle
    L9_2 = L8_2
    L8_2 = L8_2.add_chain
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    L9_2 = L7_2
    L8_2 = L7_2.start
    L8_2(L9_2)
  end
end

L16_1 = relic
L17_1 = override_method
L18_1 = relic
L18_1 = L18_1.apply_start_change
L19_1 = L9_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.apply_start_change = L17_1
L16_1 = relic
L17_1 = override_method
L18_1 = relic
L18_1 = L18_1.preload_resources
L19_1 = L10_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.preload_resources = L17_1
L16_1 = relic
L17_1 = {}
L18_1 = {}
L18_1.time = 0.5
L18_1.name = "wait"
L19_1 = {}
L19_1.time = 0
L19_1.name = "activate"
L19_1.on_start = L15_1
L17_1[1] = L18_1
L17_1[2] = L19_1
L16_1.stages = L17_1
