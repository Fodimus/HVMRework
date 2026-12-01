local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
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
L5_1 = {}
L6_1 = {}
L6_1.type = "number"
L5_1.buff_id = L6_1
L6_1 = {}
L6_1.type = "string"
L5_1.type = L6_1
L6_1 = {}
L6_1.type = "string"
L6_1.optional = true
L5_1.buff_str = L6_1
L6_1 = {}
L6_1.type = "number"
L6_1.optional = true
L5_1.point_id = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "hero_event_choose_buff"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.hero_event
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2.args
  L3_2 = L3_2.buff_id
  L4_2 = A0_2.args
  L4_2 = L4_2.type
  L5_2 = {}
  A0_2.rewards = L5_2
  if L4_2 == "battle" then
    L5_2 = A1_2.ds
    L5_2 = L5_2.hero_event_battle_buffs
    L7_2 = L5_2
    L6_2 = L5_2.create_buffs_for_choose
    L6_2 = L6_2(L7_2)
    L7_2 = ipairs
    L8_2 = L6_2 or L8_2
    if not L6_2 then
      L8_2 = {}
    end
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.buff_id
      if L12_2 == L3_2 then
        L12_2 = L5_2[L3_2]
        L14_2 = L12_2
        L13_2 = L12_2.set_data
        L15_2 = L11_2
        L13_2(L14_2, L15_2)
        break
      end
    end
    L8_2 = L5_2
    L7_2 = L5_2.on_buff_choose
    L7_2(L8_2)
  elseif L4_2 == "tags" then
    L5_2 = A0_2.args
    L5_2 = L5_2.buff_str
    L6_2 = A1_2.ds
    L6_2 = L6_2.hero_event_battle_tags
    L8_2 = L6_2
    L7_2 = L6_2.create_tags_for_choose
    L9_2 = A1_2.ds
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = ipairs
    L9_2 = L7_2 or L9_2
    if not L7_2 then
      L9_2 = {}
    end
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.buff_id
      if L13_2 == L3_2 then
        L13_2 = L12_2.tag
        if L5_2 == L13_2 then
          L13_2 = L6_2[L3_2]
          L15_2 = L13_2
          L14_2 = L13_2.set_data
          L16_2 = L12_2
          L14_2(L15_2, L16_2)
          break
        end
      end
    end
    L9_2 = L6_2
    L8_2 = L6_2.on_buff_choose
    L8_2(L9_2)
  elseif L4_2 == "resources" then
    L5_2 = A0_2.args
    L5_2 = L5_2.point_id
    if not L5_2 then
      L5_2 = A0_2.throw
      L6_2 = "need point"
      L5_2(L6_2)
    end
    L5_2 = L2_1.hero_event_battle_resources
    L5_2 = L5_2.by_id
    L5_2 = L5_2[L3_2]
    if not L5_2 then
      L6_2 = A0_2.throw
      L7_2 = "wrong buff id"
      L6_2(L7_2)
    end
    L6_2 = A1_2.ds
    L6_2 = L6_2.hero_event_enemy_map
    L7_2 = A0_2.args
    L7_2 = L7_2.point_id
    L8_2 = L6_2.state
    L8_2 = L8_2.resources_point
    if L7_2 ~= L8_2 then
      L7_2 = A0_2.throw
      L8_2 = "wrong point id"
      L7_2(L8_2)
    end
    L7_2 = L5_2.amount
    L8_2 = L5_2.type
    L9_2 = L3_1.reward_type
    L9_2 = L9_2.he_coins
    if L8_2 == L9_2 then
      L8_2 = A1_2.ds
      L8_2 = L8_2.actions
      L8_2 = L8_2.hero_event
      L9_2 = L8_2
      L8_2 = L8_2.get_modifier
      L10_2 = A1_2.exec_time
      L8_2 = L8_2(L9_2, L10_2)
      if not L8_2 then
        L8_2 = 1
      end
      L7_2 = L7_2 * L8_2
    end
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2.rewards
    L10_2 = {}
    L11_2 = L5_2.type
    L10_2.type = L11_2
    L10_2.amount = L7_2
    L8_2(L9_2, L10_2)
    L8_2 = L6_2.state
    L8_2.resources_point = 0
  elseif L4_2 == "recover" then
    L5_2 = A0_2.args
    L5_2 = L5_2.point_id
    if not L5_2 then
      L5_2 = A0_2.throw
      L6_2 = "need point"
      L5_2(L6_2)
    end
    L5_2 = A1_2.ds
    L5_2 = L5_2.hero_event_enemy_map
    L6_2 = A0_2.args
    L6_2 = L6_2.point_id
    L6_2 = L5_2[L6_2]
    L8_2 = L6_2
    L7_2 = L6_2.dump
    L7_2 = L7_2(L8_2)
    L8_2 = L7_2.is_available
    if L8_2 then
      L8_2 = L7_2.recover_buffs
      if L8_2 then
        goto lbl_152
      end
    end
    L8_2 = A0_2.throw
    L9_2 = "no recover buffs"
    L8_2(L9_2)
    ::lbl_152::
    L8_2 = L2_1.hero_event_settings
    L8_2 = L8_2.recover_buff_price
    L9_2 = A1_2.ds
    L9_2 = L9_2.user
    L10_2 = L9_2
    L9_2 = L9_2.get_he_attack
    L11_2 = A1_2.exec_time
    L9_2 = L9_2(L10_2, L11_2)
    if L8_2 > L9_2 then
      L10_2 = A0_2.throw
      L11_2 = "need more he_attack"
      L10_2(L11_2)
    end
    L10_2 = A1_2.ds
    L10_2 = L10_2.user
    L11_2 = L10_2
    L10_2 = L10_2.spend_he_attack
    L12_2 = L8_2
    L13_2 = A1_2.exec_time
    L14_2 = A0_2
    L10_2(L11_2, L12_2, L13_2, L14_2)
    L11_2 = L2_2
    L10_2 = L2_2.add_scores
    L12_2 = L8_2
    L10_2(L11_2, L12_2)
    L10_2 = L7_2.recover_buffs
    L11_2 = ipairs
    L12_2 = L10_2
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      if L15_2 == L3_2 then
        L16_2 = L2_1.hero_event_recover_buffs
        L16_2 = L16_2.by_id
        L16_2 = L16_2[L3_2]
        L17_2 = A1_2.ds
        L17_2 = L17_2.hero_event_squad
        L18_2 = "apply_recover_buff_"
        L19_2 = L16_2.type
        L18_2 = L18_2 .. L19_2
        L18_2 = L17_2[L18_2]
        L19_2 = L17_2
        L20_2 = A1_2
        L21_2 = L16_2
        L22_2 = A0_2
        L18_2(L19_2, L20_2, L21_2, L22_2)
        break
      end
    end
    L12_2 = L6_2
    L11_2 = L6_2.set_completed
    L11_2(L12_2)
    L12_2 = L5_2
    L11_2 = L5_2.on_point_complete
    L13_2 = A1_2
    L14_2 = L6_2.line
    L14_2 = L14_2 + 1
    L11_2(L12_2, L13_2, L14_2)
    A0_2.currency_price = L8_2
  elseif L4_2 == "mercenary" then
    L5_2 = A0_2.args
    L5_2 = L5_2.point_id
    if not L5_2 then
      L5_2 = A0_2.throw
      L6_2 = "need point"
      L5_2(L6_2)
    end
    L5_2 = A1_2.ds
    L5_2 = L5_2.hero_event_squad
    L6_2 = L5_2
    L5_2 = L5_2.get_squad
    L5_2 = L5_2(L6_2)
    L6_2 = A1_2.ds
    L6_2 = L6_2.hero_event_mercenary
    L7_2 = L6_2
    L6_2 = L6_2.get_all
    L6_2 = L6_2(L7_2)
    L7_2 = L0_1.is_element_in_table
    L8_2 = L5_2
    L9_2 = A0_2.args
    L9_2 = L9_2.buff_id
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = A0_2.throw
      L8_2 = "unit already in squad"
      L7_2(L8_2)
    end
    L7_2 = L0_1.is_element_in_table
    L8_2 = L6_2
    L9_2 = A0_2.args
    L9_2 = L9_2.buff_id
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = A0_2.throw
      L8_2 = "unit already in mercenary"
      L7_2(L8_2)
    end
    L7_2 = L2_1.hero_event_settings
    L7_2 = L7_2.mercenary_price
    L8_2 = A1_2.ds
    L8_2 = L8_2.user
    L9_2 = L8_2
    L8_2 = L8_2.get_he_attack
    L10_2 = A1_2.exec_time
    L8_2 = L8_2(L9_2, L10_2)
    if L7_2 > L8_2 then
      L9_2 = A0_2.throw
      L10_2 = "need more he_attack"
      L9_2(L10_2)
    end
    L9_2 = A1_2.ds
    L9_2 = L9_2.user
    L10_2 = L9_2
    L9_2 = L9_2.spend_he_attack
    L11_2 = L7_2
    L12_2 = A1_2.exec_time
    L13_2 = A0_2
    L9_2(L10_2, L11_2, L12_2, L13_2)
    L10_2 = L2_2
    L9_2 = L2_2.add_scores
    L11_2 = L7_2
    L9_2(L10_2, L11_2)
    L9_2 = A1_2.ds
    L9_2 = L9_2.hero_event_enemy_map
    L10_2 = A0_2.args
    L10_2 = L10_2.point_id
    L10_2 = L9_2[L10_2]
    L12_2 = L10_2
    L11_2 = L10_2.dump
    L11_2 = L11_2(L12_2)
    L12_2 = L11_2.is_available
    if L12_2 then
      L12_2 = L11_2.mercenary
      if L12_2 then
        goto lbl_282
      end
    end
    L12_2 = A0_2.throw
    L13_2 = "no mercenary"
    L12_2(L13_2)
    ::lbl_282::
    L12_2 = L0_1.is_element_in_table
    L13_2 = L11_2.mercenary
    L14_2 = A0_2.args
    L14_2 = L14_2.buff_id
    L12_2 = L12_2(L13_2, L14_2)
    if not L12_2 then
      L12_2 = A0_2.throw
      L13_2 = "wrong mercenary id"
      L12_2(L13_2)
    end
    L12_2 = A1_2.ds
    L12_2 = L12_2.user
    L13_2 = L12_2
    L12_2 = L12_2.get_team_level
    L12_2 = L12_2(L13_2)
    L13_2 = A1_2.ds
    L13_2 = L13_2.hero_event_mercenary
    L14_2 = A0_2.args
    L14_2 = L14_2.buff_id
    L14_2 = L13_2[L14_2]
    L15_2 = L14_2
    L14_2 = L14_2.set_data
    L16_2 = L12_2
    L14_2(L15_2, L16_2)
    L15_2 = L10_2
    L14_2 = L10_2.set_completed
    L14_2(L15_2)
    L15_2 = L9_2
    L14_2 = L9_2.on_point_complete
    L16_2 = A1_2
    L17_2 = L10_2.line
    L17_2 = L17_2 + 1
    L14_2(L15_2, L16_2, L17_2)
    A0_2.currency_price = L7_2
  end
  L5_2 = ipairs
  L6_2 = A0_2.rewards
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.add_item
    L12_2 = A1_2
    L13_2 = L9_2
    L14_2 = {}
    L10_2(L11_2, L12_2, L13_2, L14_2)
  end
end

L4_1.execute_impl = L5_1
return L4_1
