local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = {}
L2_1 = {}

function L3_1()
  local L0_2, L1_2
  L0_2 = error
  L1_2 = "attempt to write simple action"
  L0_2(L1_2)
end

L2_1.__newindex = L3_1
L3_1 = require
L4_1 = "model.actions.simple"
L3_1 = L3_1(L4_1)
L2_1.__index = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = pairs
  L5_2 = A1_2.fields
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L2_2
    L11_2 = L7_2
    L9_2(L10_2, L11_2)
    L3_2[L7_2] = true
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L2_2
  L4_2(L5_2)
  L4_2 = ipairs
  L5_2 = L0_1.actions
  L5_2 = L5_2.by_name_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.name
    L9_2 = L3_2[L9_2]
    if not L9_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = L8_2.name
      L9_2(L10_2, L11_2)
      L9_2 = rawset
      L10_2 = A0_2
      L11_2 = L8_2.name
      L12_2 = setmetatable
      L13_2 = {}
      L14_2 = L8_2.name
      L13_2.name = L14_2
      L13_2.def = L8_2
      L14_2 = A0_2.root
      L13_2.root = L14_2
      L14_2 = L2_1
      L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
      L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    end
  end
  L1_1._names_list = L2_2
end

L1_1._init = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = 0
  L2_2 = L1_1._names_list
  
  function L3_2()
    local L0_3, L1_3, L2_3
    L0_3 = L1_2
    L0_3 = L0_3 + 1
    L1_2 = L0_3
    L0_3 = L1_2
    L0_3 = L2_2[L0_3]
    if not L0_3 then
      L1_3 = nil
      return L1_3
    end
    L1_3 = L0_3
    L2_3 = A0_2[L0_3]
    return L1_3, L2_3
  end
  
  return L3_2
end

L1_1.each = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = L1_1._names_list
  return L1_2
end

L1_1.get_action_name_list = L3_1

function L3_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2[A1_2]
  return L2_2
end

L1_1.get_action_class = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = assert
  L4_2 = A2_2
  L3_2(L4_2)
  L3_2 = assert
  L4_2 = A1_2
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_action_class
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = log
    L4_2 = L4_2.warning
    L5_2 = "request unknown action"
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
    L4_2 = {}
    L4_2.name = A1_2
    L5_2 = L0_1.actions
    L5_2 = L5_2.by_name
    L5_2 = L5_2[A1_2]
    L4_2.def = L5_2
    L4_2.mul = 1
    L4_2.active = false
    return L4_2
  end
  L5_2 = L3_2
  L4_2 = L3_2.get_info
  L6_2 = A2_2
  return L4_2(L5_2, L6_2)
end

L1_1.get = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.get_action_class
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = log
    L4_2 = L4_2.warning
    L5_2 = "request unknown action"
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
    L4_2 = {}
    L4_2.name = A1_2
    L5_2 = L0_1.actions
    L5_2 = L5_2.by_name
    L5_2 = L5_2[A1_2]
    L4_2.def = L5_2
    L4_2.mul = 1
    L4_2.active = false
    return L4_2
  end
  L5_2 = L3_2
  L4_2 = L3_2.get_info_for_donate
  L6_2 = A2_2
  return L4_2(L5_2, L6_2)
end

L1_1.get_for_donate = L3_1
L3_1 = {}
L3_1.without_level_limit = true

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = assert
  L4_2 = A2_2
  L3_2(L4_2)
  L3_2 = assert
  L4_2 = A1_2
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_action_class
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = log
    L4_2 = L4_2.warning
    L5_2 = "request unknown action"
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
    L4_2 = {}
    L4_2.name = A1_2
    L5_2 = L0_1.actions
    L5_2 = L5_2.by_name
    L5_2 = L5_2[A1_2]
    L4_2.def = L5_2
    L4_2.mul = 1
    L4_2.active = false
    return L4_2
  end
  L5_2 = L3_2
  L4_2 = L3_2.get_info
  L6_2 = A2_2
  L7_2 = L3_1
  return L4_2(L5_2, L6_2, L7_2)
end

L1_1.get_without_level_limit = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L2_2 = A0_2.get_action_name_list
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L3_2
    L12_2 = A0_2
    L11_2 = A0_2.get
    L13_2 = L8_2
    L14_2 = A1_2
    L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2, L13_2, L14_2)
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  end
  return L3_2
end

L1_1.get_all = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L0_1.actions
  L4_2 = L4_2.by_name_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.window
    if L8_2 == "offer_shop" then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L2_2
      L11_2 = A0_2
      L10_2 = A0_2.get
      L12_2 = L7_2.name
      L13_2 = A1_2
      L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2, L12_2, L13_2)
      L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
    end
  end
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = L2_2
  L6_2 = A0_2
  L5_2 = A0_2.get
  L7_2 = "offer_shop_red_envelope"
  L8_2 = A1_2
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L5_2(L6_2, L7_2, L8_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = L2_2
  L6_2 = A0_2
  L5_2 = A0_2.get
  L7_2 = "offer_shop_tourney_pack"
  L8_2 = A1_2
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L5_2(L6_2, L7_2, L8_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  return L2_2
end

L1_1.get_offer_shop_action = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2 or nil
  if not A1_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.get_context
    L3_2 = L3_2(L4_2)
  end
  L4_2 = A0_2.root
  L4_2 = L4_2.user
  L4_2 = L4_2.tutorial
  L4_2 = L4_2.intro
  if L4_2 < 100 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_action_name_list
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.get_action_class
    L12_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2)
    L12_2 = L10_2
    L11_2 = L10_2.process_login
    L13_2 = L3_2
    L14_2 = L9_2
    L15_2 = A2_2
    L11_2(L12_2, L13_2, L14_2, L15_2)
  end
end

L1_1.process_login = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A1_2.name
  if L3_2 ~= "clanwar" then
    L3_2 = A1_2.name
    if L3_2 ~= "festive_event" then
      L3_2 = A1_2.name
      if L3_2 ~= "hero_event" then
        L3_2 = A1_2.name
        if L3_2 ~= "titans_arena" then
          L3_2 = A1_2.name
          if L3_2 ~= "depths_chaos" then
            goto lbl_18
          end
        end
      end
    end
  end
  L3_2 = nil
  do return L3_2 end
  ::lbl_18::
  L3_2 = A1_2.active
  if not L3_2 then
    L3_2 = A1_2.start_at
    if L3_2 then
      L3_2 = A1_2.start_at
      if A2_2 < L3_2 then
        L3_2 = A1_2.start_at
        return L3_2
      end
    end
  end
  L3_2 = A1_2.name
  if L3_2 == "artifact" then
    L3_2 = A1_2.active
    if L3_2 then
      L3_2 = A1_2.end_at
      L3_2 = L3_2 - A2_2
      if 3600 <= L3_2 then
        L3_2 = A1_2.end_at
        L3_2 = L3_2 - A2_2
        return L3_2
      end
    end
  end
  L3_2 = nil
  return L3_2
end

L1_1.get_notification_time = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L4_2 = L0_1.units
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  L4_2 = L4_2.soul_stone_id
  L5_2 = A0_2.root
  L5_2 = L5_2.user
  L5_2 = L5_2.weekly_hero
  L7_2 = L5_2
  L6_2 = L5_2.was_used_recently
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L6_2 = L5_2.hero_id
    if L6_2 ~= A1_2 then
      goto lbl_21
    end
  end
  L6_2 = true
  do return L6_2 end
  ::lbl_21::
  L6_2 = {}
  L7_2 = "hero_packs"
  L8_2 = "type_s"
  L9_2 = "artifact"
  L10_2 = "high_hero_packs"
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = A0_2
    L12_2 = A0_2.get
    L14_2 = L11_2
    L15_2 = A2_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = L12_2.active
    if L13_2 then
      L13_2 = L12_2.sale_def
      if L13_2 then
        L13_2 = L12_2.sale_def
        L13_2 = L13_2.item_id
        if L13_2 == L4_2 then
          L13_2 = true
          return L13_2
        end
      end
    end
    L13_2 = L3_2.model
    L13_2 = L13_2.actions
    L13_2 = L13_2[L11_2]
    if L13_2 then
      L14_2 = L13_2.was_used_recently
      if L14_2 then
        L15_2 = L13_2
        L14_2 = L13_2.was_used_recently
        L16_2 = A1_2
        L14_2 = L14_2(L15_2, L16_2)
        if L14_2 then
          L14_2 = true
          return L14_2
        end
      end
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.get
  L9_2 = "newbie_offer"
  L10_2 = A2_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L7_2.active
  if L8_2 then
    L8_2 = L3_2.model
    L8_2 = L8_2.actions
    L8_2 = L8_2.newbie_offer
    L8_2 = L8_2.unit_id
    if L8_2 == A1_2 then
      L8_2 = true
      return L8_2
    end
  end
end

L1_1.was_hero_used_recently = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get
  L5_2 = "skin_packs"
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = A0_2.skin_packs
    L5_2 = L4_2
    L4_2 = L4_2.was_used_recently
    L6_2 = A1_2
    L7_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    if L4_2 then
      L4_2 = true
      return L4_2
    end
  end
  L4_2 = A0_2.skin_artifact
  L6_2 = L4_2
  L5_2 = L4_2.was_used_recently
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = true
    return L5_2
  end
  L5_2 = false
  return L5_2
end

L1_1.was_hero_skin_used_recently = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = 0
  L2_2 = A0_2.first_donate_bonus
  L3_2 = L2_2
  L2_2 = L2_2.get_modifier
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2 + L2_2
  L2_2 = A0_2.beginner_booster
  L3_2 = L2_2
  L2_2 = L2_2.get_modifier
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2 + L2_2
  return L1_2
end

L1_1.get_exp_modifier = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.get_exp_modifier
  L2_2 = L2_2(L3_2)
  if L2_2 == 0 then
    return A1_2
  else
    L3_2 = L2_2 * A1_2
    return L3_2
  end
end

L1_1.apply_exp_bonus = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.return_reward
  L3_2 = L2_2
  L2_2 = L2_2.unlimited_skillpoints
  L4_2 = A1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2.beginner_booster
  L5_2 = L4_2
  L4_2 = L4_2.unlimited_skillpoints
  L6_2 = A1_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = L2_2 or L6_2
  if not L2_2 then
    L6_2 = L4_2
  end
  L7_2 = math
  L7_2 = L7_2.max
  L8_2 = L3_2 or L8_2
  if not L3_2 then
    L8_2 = 0
  end
  L9_2 = L5_2 or L9_2
  if not L5_2 then
    L9_2 = 0
  end
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
  return L6_2, L7_2, L8_2, L9_2
end

L1_1.unlimited_skillpoints = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get
  L4_2 = "beginner_booster"
  L5_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.get
  L5_2 = "first_donate_bonus"
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = math
  L4_2 = L4_2.max
  L5_2 = L2_2.end_at
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = L3_2.end_at
  if not L6_2 then
    L6_2 = 0
  end
  return L4_2(L5_2, L6_2)
end

L1_1.get_exp_modifier_time = L4_1

function L4_1(A0_2, A1_2, A2_2)
end

L1_1.was_titan_used_recently = L4_1
return L1_1
