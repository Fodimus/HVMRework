local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "init"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1
L5_1 = {}
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.heroes
  L2_2 = #L2_2
  if L2_2 ~= 0 then
    L2_2 = A0_2.throw
    L3_2 = "already inited"
    L2_2(L3_2)
  end
  L2_2 = L2_1
  L3_2 = L2_2
  L2_2 = L2_2.init_tests
  L4_2 = A1_2
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L2_1
  L3_2 = L2_2
  L2_2 = L2_2.apply_tests
  L4_2 = A1_2.data_storage
  L2_2(L3_2, L4_2)
  L2_2 = ipairs
  L3_2 = L2_1
  L4_2 = L3_2
  L3_2 = L3_2.get_spec
  L5_2 = "initial_world_settings"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2.fields
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = string
    L7_2 = L7_2.match
    L8_2 = L6_2.name
    L9_2 = "(%w+)_(%w+)_(.+)"
    L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L10_2 = A1_2.data_storage
      L11_2 = L10_2
      L10_2 = L10_2.set
      L12_2 = L7_2
      L13_2 = L8_2
      L14_2 = L9_2
      L15_2 = L2_1.initial_world_settings
      L16_2 = L6_2.name
      L15_2 = L15_2[L16_2]
      L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
    end
  end
  L2_2 = {}
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L2_1.initial_world_heroes
  L5_2 = L5_2.by_no_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A1_2.ds
    L9_2 = L9_2.heroes
    L10_2 = L8_2.id
    L9_2 = L9_2[L10_2]
    L10_2 = L8_2.level
    L9_2.level = L10_2
    L10_2 = L8_2.stars
    L9_2.stars = L10_2
    L10_2 = L8_2.rank
    L9_2.rank = L10_2
    L10_2 = L8_2.skills
    if L10_2 then
      L10_2 = ipairs
      L11_2 = L8_2.skills
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        if L14_2 and L14_2 ~= 0 then
          L15_2 = "skill"
          L16_2 = L13_2
          L17_2 = "_level"
          L15_2 = L15_2 .. L16_2 .. L17_2
          L9_2[L15_2] = L14_2
        end
      end
    end
    L10_2 = L8_2.equip
    if L10_2 then
      L10_2 = ipairs
      L11_2 = L8_2.equip
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        if L14_2 and L14_2 ~= 0 then
          L15_2 = L2_1.items
          L15_2 = L15_2.by_id
          L15_2 = L15_2[L14_2]
          if L15_2 then
            L15_2 = "equip"
            L16_2 = L13_2
            L17_2 = "_id"
            L15_2 = L15_2 .. L16_2 .. L17_2
            L9_2[L15_2] = L14_2
            L15_2 = L3_2[L14_2]
            if not L15_2 then
              L15_2 = 0
            end
            L15_2 = L15_2 + 1
            L3_2[L14_2] = L15_2
          end
        end
      end
    end
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L2_2
    L12_2 = {}
    L13_2 = L8_2.id
    L12_2.id = L13_2
    L13_2 = L3_1.unit_type
    L13_2 = L13_2.hero
    L12_2.type = L13_2
    L10_2(L11_2, L12_2)
  end
  L4_2 = L2_1.stage_first_rewards
  L4_2 = L4_2.by_id
  L4_2 = L4_2[1]
  if L4_2 then
    L5_2 = ipairs
    L6_2 = L4_2.rewards
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L9_2.amount
      L11_2 = L9_2.id
      L11_2 = L3_2[L11_2]
      if not L11_2 then
        L11_2 = 0
      end
      L10_2 = L10_2 - L11_2
      if 0 < L10_2 then
        L11_2 = A1_2.ds
        L11_2 = L11_2.inventory
        L12_2 = L11_2
        L11_2 = L11_2.add_item
        L13_2 = L9_2.id
        L14_2 = L10_2
        L15_2 = A0_2
        L11_2(L12_2, L13_2, L14_2, L15_2)
      end
    end
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.squad
  L5_2 = L5_2.campaign
  L6_2 = L5_2
  L5_2 = L5_2.set
  L7_2 = L2_2
  L8_2 = A0_2.throw
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.update_team_power
  L5_2(L6_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.quests_lines
  L6_2 = L5_2
  L5_2 = L5_2.fix_quests
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.set_skin_path
  L7_2 = A1_2
  L8_2 = true
  L5_2(L6_2, L7_2, L8_2)
end

L4_1.execute_impl = L5_1
return L4_1
