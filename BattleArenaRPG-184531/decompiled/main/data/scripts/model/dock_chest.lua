local L0_145993, L4_145997 = require, "utils.common"
L0_145993 = L0_145993(L4_145997)
L4_145997 = require
local L4_145997, L2_145995 = L4_145997("model.defs"), "model.defs"
L2_145995 = require
local L2_145995, L3_145996 = L2_145995("utils.time"), "utils.time"
L3_145996 = {}

function L3_145996.day_reset_time()
  local L0_145998, L1_145999
  L0_145998 = L1_145994.settings
  L0_145998 = L0_145998.day_reset
  L0_145998 = L0_145998 or 0
  return L0_145998
end

function L3_145996.taken_today(A0_146000, A1_146001)
  local L2_146002 = A0_146000.root:get_context()
  local L3_146003, L4_146004 = L2_146002.get_begin_of_local_day, L2_146002, A0_146000.day_reset_time
  local L5_146005 = A0_146000.day_reset_time(), A1_146001
  local L3_146003, L6_146006 = L3_146003(L4_146004, L5_146005, A1_146001), A1_146001
  L4_146004 = A0_146000.last_taken_at
  if L3_146003 > L4_146004 then
    L4_146004 = 0
    return L4_146004
  end
  L4_146004 = A0_146000.taken_during_day
  return L4_146004
end

function L3_145996.free_available(A0_146007, A1_146008)
  local L2_146009, L3_146010, L4_146011, L5_146012, L6_146013, L7_146014, L8_146015
  L2_146009 = 86400
  L3_146010 = A0_146007.def
  L4_146011 = A0_146007.last_taken_at
  L4_146011 = L4_146011 or 0
  L5_146012 = nil
  L6_146013 = nil
  if L4_146011 == 0 then
    L7_146014 = L3_146010.initial_cooldown
    L6_146013 = L7_146014 or L3_146010.cooldown
    L7_146014 = A0_146007.root
    L7_146014 = L7_146014.user
    L7_146014 = L7_146014.stats
    L7_146014 = L7_146014.created_at
    L5_146012 = A1_146008 - L7_146014
  else
    L6_146013 = L3_146010.cooldown
    L5_146012 = A1_146008 - L4_146011
  end
  L7_146014 = true
  L8_146015 = 0
  if L6_146013 > L5_146012 then
    L7_146014 = false
    L8_146015 = L6_146013 - L5_146012
  end
  if A0_146007:taken_today(A1_146008) >= L3_146010.max_in_day then
    L7_146014 = false
    local L9_146016 = A0_146007.root:get_context()
    local L10_146017 = L9_146016.get_begin_of_local_day, L9_146016, A0_146007.day_reset_time
    L10_146017 = L10_146017(L9_146016, A0_146007.day_reset_time(), A1_146008)
    local L11_146018 = math.max, L10_146017 + L2_146009
    local L12_146019 = L10_146017 + L2_146009 - A1_146008, L8_146015
    local L11_146018, L13_146020 = L11_146018(L12_146019, L8_146015), L8_146015
    L8_146015 = L11_146018
  end
  L9_146016 = L7_146014
  L10_146017 = L8_146015
  return L9_146016, L10_146017
end

function L3_145996.on_free_opened(A0_146021, A1_146022)
  local L4_146023 = A0_146021:taken_today(A1_146022)
  L4_146023 = L4_146023 + 1
  A0_146021.last_taken_at = A1_146022
  A0_146021.taken_during_day = L4_146023
end

function L3_145996.get_price(A0_146024, A1_146025, A2_146026)
  local L6_146030 = A0_146024.root.user
  L6_146030 = L6_146030.pvp_arena
  L6_146030 = L6_146030.get_current_league_level
  local L4_146028 = L6_146030, A1_146025
  local L6_146030, L4_146028, L5_146029 = L6_146030(L4_146028, A1_146025)
  L5_146029 = nil
  if A2_146026 then
    L5_146029 = A0_146024.def.level_pack_price[L4_146028] or A0_146024.def.level_pack_price[1]
  else
    L5_146029 = A0_146024.def.level_price[L4_146028] or A0_146024.def.level_price[1]
  end
  return L5_146029
end

return L3_145996
