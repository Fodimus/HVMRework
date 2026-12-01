local L0_114118 = require, "utils.time"
local L0_114118, L1_114119 = L0_114118("utils.time"), "utils.time"
L1_114119 = require
local L1_114119, L2_114120 = L1_114119("model.defs"), "model.defs"
L2_114120 = require
local L2_114120, L3_114121 = L2_114120("model.actions.simple"), "model.actions.simple"
L3_114121 = require
L3_114121 = L3_114121("utils.common")
local L4_114122 = L3_114121.class, L2_114120
local L4_114122, L5_114123 = L4_114122(L2_114120), L2_114120
L4_114122.name = "newbie_offer"

function L5_114123()
  local L0_114124, L1_114125
  L0_114124 = L1_114119.settings
  L0_114124 = L0_114124.day_reset
  L0_114124 = L0_114124 or 0
  return L0_114124
end

L4_114122.day_reset_time = L5_114123

function L5_114123(A0_114126, A1_114127)
  local L2_114128 = A0_114126:get_def()
  local L3_114129, L4_114130 = A0_114126.is_active, A0_114126, A1_114127
  local L3_114129, L5_114131 = L3_114129(L4_114130, A1_114127), A1_114127
  if L3_114129 then
    L3_114129 = {}
    L4_114130 = L2_114128.name
    L3_114129.name = L4_114130
    L3_114129.def = L2_114128
    L3_114129.mul = 1
    L3_114129.active = true
    L4_114130 = A0_114126.started_at
    L3_114129.start_at = L4_114130
    L4_114130 = A0_114126.started_at
    L5_114131 = L2_114128.length
    L4_114130 = L4_114130 + L5_114131
    L3_114129.end_at = L4_114130
    return L3_114129
  else
    L3_114129 = {}
    L4_114130 = L2_114128.name
    L3_114129.name = L4_114130
    L3_114129.def = L2_114128
    L3_114129.mul = 1
    L3_114129.active = false
    return L3_114129
  end
end

L4_114122.get_info = L5_114123

function L5_114123(A0_114132, A1_114133)
  if A0_114132.variant_id and A0_114132.variant_id > 0 then
    return false
  end
  local L2_114134, L3_114135 = A0_114132.root.newbie_subscriptions.is_active, A0_114132.root.newbie_subscriptions, A1_114133
  local L2_114134, L4_114136 = L2_114134(L3_114135, A1_114133), A1_114133
  if L2_114134 then
    L2_114134 = false
    return L2_114134
  end
  L2_114134 = L1_114119.actions
  L2_114134 = L2_114134.by_name
  L2_114134 = L2_114134.newbie_offer
  if not L2_114134 then
    L3_114135 = false
    return L3_114135
  end
  L3_114135 = A0_114132.started_at
  if L3_114135 <= 0 then
    L3_114135 = false
    return L3_114135
  end
  L3_114135 = A0_114132.started_at
  L3_114135 = A1_114133 >= L3_114135
  return L3_114135
end

L4_114122.is_active = L5_114123

function L5_114123(A0_114137)
  local L1_114138, L2_114139, L3_114140
  L1_114138 = A0_114137.variant_id
  if L1_114138 then
    L1_114138 = A0_114137.variant_id
    if L1_114138 ~= 0 then
      goto lbl_9
    end
  end
  L1_114138 = false
  do return L1_114138 end
  ::lbl_9::
  L1_114138 = A0_114137.reward_taken
  L2_114139 = L1_114119.newbie_offer
  L2_114139 = L2_114139.by_id
  L3_114140 = A0_114137.variant_id
  L2_114139 = L2_114139[L3_114140]
  L2_114139 = L2_114139.rewards
  L2_114139 = L2_114139.by_day_sorted
  L2_114139 = #L2_114139
  L1_114138 = L1_114138 < L2_114139
  return L1_114138
end

L4_114122.daily_rewards_period = L5_114123

function L5_114123(A0_114141, A1_114142)
  local L3_114144, L4_114145 = A0_114141.variant_id, nil
  if A0_114141.variant_id then
    L3_114144 = A0_114141.variant_id
    if L3_114144 ~= 0 then
      goto lbl_9
    end
  end
  L3_114144 = false
  do return L3_114144 end
  ::lbl_9::
  L3_114144 = L4_114122.day_reset_time
  L3_114144 = L3_114144()
  L4_114145 = A0_114141.root
  L4_114145 = L4_114145.user
  L4_114145 = L4_114145.stats
  L4_114145 = L4_114145.tz
  local L5_114146 = L0_114118.day_of_time(A1_114142 + L4_114145 - L3_114144)
  local L6_114147 = L0_114118.day_of_time(A0_114141.last_reward_taken_at + L4_114145 - L3_114144)
  L5_114146 = L5_114146 > L6_114147
  return L5_114146
end

L4_114122.daily_reward_available = L5_114123

function L5_114123(A0_114148, A1_114149)
  local L2_114150, L3_114151, L4_114152
  L2_114150 = A0_114148.started_at
  if L2_114150 then
    L2_114150 = A0_114148.started_at
    if 0 < L2_114150 then
      L2_114150 = false
      return L2_114150
    end
  end
  L2_114150 = A0_114148.root
  L2_114150 = L2_114150.user
  L2_114150 = L2_114150.team
  L2_114150 = L2_114150.level
  L3_114151 = L1_114119.settings
  L3_114151 = L3_114151.newbie_offer_max_level
  if L2_114150 > L3_114151 then
    L2_114150 = false
    return L2_114150
  end
  L2_114150 = A0_114148.root
  L2_114150 = L2_114150.user
  L2_114150 = L2_114150.tutorial
  L2_114150 = L2_114150.intro
  if L2_114150 < 100 then
    L2_114150 = false
    return L2_114150
  end
  L2_114150 = L1_114119.action_settings
  L2_114150 = L2_114150.newbie_offer_alternate_available
  if L2_114150 then
    L2_114150 = false
    return L2_114150
  end
  L2_114150 = L1_114119.action_settings
  L2_114150 = L2_114150.newbie_packs_available
  if L2_114150 then
    L2_114150 = false
    return L2_114150
  end
  L2_114150 = A0_114148.root
  L2_114150 = L2_114150.actions
  L2_114150 = L2_114150.newbie_packs
  if L2_114150 then
    L3_114151 = L2_114150.started_at
    if L3_114151 then
      L3_114151 = L2_114150.started_at
      if 0 < L3_114151 then
        L3_114151 = false
        return L3_114151
      end
    end
  end
  L3_114151 = A0_114148.root
  L3_114151 = L3_114151.actions
  L3_114151 = L3_114151.newbie_offer_alternate
  if L3_114151 then
    L4_114152 = L3_114151.started_at
    if L4_114152 then
      L4_114152 = L3_114151.started_at
      if 0 < L4_114152 then
        L4_114152 = false
        return L4_114152
      end
    end
  end
  L4_114152 = true
  return L4_114152
end

L4_114122.need_start = L5_114123

function L5_114123(A0_114153, A1_114154)
  local L2_114155, L3_114156 = A0_114153.root:get_context(), A0_114153.root
  L3_114156 = L1_114119.actions
  L3_114156 = L3_114156.by_name
  L3_114156 = L3_114156.newbie_offer
  A0_114153.started_at = A1_114154
  local L4_114157, L5_114158 = L2_114155.rand.random_element, L2_114155.rand, L1_114119
  local L7_114160 = L1_114119.get_action_extra_data, L1_114119, L3_114156
  local L7_114160, L8_114161 = L7_114160(L1_114119, L3_114156), L1_114119
  L7_114160 = L7_114160 or {}
  L4_114157 = L4_114157(L5_114158, L7_114160)
  A0_114153.unit_id = L4_114157
end

L4_114122.start = L5_114123
return L4_114122
