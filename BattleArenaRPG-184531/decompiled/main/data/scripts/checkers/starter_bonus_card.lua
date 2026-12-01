local L0_82053 = require, "checkers.base"
local L0_82053, L1_82054 = L0_82053("checkers.base"), "checkers.base"
L1_82054 = require
local L1_82054, L2_82055 = L1_82054("utils.common"), "utils.common"
L2_82055 = require
local L2_82055, L3_82056 = L2_82055("model.commands"), "model.commands"
L3_82056 = require
local L3_82056, L4_82057 = L3_82056("client.context"), "client.context"
L4_82057 = require
L4_82057 = L4_82057("model.defs")
local L5_82058 = L1_82054.class, L0_82053
local L5_82058, L6_82059 = L5_82058(L0_82053), L0_82053
L5_82058.name = "starter_bonus_card"

function L6_82059(A0_82060)
  local L1_82061 = L5_82058.baseclass._init, A0_82060
  L1_82061(A0_82060)
  local L2_82062 = A0_82060
  L1_82061 = {}
  L1_82061.card_name = "ads_skip"
  L2_82062 = L4_82057.settings
  L2_82062 = L2_82062.starter_bonus_card_duration_day
  L1_82061.duration_day = L2_82062
  L2_82062 = L4_82057.settings
  L2_82062 = L2_82062.starter_bonus_card_regions
  L1_82061.regions = L2_82062
  A0_82060.card_settings = L1_82061
end

L5_82058._init = L6_82059

function L6_82059(A0_82063)
  local L1_82064
  L1_82064 = L3_82056.instance
  local L2_82065 = L2_82055.set_free_bonus_card
  L2_82065 = L2_82065({
    card_name = A0_82063.card_settings.card_name,
    duration_days = A0_82063.card_settings.duration_day
  })
  L1_82064:execute(L2_82065)
  local L5_82068 = L1_82064.execute
  L5_82068 = log
  L5_82068 = L5_82068.info
  L5_82068("[StarterBonus] STARTED")
  local L4_82067 = "[StarterBonus] STARTED"
  A0_82063.triggered = false
end

L5_82058.present = L6_82059

function L6_82059(A0_82069, A1_82070, A2_82071)
  L5_82058.baseclass.process(A0_82069, A1_82070, A2_82071)
  local L6_82075 = L5_82058.baseclass.process
  L6_82075 = A1_82070.get_platform
  L6_82075 = L6_82075(A1_82070)
  if L6_82075 ~= "android" then
    return
  end
  L6_82075 = A1_82070.model
  L6_82075 = L6_82075.user
  if L6_82075.tutorial.intro < 100 then
    return
  end
  local L4_82073, L5_82074 = A1_82070:server_time(), A1_82070
  L5_82074 = A0_82069.card_settings
  L5_82074 = L5_82074.card_name
  local L7_82076 = A1_82070.model.bonus_cards, A1_82070.model.bonus_cards.get, A1_82070.model.bonus_cards, L5_82074
  local L8_82077, L9_82078 = A1_82070.model.bonus_cards:get(L5_82074), L7_82076.is_active, L7_82076, L5_82074
  L9_82078 = L9_82078(L7_82076, L5_82074, L4_82073)
  if (L8_82077 and L8_82077.starter_bonus or 0) == 2 then
    return
  end
  if not L9_82078 then
    local L10_82079 = L8_82077 and L8_82077.starter_bonus or 0, L6_82075:get_region()
    local L11_82080, L12_82081 = L6_82075:get_region(), A0_82069.is_region_allowed, A0_82069, L6_82075:get_region()
    L12_82081 = L12_82081(A0_82069, L6_82075:get_region(), A0_82069.card_settings.regions)
    if L10_82079 == 0 and (L8_82077 and L8_82077.expire_at or 0) == 0 and L6_82075.team.level == 1 and L12_82081 then
      A0_82069.triggered = true
      return
    end
    if L10_82079 == 1 then
      A0_82069.triggered = true
      local L13_82082 = L8_82077 and L8_82077.expire_at or 0, log.info, "[StarterBonus] Triggered: Extension Check"
      log.info("[StarterBonus] Triggered: Extension Check")
      local L14_82083 = log.info
      return
    end
  end
end

L5_82058.process = L6_82059

function L6_82059(A0_82084, A1_82085, A2_82086)
  if not A1_82085 or not A2_82086 then
    do return false end
    local L3_82087 = false
  end
  L3_82087 = L1_82054.is_element_in_table
  local L4_82088 = A2_82086, A1_82085
  local L3_82087, L5_82089 = L3_82087(L4_82088, A1_82085), A1_82085
  if L3_82087 then
    L3_82087 = true
    return L3_82087
  end
  L3_82087 = false
  return L3_82087
end

L5_82058.is_region_allowed = L6_82059
return L5_82058
