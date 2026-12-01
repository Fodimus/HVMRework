local L0_114162 = require, "utils.time"
local L0_114162, L1_114163 = L0_114162("utils.time"), "utils.time"
L1_114163 = require
local L1_114163, L2_114164 = L1_114163("model.defs"), "model.defs"
L2_114164 = require
local L2_114164, L3_114165 = L2_114164("model.actions.simple"), "model.actions.simple"
L3_114165 = require
L3_114165 = L3_114165("utils.common")
local L4_114166 = L3_114165.class, L2_114164
local L4_114166, L5_114167 = L4_114166(L2_114164), L2_114164
L4_114166.name = "newbie_offer_alternate"

function L5_114167(A0_114168, A1_114169)
  local L2_114170 = A0_114168:get_def()
  local L3_114171 = A0_114168.is_active, A0_114168, A1_114169
  L3_114171 = L3_114171(A0_114168, A1_114169)
  if L3_114171 then
    L3_114171 = {}
    L3_114171.name = L2_114170.name
    L3_114171.def = L2_114170
    L3_114171.mul = 1
    L3_114171.active = true
    L3_114171.start_at = A0_114168.started_at
    L3_114171.end_at = A0_114168.started_at + L2_114170.length
    return L3_114171
  else
    L3_114171 = {}
    L3_114171.name = L2_114170.name
    L3_114171.def = L2_114170
    L3_114171.mul = 1
    L3_114171.active = false
    local L4_114172, L5_114173 = A0_114168.root.newbie_alternate_subscriptions.is_active, A0_114168.root.newbie_alternate_subscriptions, A1_114169
    local L4_114172, L6_114174 = L4_114172(L5_114173, A1_114169), A1_114169
    L3_114171.subscription = L4_114172
    return L3_114171
  end
end

L4_114166.get_info = L5_114167

function L5_114167(A0_114175, A1_114176)
  local L2_114177, L3_114178 = A0_114175.root.newbie_alternate_subscriptions.is_active, A0_114175.root.newbie_alternate_subscriptions, A1_114176
  local L2_114177, L4_114179 = L2_114177(L3_114178, A1_114176), A1_114176
  if L2_114177 then
    L2_114177 = false
    return L2_114177
  end
  L2_114177 = L1_114163.actions
  L2_114177 = L2_114177.by_name
  L2_114177 = L2_114177.newbie_offer_alternate
  if not L2_114177 then
    L3_114178 = false
    return L3_114178
  end
  L3_114178 = A0_114175.started_at
  L3_114178 = A1_114176 >= L3_114178
  return L3_114178
end

L4_114166.is_active = L5_114167

function L5_114167(A0_114180, A1_114181)
  local L2_114182, L3_114183, L4_114184
  L2_114182 = A0_114180.started_at
  if L2_114182 then
    L2_114182 = A0_114180.started_at
    if 0 < L2_114182 then
      L2_114182 = false
      return L2_114182
    end
  end
  L2_114182 = A0_114180.root
  L2_114182 = L2_114182.user
  L2_114182 = L2_114182.team
  L2_114182 = L2_114182.level
  L3_114183 = L1_114163.settings
  L3_114183 = L3_114183.newbie_offer_max_level
  if L2_114182 > L3_114183 then
    L2_114182 = false
    return L2_114182
  end
  L2_114182 = A0_114180.root
  L2_114182 = L2_114182.user
  L2_114182 = L2_114182.tutorial
  L2_114182 = L2_114182.intro
  if L2_114182 < 100 then
    L2_114182 = false
    return L2_114182
  end
  L2_114182 = L1_114163.action_settings
  L2_114182 = L2_114182.newbie_offer_alternate_available
  if not L2_114182 then
    L2_114182 = false
    return L2_114182
  end
  L2_114182 = L1_114163.action_settings
  L2_114182 = L2_114182.newbie_packs_available
  if L2_114182 then
    L2_114182 = false
    return L2_114182
  end
  L2_114182 = A0_114180.root
  L2_114182 = L2_114182.actions
  L2_114182 = L2_114182.newbie_packs
  if L2_114182 then
    L3_114183 = L2_114182.started_at
    if L3_114183 then
      L3_114183 = L2_114182.started_at
      if 0 < L3_114183 then
        L3_114183 = false
        return L3_114183
      end
    end
  end
  L3_114183 = A0_114180.root
  L3_114183 = L3_114183.actions
  L3_114183 = L3_114183.newbie_offer
  if L3_114183 then
    L4_114184 = L3_114183.started_at
    if L4_114184 then
      L4_114184 = L3_114183.started_at
      if 0 < L4_114184 then
        L4_114184 = false
        return L4_114184
      end
    end
  end
  L4_114184 = true
  return L4_114184
end

L4_114166.need_start = L5_114167

function L5_114167(A0_114185, A1_114186, A2_114187)
  local L3_114188 = A0_114185:get_def()
  local L4_114189 = L1_114163.get_action_extra_data, L1_114163, L3_114188
  L4_114189 = L4_114189(L1_114163, L3_114188)
  if L4_114189 then
    A0_114185.started_at = A1_114186.exec_time
    A0_114185.soul_stone = L4_114189.soul_stone
    A0_114185.skin = L4_114189.skin
  else
    local L5_114190 = A2_114187.throw, "no extra data for newbie_offer_alternate"
    L5_114190("no extra data for newbie_offer_alternate")
    local L6_114191 = "no extra data for newbie_offer_alternate"
  end
end

L4_114166.start = L5_114167
return L4_114166
