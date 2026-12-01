local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.set_battle_result_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.shop"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.drop"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.random"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.modifiers"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.campaign_bp"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.actions.story_event"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L11_1 = {}
L12_1 = {}
L12_1.type = "number"
L11_1.stage_id = L12_1
L12_1 = {}
L12_1.type = "number"
L12_1.is_enum = "battle_result_code"
L11_1.result_code = L12_1
L12_1 = {}
L12_1.type = "table"
L11_1.log = L12_1
L10_1.arguments_def = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "set_stage_battle_result"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L10_1._init = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L7_1.apply
  L3_2 = A0_2
  L4_2 = "campaign_exp"
  L5_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2)
end

L10_1.apply_exp_modifiers = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A2_2.model
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = "campaign_drop"
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A2_2.model
  L5_2 = L5_2.actions
  L6_2 = L5_2
  L5_2 = L5_2.get
  L7_2 = "campaign_hard_drop"
  L8_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = A2_2.model
  L6_2 = L6_2.actions
  L7_2 = L6_2
  L6_2 = L6_2.get
  L8_2 = "campaign_expert_drop"
  L9_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = A1_2.level
  if L7_2 == 1 then
    L7_2 = L4_2.active
    if L7_2 then
      L7_2 = ipairs
      L8_2 = A0_2
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L12_2 = L11_2.type
        L13_2 = L4_1.reward_type
        L13_2 = L13_2.item
        if L12_2 == L13_2 then
          L12_2 = L2_1.items
          L12_2 = L12_2.by_id
          L13_2 = L11_2.id
          L12_2 = L12_2[L13_2]
          L13_2 = L12_2.category
          L14_2 = L4_1.item_category_types
          L14_2 = L14_2.parts
          if L13_2 ~= L14_2 then
            L13_2 = L12_2.category
            L14_2 = L4_1.item_category_types
            L14_2 = L14_2.synthetics
            if L13_2 ~= L14_2 then
              L13_2 = L12_2.category
              L14_2 = L4_1.item_category_types
              L14_2 = L14_2.reel
              if L13_2 ~= L14_2 then
                L13_2 = L12_2.category
                L14_2 = L4_1.item_category_types
                L14_2 = L14_2.fragment
                if L13_2 ~= L14_2 then
                  goto lbl_80
                end
              end
            end
          end
          L13_2 = log
          L13_2 = L13_2.debug
          L14_2 = "campaign_drop:"
          L15_2 = L11_2.amount
          if not L15_2 then
            L15_2 = 1
          end
          L16_2 = "->"
          L17_2 = L11_2.amount
          if not L17_2 then
            L17_2 = 1
          end
          L18_2 = L4_2.mul
          L17_2 = L17_2 * L18_2
          L13_2(L14_2, L15_2, L16_2, L17_2)
          L13_2 = L11_2.amount
          if not L13_2 then
            L13_2 = 1
          end
          L14_2 = L4_2.mul
          L13_2 = L13_2 * L14_2
          L11_2.amount = L13_2
        end
        ::lbl_80::
      end
    end
  end
  L7_2 = A1_2.level
  if L7_2 == 2 then
    L7_2 = L5_2.active
    if L7_2 then
      L7_2 = ipairs
      L8_2 = A0_2
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L12_2 = L11_2.type
        L13_2 = L4_1.reward_type
        L13_2 = L13_2.item
        if L12_2 == L13_2 then
          L12_2 = L2_1.items
          L12_2 = L12_2.by_id
          L13_2 = L11_2.id
          L12_2 = L12_2[L13_2]
          L13_2 = L12_2.category
          L14_2 = L4_1.item_category_types
          L14_2 = L14_2.parts
          if L13_2 ~= L14_2 then
            L13_2 = L12_2.category
            L14_2 = L4_1.item_category_types
            L14_2 = L14_2.synthetics
            if L13_2 ~= L14_2 then
              L13_2 = L12_2.category
              L14_2 = L4_1.item_category_types
              L14_2 = L14_2.reel
              if L13_2 ~= L14_2 then
                L13_2 = L12_2.category
                L14_2 = L4_1.item_category_types
                L14_2 = L14_2.fragment
                if L13_2 ~= L14_2 then
                  L13_2 = L12_2.category
                  L14_2 = L4_1.item_category_types
                  L14_2 = L14_2.soul_stone
                  if L13_2 ~= L14_2 then
                    goto lbl_148
                  end
                end
              end
            end
          end
          L13_2 = log
          L13_2 = L13_2.debug
          L14_2 = "campaign_hard_drop:"
          L15_2 = L11_2.amount
          if not L15_2 then
            L15_2 = 1
          end
          L16_2 = "->"
          L17_2 = L11_2.amount
          if not L17_2 then
            L17_2 = 1
          end
          L18_2 = L4_2.mul
          L17_2 = L17_2 * L18_2
          L13_2(L14_2, L15_2, L16_2, L17_2)
          L13_2 = L11_2.amount
          if not L13_2 then
            L13_2 = 1
          end
          L14_2 = L5_2.mul
          L13_2 = L13_2 * L14_2
          L11_2.amount = L13_2
        end
        ::lbl_148::
      end
    end
  end
  L7_2 = A1_2.level
  if L7_2 == 3 then
    L7_2 = L6_2.active
    if L7_2 then
      L7_2 = ipairs
      L8_2 = A0_2
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L12_2 = L11_2.type
        L13_2 = L4_1.reward_type
        L13_2 = L13_2.item
        if L12_2 == L13_2 then
          L12_2 = L2_1.items
          L12_2 = L12_2.by_id
          L13_2 = L11_2.id
          L12_2 = L12_2[L13_2]
          L13_2 = L12_2.category
          L14_2 = L4_1.item_category_types
          L14_2 = L14_2.parts
          if L13_2 ~= L14_2 then
            L13_2 = L12_2.category
            L14_2 = L4_1.item_category_types
            L14_2 = L14_2.synthetics
            if L13_2 ~= L14_2 then
              L13_2 = L12_2.category
              L14_2 = L4_1.item_category_types
              L14_2 = L14_2.reel
              if L13_2 ~= L14_2 then
                L13_2 = L12_2.category
                L14_2 = L4_1.item_category_types
                L14_2 = L14_2.fragment
                if L13_2 ~= L14_2 then
                  L13_2 = L12_2.category
                  L14_2 = L4_1.item_category_types
                  L14_2 = L14_2.soul_stone
                  if L13_2 ~= L14_2 then
                    goto lbl_216
                  end
                end
              end
            end
          end
          L13_2 = log
          L13_2 = L13_2.debug
          L14_2 = "campaign_expert_drop:"
          L15_2 = L11_2.amount
          if not L15_2 then
            L15_2 = 1
          end
          L16_2 = "->"
          L17_2 = L11_2.amount
          if not L17_2 then
            L17_2 = 1
          end
          L18_2 = L4_2.mul
          L17_2 = L17_2 * L18_2
          L13_2(L14_2, L15_2, L16_2, L17_2)
          L13_2 = L11_2.amount
          if not L13_2 then
            L13_2 = 1
          end
          L14_2 = L6_2.mul
          L13_2 = L13_2 * L14_2
          L11_2.amount = L13_2
        end
        ::lbl_216::
      end
    end
  end
  L7_2 = ipairs
  L8_2 = A0_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.type
    L13_2 = L4_1.reward_type
    L13_2 = L13_2.item
    if L12_2 == L13_2 then
      L12_2 = L7_1.apply
      L13_2 = A2_2
      L14_2 = "campaign_drop"
      L15_2 = L11_2.amount
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L11_2.amount = L12_2
    end
  end
end

L10_1.apply_actions = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = assert
  L5_2 = L2_1.battles
  L5_2 = L5_2.by_id
  L6_2 = A1_2.id
  L5_2 = L5_2[L6_2]
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = L4_2.waves
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = {}
    L11_2 = {}
    L12_2 = ipairs
    L13_2 = L9_2.monsters
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = {}
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = L10_2
      L20_2 = L17_2
      L18_2(L19_2, L20_2)
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = L11_2
      L20_2 = {}
      L21_2 = L0_1.iif
      L22_2 = L9_2.boss_position
      L22_2 = L22_2 == L15_2
      L23_2 = 70
      L24_2 = 30
      L21_2 = L21_2(L22_2, L23_2, L24_2)
      L20_2.p = L21_2
      L20_2.v = L17_2
      L18_2(L19_2, L20_2)
    end
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L2_2
    L14_2 = L10_2
    L12_2(L13_2, L14_2)
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L3_2
    L14_2 = {}
    L15_2 = L0_1.iif
    L16_2 = L4_2.waves
    L16_2 = #L16_2
    L16_2 = L16_2 == L8_2
    L17_2 = 70
    L18_2 = 30
    L15_2 = L15_2(L16_2, L17_2, L18_2)
    L14_2.p = L15_2
    L14_2.v = L11_2
    L12_2(L13_2, L14_2)
  end
  L5_2 = nil
  L6_2 = nil
  L7_2 = nil
  L8_2 = A1_2.stars
  if L8_2 == 0 then
    L8_2 = L2_1.stage_first_rewards
    L8_2 = L8_2.by_id
    L9_2 = A1_2.id
    L5_2 = L8_2[L9_2]
    if L5_2 then
      L8_2 = log
      L8_2 = L8_2.debug
      L9_2 = "selected first rewards"
      L10_2 = L0_1.tostringf
      L11_2 = L5_2
      L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2 = L10_2(L11_2)
      L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
    else
      L8_2 = log
      L8_2 = L8_2.debug
      L9_2 = "not found first rewards for"
      L10_2 = A1_2.id
      L8_2(L9_2, L10_2)
    end
    L8_2 = L8_1.is_available
    L9_2 = A1_2.id
    L8_2 = L8_2(L9_2)
    L6_2 = L8_2
    L8_2 = L9_1.is_available
    L9_2 = A1_2.id
    L8_2 = L8_2(L9_2)
    L7_2 = L8_2
  end
  if not L5_2 then
    L8_2 = assert
    L9_2 = L2_1.stage_rewards
    L9_2 = L9_2.by_id
    L10_2 = A1_2.id
    L9_2 = L9_2[L10_2]
    L8_2 = L8_2(L9_2)
    L5_2 = L8_2
  end
  L8_2 = ipairs
  L9_2 = L5_2.rewards
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.probe
    if not L13_2 then
      L13_2 = 0
    end
    while 100 < L13_2 do
      L15_2 = A0_2
      L14_2 = A0_2.probe
      L16_2 = L3_2
      L14_2 = L14_2(L15_2, L16_2)
      L16_2 = A0_2
      L15_2 = A0_2.probe
      L17_2 = L14_2
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = {}
      L17_2 = L12_2.id
      L16_2.id = L17_2
      L17_2 = L12_2.type
      L16_2.type = L17_2
      L17_2 = L12_2.amount
      L16_2.amount = L17_2
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L15_2
      L19_2 = L16_2
      L17_2(L18_2, L19_2)
      L13_2 = L13_2 - 100
    end
    L15_2 = A0_2
    L14_2 = A0_2.random
    L16_2 = 0
    L17_2 = 100
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    if L13_2 > L14_2 then
      L15_2 = A0_2
      L14_2 = A0_2.probe
      L16_2 = L3_2
      L14_2 = L14_2(L15_2, L16_2)
      L16_2 = A0_2
      L15_2 = A0_2.probe
      L17_2 = L14_2
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = {}
      L17_2 = L12_2.id
      L16_2.id = L17_2
      L17_2 = L12_2.type
      L16_2.type = L17_2
      L17_2 = L12_2.amount
      L16_2.amount = L17_2
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L15_2
      L19_2 = L16_2
      L17_2(L18_2, L19_2)
    end
  end
  L8_2 = A1_2.def
  L9_2 = assert
  L10_2 = L8_2.chapter
  L11_2 = "stage "
  L12_2 = L8_2.id
  L13_2 = " dnt have chapter"
  L11_2 = L11_2 .. L12_2 .. L13_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = assert
  L11_2 = L9_2.levels
  L11_2 = L11_2.by_level
  L12_2 = L8_2.level
  L11_2 = L11_2[L12_2]
  L12_2 = "chapter "
  L13_2 = L9_2.id
  L14_2 = " dnt have level "
  L15_2 = L8_2.level
  L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L10_2.drop
  L12_2 = L5_1
  L13_2 = {}
  L13_2.rand = A0_2
  L12_2 = L12_2(L13_2)
  L13_2 = ipairs
  L14_2 = L11_2
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L19_2 = A0_2
    L18_2 = A0_2.random
    L20_2 = 0
    L21_2 = 100
    L18_2 = L18_2(L19_2, L20_2, L21_2)
    L19_2 = L17_2.probe
    if L18_2 <= L19_2 then
      L20_2 = A0_2
      L19_2 = A0_2.probe
      L21_2 = L3_2
      L19_2 = L19_2(L20_2, L21_2)
      L21_2 = A0_2
      L20_2 = A0_2.probe
      L22_2 = L19_2
      L20_2 = L20_2(L21_2, L22_2)
      L22_2 = L12_2
      L21_2 = L12_2.generate
      L23_2 = L20_2
      L24_2 = L17_2
      L21_2(L22_2, L23_2, L24_2)
    end
  end
  if L6_2 or L7_2 then
    L13_2 = false
    L14_2 = ipairs
    L15_2 = L4_2.waves
    L14_2, L15_2, L16_2 = L14_2(L15_2)
    for L17_2, L18_2 in L14_2, L15_2, L16_2 do
      L19_2 = L18_2.boss_position
      if L19_2 ~= 0 then
        L19_2 = ipairs
        L20_2 = L18_2.monsters
        L19_2, L20_2, L21_2 = L19_2(L20_2)
        for L22_2, L23_2 in L19_2, L20_2, L21_2 do
          L24_2 = L18_2.boss_position
          if L24_2 == L22_2 then
            L24_2 = L2_2[L17_2]
            L25_2 = L24_2[L22_2]
            if L6_2 then
              L26_2 = table
              L26_2 = L26_2.insert
              L27_2 = L25_2
              L28_2 = {}
              L29_2 = L4_1.reward_type
              L29_2 = L29_2.item
              L28_2.type = L29_2
              L29_2 = L2_1.settings
              L29_2 = L29_2.campaign_bp_artifact
              L28_2.id = L29_2
              L28_2.amount = 1
              L26_2(L27_2, L28_2)
            end
            if L7_2 then
              L26_2 = table
              L26_2 = L26_2.insert
              L27_2 = L25_2
              L28_2 = {}
              L29_2 = L4_1.reward_type
              L29_2 = L29_2.item
              L28_2.type = L29_2
              L29_2 = L2_1.story_event_settings
              L29_2 = L29_2.book_id
              L28_2.id = L29_2
              L28_2.amount = 1
              L26_2(L27_2, L28_2)
            end
            L13_2 = true
            break
          end
        end
      end
    end
    if not L13_2 then
      L14_2 = #L2_2
      L14_2 = L2_2[L14_2]
      L15_2 = #L14_2
      L15_2 = L14_2[L15_2]
      if L6_2 then
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L15_2
        L18_2 = {}
        L19_2 = L4_1.reward_type
        L19_2 = L19_2.item
        L18_2.type = L19_2
        L19_2 = L2_1.settings
        L19_2 = L19_2.campaign_bp_artifact
        L18_2.id = L19_2
        L18_2.amount = 1
        L16_2(L17_2, L18_2)
      end
      if L7_2 then
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L15_2
        L18_2 = {}
        L19_2 = L4_1.reward_type
        L19_2 = L19_2.item
        L18_2.type = L19_2
        L19_2 = L2_1.story_event_settings
        L19_2 = L19_2.book_id
        L18_2.id = L19_2
        L18_2.amount = 1
        L16_2(L17_2, L18_2)
      end
    end
  end
  return L2_2
end

L10_1.generate_loot = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L10_1.apply_actions
  L3_2 = A0_2.collected_loot
  L5_2 = A0_2
  L4_2 = A0_2.get_stage_def
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2
  L6_2 = A1_2.exec_time
  L2_2(L3_2, L4_2, L5_2, L6_2)
end

L10_1.process_rewards = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.assert
  L2_2 = L2_1.battles
  L2_2 = L2_2.by_id
  L3_2 = A0_2.args
  L3_2 = L3_2.stage_id
  L2_2 = L2_2[L3_2]
  L3_2 = "unknown stage_id"
  return L1_2(L2_2, L3_2)
end

L10_1.get_battle_def = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.assert
  L2_2 = L2_1.stages
  L2_2 = L2_2.by_id
  L3_2 = A0_2.args
  L3_2 = L3_2.stage_id
  L2_2 = L2_2[L3_2]
  L3_2 = "unknown stage_id"
  return L1_2(L2_2, L3_2)
end

L10_1.get_stage_def = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.stages
  L3_2 = A0_2.args
  L3_2 = L3_2.stage_id
  L2_2 = L2_2[L3_2]
  return L2_2
end

L10_1.get_stage_info = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L3_2 = A1_2.ds
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.stages_complete
  L3_2 = L3_2 + 1
  L2_2.stages_complete = L3_2
end

L10_1.on_stage_complete = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.get_energy_cost
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = L4_1.energy_return_factor
  L4_2 = L2_2 * L4_2
  L4_2 = L4_2 + 0.5
  L3_2 = L3_2(L4_2)
  return L3_2
end

L10_1.get_energy_return = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_energy_return
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.add_energy
  L6_2 = L3_2
  L7_2 = A1_2.exec_time
  L4_2(L5_2, L6_2, L7_2)
  return L3_2
end

L10_1.return_energy = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = A3_2.stars
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  A3_2.stars = L5_2
  L6_2 = A3_2
  L5_2 = A3_2.get_day_starts
  L7_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  L5_2 = L5_2 + 1
  L7_2 = A3_2
  L6_2 = A3_2.set_day_starts
  L8_2 = L5_2
  L9_2 = A1_2.exec_time
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = L3_1.check_special_shop_available
  L7_2 = A1_2
  L8_2 = A4_2
  L6_2(L7_2, L8_2)
  L6_2 = A1_2.ds
  L6_2 = L6_2.isometric_quests
  L7_2 = L6_2
  L6_2 = L6_2.process_stage_battle_win
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
end

L10_1.on_stage_win = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = 0
  L4_2 = 0
  L6_2 = A0_2
  L5_2 = A0_2.get_stage_def
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_stage_info
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.args
  L7_2 = L7_2.result_code
  L8_2 = L4_1.battle_result_code
  L8_2 = L8_2.win
  if L7_2 == L8_2 then
    L8_2 = A0_2
    L7_2 = A0_2.process_rewards
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
    L7_2 = A0_2.collected_money
    if L7_2 ~= 0 then
      L7_2 = A1_2.ds
      L7_2 = L7_2.user
      L8_2 = L7_2
      L7_2 = L7_2.add_gold
      L9_2 = A0_2.collected_money
      L10_2 = A0_2
      L7_2(L8_2, L9_2, L10_2)
    end
    L7_2 = ipairs
    L8_2 = A0_2.collected_loot
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L13_2 = A0_2
      L12_2 = A0_2.add_item
      L14_2 = A1_2
      L15_2 = L11_2
      L16_2 = {}
      L12_2(L13_2, L14_2, L15_2, L16_2)
    end
    L8_2 = L6_2
    L7_2 = L6_2.get_team_exp_reward
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    L3_2 = L7_2
    L7_2 = math
    L7_2 = L7_2.floor
    L9_2 = L6_2
    L8_2 = L6_2.get_hero_exp_reward
    L8_2 = L8_2(L9_2)
    L9_2 = #A2_2
    L8_2 = L8_2 / L9_2
    L7_2 = L7_2(L8_2)
    L4_2 = L7_2
    L7_2 = 0
    L8_2 = ipairs
    L9_2 = A2_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.live
      if not L13_2 then
        L7_2 = L7_2 + 1
      end
    end
    L8_2 = math
    L8_2 = L8_2.max
    L9_2 = 1
    L10_2 = 3 - L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L6_2.stars
    if L9_2 == 0 then
      L10_2 = A0_2
      L9_2 = A0_2.on_stage_complete
      L11_2 = A1_2
      L9_2(L10_2, L11_2)
    end
    L10_2 = A0_2
    L9_2 = A0_2.on_stage_win
    L11_2 = A1_2
    L12_2 = L8_2
    L13_2 = L6_2
    L14_2 = L5_2
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  else
    L7_2 = A0_2.args
    L7_2 = L7_2.result_code
    L8_2 = L4_1.battle_result_code
    L8_2 = L8_2.lose
    if L7_2 == L8_2 then
      L7_2 = L5_2.fail_exp_reward
      L3_2 = L7_2 or L3_2
      if not L7_2 then
        L3_2 = 0
      end
    else
      L7_2 = A0_2.args
      L7_2 = L7_2.result_code
      L8_2 = L4_1.battle_result_code
      L8_2 = L8_2.timeout
      if L7_2 == L8_2 then
        L7_2 = L5_2.fail_exp_reward
        L3_2 = L7_2 or L3_2
        if not L7_2 then
          L3_2 = 0
        end
      else
        L7_2 = A0_2.args
        L7_2 = L7_2.result_code
        L8_2 = L4_1.battle_result_code
        L8_2 = L8_2.cancel
        if L7_2 == L8_2 then
          L7_2 = L5_2.fail_exp_reward
          L3_2 = L7_2 or L3_2
          if not L7_2 then
            L3_2 = 0
          end
        else
          L7_2 = A0_2.args
          L7_2 = L7_2.result_code
          L8_2 = L4_1.battle_result_code
          L8_2 = L8_2.draw
          if L7_2 == L8_2 then
            L7_2 = L5_2.fail_exp_reward
            L3_2 = L7_2 or L3_2
            if not L7_2 then
              L3_2 = 0
            end
          else
            L7_2 = error
            L8_2 = "unexpected result_code"
            L7_2(L8_2)
          end
        end
      end
    end
  end
  L7_2 = L10_1.apply_exp_modifiers
  L8_2 = A1_2
  L9_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2)
  L3_2 = L7_2
  L7_2 = L3_2
  L8_2 = L4_2
  return L7_2, L8_2
end

L10_1.apply_battle_log_result = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
  L5_2 = A0_2
  L4_2 = A0_2.get_battle_def
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_stage_def
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_stage_info
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = {}
  L9_2 = 0
  L10_2 = ipairs
  L11_2 = A0_2.args
  L11_2 = L11_2.log
  L11_2 = L11_2.heroes
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L2_1.units
    L15_2 = L15_2.by_id
    L16_2 = L14_2.id
    L15_2 = L15_2[L16_2]
    L16_2 = {}
    L17_2 = L14_2.type
    L18_2 = L4_1.unit_type
    L18_2 = L18_2.hero
    if L17_2 == L18_2 then
      L17_2 = A1_2.ds
      L17_2 = L17_2.heroes
      L18_2 = L15_2.id
      L17_2 = L17_2[L18_2]
      L18_2 = {}
      L19_2 = L15_2.id
      L18_2.id = L19_2
      L19_2 = L14_2.unit_id
      L18_2.unit_id = L19_2
      L18_2.def = L15_2
      L18_2.hero = L17_2
      L18_2.live = true
      L18_2.mercenary = false
      L16_2 = L18_2
    else
      L17_2 = L14_2.type
      L18_2 = L4_1.unit_type
      L18_2 = L18_2.mercenary
      if L17_2 == L18_2 then
        L17_2 = {}
        L18_2 = L15_2.id
        L17_2.id = L18_2
        L18_2 = L14_2.unit_id
        L17_2.unit_id = L18_2
        L17_2.def = L15_2
        L17_2.hero = L14_2
        L17_2.live = true
        L17_2.mercenary = true
        L16_2 = L17_2
      else
        L17_2 = L14_2.type
        L18_2 = L4_1.unit_type
        L18_2 = L18_2.pet
        if L17_2 == L18_2 then
          L17_2 = A1_2.ds
          L17_2 = L17_2.pets
          L18_2 = L15_2.id
          L17_2 = L17_2[L18_2]
          L18_2 = A0_2.assert
          L19_2 = L17_2.level
          if L19_2 then
            L19_2 = L17_2.level
            L19_2 = 0 < L19_2
          end
          L20_2 = "locked hero"
          L21_2 = {}
          L22_2 = L14_2.id
          L21_2.hero_id = L22_2
          L18_2(L19_2, L20_2, L21_2)
          L18_2 = {}
          L19_2 = L15_2.id
          L18_2.id = L19_2
          L19_2 = L14_2.unit_id
          L18_2.unit_id = L19_2
          L18_2.def = L15_2
          L18_2.hero = L17_2
          L18_2.live = true
          L16_2 = L18_2
        end
      end
    end
    L17_2 = L16_2.unit_id
    L7_2[L17_2] = L16_2
    L9_2 = L9_2 + 1
    L8_2[L9_2] = L16_2
  end
  L10_2 = {}
  A0_2.collected_loot = L10_2
  A0_2.collected_money = 0
  L10_2 = A2_2.start_wave
  if not L10_2 then
    L10_2 = 1
  end
  L11_2 = ipairs
  L12_2 = A2_2.waves
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = _G
    L16_2 = L16_2.log
    L16_2 = L16_2.debug
    L17_2 = "validate wave:"
    L18_2 = L10_2
    L16_2(L17_2, L18_2)
    L16_2 = L15_2.wave_id
    if L16_2 then
      L16_2 = A0_2.assert
      L17_2 = L15_2.wave_id
      L17_2 = L10_2 == L17_2
      L18_2 = "invalid wave"
      L19_2 = {}
      L19_2.wave = L14_2
      L16_2(L17_2, L18_2, L19_2)
    end
    L16_2 = A0_2.assert
    L17_2 = L4_2.waves
    L17_2 = L17_2[L10_2]
    L18_2 = "unexpected wave"
    L19_2 = {}
    L19_2.wave = L14_2
    L16_2 = L16_2(L17_2, L18_2, L19_2)
    L17_2 = assert
    L18_2 = A3_2[L10_2]
    L17_2 = L17_2(L18_2)
    L18_2 = {}
    L19_2 = A0_2.assert
    L20_2 = L16_2.monsters
    L20_2 = #L20_2
    L21_2 = L15_2.enemies
    L21_2 = #L21_2
    L20_2 = L20_2 == L21_2
    L21_2 = "different enemy count"
    L22_2 = {}
    L22_2.wave = L14_2
    L23_2 = L16_2.monsters
    L23_2 = #L23_2
    L22_2.expected = L23_2
    L19_2(L20_2, L21_2, L22_2)
    L19_2 = ipairs
    L20_2 = L15_2.enemies
    L19_2, L20_2, L21_2 = L19_2(L20_2)
    for L22_2, L23_2 in L19_2, L20_2, L21_2 do
      L24_2 = L16_2.monsters
      L24_2 = L24_2[L22_2]
      L25_2 = A0_2.assert
      L26_2 = L24_2
      L27_2 = "unexpected enemy"
      L28_2 = {}
      L28_2.wave = L10_2
      L28_2.idx = L22_2
      L25_2(L26_2, L27_2, L28_2)
      L25_2 = A0_2.assert
      L26_2 = L23_2.id
      L27_2 = L24_2.id
      L26_2 = L26_2 == L27_2
      L27_2 = "invalid enemy"
      L28_2 = {}
      L28_2.wave = L10_2
      L28_2.idx = L22_2
      L29_2 = L24_2.id
      L28_2.need = L29_2
      L25_2(L26_2, L27_2, L28_2)
      L25_2 = {}
      L25_2.idx = L22_2
      L25_2.def = L24_2
      L26_2 = L23_2.unit_id
      L25_2.unit_id = L26_2
      L25_2.live = true
      L26_2 = A0_2.assert
      L27_2 = L25_2.unit_id
      L27_2 = L18_2[L27_2]
      L27_2 = not L27_2
      L28_2 = "dublicated unit_id"
      L29_2 = {}
      L29_2.wave = L10_2
      L29_2.idx = L22_2
      L26_2(L27_2, L28_2, L29_2)
      L26_2 = A0_2.assert
      L27_2 = L25_2.unit_id
      L27_2 = L7_2[L27_2]
      L27_2 = not L27_2
      L28_2 = "invalid unit_id"
      L29_2 = {}
      L29_2.wave = L10_2
      L29_2.idx = L22_2
      L26_2(L27_2, L28_2, L29_2)
      L26_2 = A3_2[L10_2]
      L26_2 = L26_2[L22_2]
      L25_2.loot = L26_2
      L26_2 = L24_2.money
      L25_2.money = L26_2
      L26_2 = L25_2.unit_id
      if L26_2 then
        L26_2 = L25_2.unit_id
        L18_2[L26_2] = L25_2
      end
    end
    L19_2 = ipairs
    L20_2 = L15_2.events
    L19_2, L20_2, L21_2 = L19_2(L20_2)
    for L22_2, L23_2 in L19_2, L20_2, L21_2 do
      L24_2 = A0_2.assert
      L25_2 = L23_2.e
      L26_2 = "invalid event"
      L27_2 = {}
      L27_2.wave = L10_2
      L27_2.idx = L22_2
      L24_2 = L24_2(L25_2, L26_2, L27_2)
      if L24_2 == "cms" then
        L25_2 = A0_2.assert
        L26_2 = L23_2.u
        if L26_2 then
          L26_2 = L23_2.u
          L26_2 = L7_2[L26_2]
        end
        L27_2 = "invalid event"
        L28_2 = {}
        L28_2.wave = L10_2
        L28_2.idx = L22_2
        L25_2(L26_2, L27_2, L28_2)
      elseif L24_2 == "mkl" then
        L25_2 = A0_2.assert
        L26_2 = L23_2.m
        L27_2 = "invalid event"
        L28_2 = {}
        L28_2.wave = L10_2
        L28_2.idx = L22_2
        L25_2(L26_2, L27_2, L28_2)
        L25_2 = L23_2.m
        L25_2 = L18_2[L25_2]
        if L25_2 then
          L26_2 = A0_2.assert
          L27_2 = L25_2.live
          L28_2 = "monster already dead"
          L29_2 = {}
          L29_2.wave = L10_2
          L29_2.idx = L22_2
          L26_2(L27_2, L28_2, L29_2)
          L25_2.live = false
          L26_2 = L25_2.money
          if L26_2 then
            L26_2 = A0_2.collected_money
            L27_2 = L25_2.money
            L26_2 = L26_2 + L27_2
            A0_2.collected_money = L26_2
          end
          L26_2 = L0_1.extend_list
          L27_2 = A0_2.collected_loot
          L28_2 = L25_2.loot
          L26_2(L27_2, L28_2)
        else
        end
      elseif L24_2 == "hkl" then
        L25_2 = A0_2.assert
        L26_2 = L23_2.u
        if L26_2 then
          L26_2 = L23_2.u
          L26_2 = L7_2[L26_2]
        end
        L27_2 = "invalid event"
        L28_2 = {}
        L28_2.wave = L10_2
        L28_2.idx = L22_2
        L25_2 = L25_2(L26_2, L27_2, L28_2)
        L26_2 = A0_2.assert
        L27_2 = L25_2.live
        L28_2 = "hero already dead"
        L29_2 = {}
        L29_2.wave = L10_2
        L29_2.idx = L22_2
        L26_2(L27_2, L28_2, L29_2)
        L25_2.live = false
      else
        L25_2 = A0_2.throw
        L26_2 = "unknown event"
        L27_2 = {}
        L27_2.wave = L10_2
        L27_2.idx = L22_2
        L27_2.event = L24_2
        L25_2(L26_2, L27_2)
      end
    end
    L19_2 = A0_2.args
    L19_2 = L19_2.result_code
    L20_2 = L4_1.battle_result_code
    L20_2 = L20_2.win
    if L19_2 ~= L20_2 then
      L19_2 = A2_2.waves
      L19_2 = #L19_2
      if L14_2 == L19_2 then
        goto lbl_331
      end
    end
    L19_2 = pairs
    L20_2 = L18_2
    L19_2, L20_2, L21_2 = L19_2(L20_2)
    for L22_2, L23_2 in L19_2, L20_2, L21_2 do
      L24_2 = A0_2.assert
      L25_2 = L23_2.live
      L25_2 = not L25_2
      L26_2 = "monster live"
      L27_2 = {}
      L27_2.wave = L10_2
      L28_2 = L23_2.unit_id
      L27_2.m = L28_2
      L24_2(L25_2, L26_2, L27_2)
    end
    ::lbl_331::
    L10_2 = L10_2 + 1
  end
  L12_2 = A0_2
  L11_2 = A0_2.apply_battle_log_result
  L13_2 = A1_2
  L14_2 = L8_2
  L11_2, L12_2 = L11_2(L12_2, L13_2, L14_2)
  L13_2 = _G
  L13_2 = L13_2.log
  L13_2 = L13_2.debug
  L14_2 = "team_exp"
  L15_2 = L11_2
  L16_2 = "hero_exp"
  L17_2 = L12_2
  L13_2(L14_2, L15_2, L16_2, L17_2)
  if 0 < L11_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.user
    L14_2 = L13_2
    L13_2 = L13_2.add_team_exp
    L15_2 = L11_2
    L16_2 = A0_2
    L13_2(L14_2, L15_2, L16_2)
  end
  L13_2 = {}
  L14_2 = {}
  if 0 < L12_2 then
    L15_2 = ipairs
    L16_2 = L8_2
    L15_2, L16_2, L17_2 = L15_2(L16_2)
    for L18_2, L19_2 in L15_2, L16_2, L17_2 do
      L20_2 = L19_2.mercenary
      if not L20_2 then
        L20_2 = L19_2.hero
        L20_2 = L20_2.level
        L21_2 = L19_2.hero
        L22_2 = L21_2
        L21_2 = L21_2.dump
        L21_2 = L21_2(L22_2)
        L22_2 = L19_2.hero
        L23_2 = L22_2
        L22_2 = L22_2.add_exp
        L24_2 = L12_2
        L25_2 = A0_2
        L22_2(L23_2, L24_2, L25_2)
        L22_2 = L19_2.hero
        L22_2 = L22_2.level
        if L22_2 ~= L20_2 then
          L22_2 = table
          L22_2 = L22_2.insert
          L23_2 = L13_2
          L24_2 = L21_2
          L22_2(L23_2, L24_2)
          L22_2 = table
          L22_2 = L22_2.insert
          L23_2 = L14_2
          L24_2 = L19_2.hero
          L25_2 = L24_2
          L24_2 = L24_2.dump
          L24_2, L25_2, L26_2, L27_2, L28_2, L29_2 = L24_2(L25_2)
          L22_2(L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
        end
      end
    end
  end
  L16_2 = L6_2
  L15_2 = L6_2.get_energy_cost
  L15_2 = L15_2(L16_2)
  if not L15_2 then
    L15_2 = 0
  end
  L16_2 = A0_2.args
  L16_2 = L16_2.result_code
  L17_2 = L4_1.battle_result_code
  L17_2 = L17_2.win
  if L16_2 ~= L17_2 then
    L17_2 = A0_2
    L16_2 = A0_2.return_energy
    L18_2 = A1_2
    L19_2 = L6_2
    L16_2 = L16_2(L17_2, L18_2, L19_2)
    L15_2 = L15_2 - L16_2
  end
  L16_2 = #L13_2
  if 0 < L16_2 then
    L16_2 = require
    L17_2 = "utils.unit_utils"
    L16_2 = L16_2(L17_2)
    L17_2 = L16_2.get_team_power
    L18_2 = L13_2
    L17_2 = L17_2(L18_2)
    L18_2 = L16_2.get_team_power
    L19_2 = L14_2
    L18_2 = L18_2(L19_2)
    L19_2 = A1_2.ds
    L19_2 = L19_2.user
    L20_2 = L19_2
    L19_2 = L19_2.update_team_power
    L21_2 = L18_2 - L17_2
    L19_2(L20_2, L21_2)
  end
  L6_2.start_id = 0
end

L10_1.process_battle_log = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L2_1.stages
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A2_2]
  L4_2 = A1_2.model
  L4_2 = L4_2.stages
  L4_2 = L4_2[A2_2]
  L6_2 = A0_2
  L5_2 = A0_2.emmit_quest_event
  L7_2 = "event_stage_win"
  L8_2 = {}
  L9_2 = L3_2.id
  L8_2.id = L9_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L4_2.stars
  L6_2 = L3_2.required_stars
  if not L6_2 then
    L6_2 = 0
  end
  if L5_2 >= L6_2 then
    L6_2 = A0_2
    L5_2 = A0_2.emmit_quest_event
    L7_2 = "event_stage_complete"
    L8_2 = {}
    L9_2 = L3_2.id
    L8_2.id = L9_2
    L5_2(L6_2, L7_2, L8_2)
  end
  L5_2 = L3_2.level
  if L5_2 == 2 then
    L6_2 = A0_2
    L5_2 = A0_2.emmit_quest_event
    L7_2 = "event_hard_stage_win"
    L5_2(L6_2, L7_2)
  else
    L5_2 = L3_2.level
    if L5_2 == 3 then
      L6_2 = A0_2
      L5_2 = A0_2.emmit_quest_event
      L7_2 = "event_expert_stage_win"
      L5_2(L6_2, L7_2)
    end
  end
end

L10_1.emmit_win_quest_events = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.emmit_event
  L5_2 = {}
  L5_2.name = "campaign_stage_complete"
  L6_2 = A1_2 or L6_2
  if not A1_2 then
    L6_2 = 1
  end
  L5_2.count = L6_2
  L5_2.stage_id = A2_2
  L3_2(L4_2, L5_2)
end

L10_1.emmit_complete_events = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L2_2 = A0_2.get_battle_def
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_stage_def
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_stage_info
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.args
  L5_2 = L5_2.log
  L6_2 = L4_2.start_id
  L7_2 = _G
  L7_2 = L7_2.log
  L7_2 = L7_2.debug
  L8_2 = "seed"
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L7_2 = L5_2.seed
  if L7_2 then
    L7_2 = L5_2.seed
    if L7_2 == L6_2 then
      goto lbl_30
    end
  end
  L7_2 = A0_2.throw
  L8_2 = "invalid seed"
  L9_2 = {}
  L9_2.expected = L6_2
  L10_2 = L5_2.seed
  L9_2.actual = L10_2
  L7_2(L8_2, L9_2)
  ::lbl_30::
  L7_2 = L10_1.generate_loot
  L8_2 = L6_1
  L9_2 = L6_2
  L8_2 = L8_2(L9_2)
  L9_2 = L4_2
  L10_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = _G
  L8_2 = L8_2.log
  L8_2 = L8_2.debug
  L9_2 = "loot:"
  L10_2 = L0_1.tostring
  L11_2 = L7_2
  L10_2, L11_2, L12_2, L13_2, L14_2 = L10_2(L11_2)
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L9_2 = A0_2
  L8_2 = A0_2.verify_log_heroes
  L10_2 = A1_2
  L8_2(L9_2, L10_2)
  L9_2 = A0_2
  L8_2 = A0_2.process_battle_log
  L10_2 = A1_2
  L11_2 = L5_2
  L12_2 = L7_2
  L8_2(L9_2, L10_2, L11_2, L12_2)
  L8_2 = L3_2.chapter_id
  L9_2 = A0_2.args
  L9_2 = L9_2.result_code
  L10_2 = L4_1.battle_result_code
  L10_2 = L10_2.win
  if L9_2 == L10_2 then
    L9_2 = L10_1.emmit_win_quest_events
    L10_2 = A0_2
    L11_2 = A1_2
    L12_2 = L3_2.id
    L9_2(L10_2, L11_2, L12_2)
    L9_2 = L10_1.emmit_complete_events
    L10_2 = A1_2
    L11_2 = 1
    L12_2 = L3_2.id
    L9_2(L10_2, L11_2, L12_2)
    L9_2 = L3_2.id
    L10_2 = L4_1.initial_campaign_patch_stage
    if L9_2 == L10_2 then
      L9_2 = A1_2.data_storage
      L10_2 = L9_2
      L9_2 = L9_2.set
      L11_2 = "user"
      L12_2 = "other"
      L13_2 = "initial_campaign_patch"
      L14_2 = 0
      L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    end
    L9_2 = A1_2.ds
    L9_2 = L9_2.stages
    L10_2 = L9_2
    L9_2 = L9_2.update_chest_state
    L11_2 = L3_2.chapter_id
    L12_2 = L3_2.level
    L13_2 = A1_2.exec_time
    L9_2(L10_2, L11_2, L12_2, L13_2)
    L9_2 = L3_2.level
    if L9_2 == 2 then
      L9_2 = A1_2.ds
      L9_2 = L9_2.user
      L9_2 = L9_2.stats
      L10_2 = A1_2.ds
      L10_2 = L10_2.user
      L10_2 = L10_2.stats
      L10_2 = L10_2.stages_complete_hard
      L10_2 = L10_2 + 1
      L9_2.stages_complete_hard = L10_2
    else
      L9_2 = L3_2.level
      if L9_2 == 3 then
        L9_2 = A1_2.ds
        L9_2 = L9_2.user
        L9_2 = L9_2.stats
        L10_2 = A1_2.ds
        L10_2 = L10_2.user
        L10_2 = L10_2.stats
        L10_2 = L10_2.stages_complete_expert
        L10_2 = L10_2 + 1
        L9_2.stages_complete_expert = L10_2
      else
        L9_2 = A1_2.ds
        L9_2 = L9_2.user
        L9_2 = L9_2.stats
        L10_2 = A1_2.ds
        L10_2 = L10_2.user
        L10_2 = L10_2.stats
        L10_2 = L10_2.stages_complete_normal
        L10_2 = L10_2 + 1
        L9_2.stages_complete_normal = L10_2
      end
    end
  end
end

L10_1.execute_impl = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A2_2.type
  L4_2 = L4_1.unit_type
  L4_2 = L4_2.mercenary
  if L3_2 == L4_2 then
    L3_2 = A1_2.ds
    L3_2 = L3_2.mercenaries
    L3_2 = L3_2.campaign
    return L3_2
  else
    L3_2 = L10_1.baseclass
    L3_2 = L3_2.get_hero_model
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    return L3_2(L4_2, L5_2, L6_2)
  end
end

L10_1.get_hero_model = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.units
  L2_2 = L2_2.by_id
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.unit_type
  L4_2 = L4_1.unit_type
  L4_2 = L4_2.hero
  if L3_2 == L4_2 then
    L3_2 = require
    L4_2 = "model.battle.hero"
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2
    L5_2 = A1_2
    return L4_2(L5_2)
  else
    L3_2 = L2_2.unit_type
    L4_2 = L4_1.unit_type
    L4_2 = L4_2.pet
    if L3_2 == L4_2 then
      L3_2 = require
      L4_2 = "model.battle.pet"
      L3_2 = L3_2(L4_2)
      L4_2 = L3_2
      L5_2 = A1_2
      return L4_2(L5_2)
    end
  end
end

L10_1.get_battle_hero = L11_1
return L10_1
