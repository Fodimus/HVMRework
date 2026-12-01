local L0_139987, L7_139994 = require, "utils.common"
L0_139987 = L0_139987(L7_139994)
L7_139994 = require
local L7_139994, L2_139989 = L7_139994("model.commands.base"), "model.commands.base"
L2_139989 = require
local L2_139989, L3_139990 = L2_139989("model.defs"), "model.defs"
L3_139990 = require
local L3_139990, L4_139991 = L3_139990("model.hero"), "model.hero"
L4_139991 = require
L4_139991 = L4_139991("utils.unit_utils")
local L5_139992 = L0_139987.class, L7_139994
local L5_139992, L6_139993 = L5_139992(L7_139994), L7_139994
L6_139993 = {}
L6_139993.unit_id = {type = "number"}
L6_139993.buy_essence = {type = "boolean"}
L5_139992.arguments_def = L6_139993

function L6_139993(A0_139995, A1_139996)
  local L3_139997 = L5_139992.baseclass._init, A0_139995, "update_unit_potential"
  local L4_139998 = A0_139995, "update_unit_potential", A1_139996
  L3_139997(L4_139998, "update_unit_potential", A1_139996)
  local L5_139999 = "update_unit_potential"
end

L5_139992._init = L6_139993

function L6_139993(A0_140000, A1_140001)
  local L2_140002, L3_140003
  L2_140002 = A0_140000.args
  local L2_140002, L10_140010, L11_140011 = L2_140002.unit_id, nil, nil
  L3_140003 = A1_140001.ds
  L3_140003 = L3_140003.heroes
  L3_140003 = L3_140003[L2_140002]
  L10_140010 = L3_139990.check_hero_exist
  L11_140011 = A1_140001
  L10_140010(L11_140011, L2_140002)
  L11_140011 = L3_140003
  L10_140010 = L3_140003.dump
  L10_140010 = L10_140010(L11_140011)
  L11_140011 = L4_139991.calc_hero_max_potential
  local L11_140011, L6_140006 = L11_140011(L10_140010), L10_140010
  L6_140006 = L10_140010.potential
  if L11_140011 <= L6_140006 then
    local L7_140007 = A0_140000.throw, "max level"
    L7_140007("max level")
  end
  L7_140007 = L2_139989.hero_potential
  L7_140007 = L7_140007.by_level
  L7_140007 = L7_140007[L6_140006 + 1]
  if not L7_140007 then
    A0_140000.throw("update_def not found")
  end
  if not L7_140007.points or not L7_140007.price then
    local L8_140008 = A0_140000.throw, "limit level"
    L8_140008("limit level")
    local L9_140009 = "limit level"
  end
  L8_140008 = L7_140007.price
  L9_140009 = A1_140001.ds
  L9_140009 = L9_140009.user
  if L8_140008 > L9_140009.resources.essence then
    if A0_140000.args.buy_essence then
      L8_140008 = L9_140009.resources.essence, A0_140000.args.buy_essence, L8_140008 - L9_140009.resources.essence, (L8_140008 - L9_140009.resources.essence) * L2_139989.units_settings.essence_by_gems_price, L9_140009:spend_gems((L8_140008 - L9_140009.resources.essence) * L2_139989.units_settings.essence_by_gems_price, A0_140000)
      local L18_140018 = L9_140009.resources.essence
      local L19_140019 = A0_140000.args.buy_essence
      repeat
        do break end -- pseudo-goto
        A0_140000.throw("need more resources")
      until true
    end
  end
  L9_140009:spend_essence(L8_140008, A0_140000)
  A0_140000:emmit_stat_event("spent", {
    "improve_bonus_hit",
    k1 = A0_140000.args.unit_id,
    type = "essence",
    count = L8_140008,
    n1 = L6_140006 + 1,
    value = L9_140009.resources.essence
  })
  L3_140003:up_potential()
  L9_140009:up_potential(1)
  local L14_140014 = A0_140000.emmit_quest_event, A0_140000, "event_upgrade_unit_potential", {count = 1}
  L14_140014(A0_140000, "event_upgrade_unit_potential", {count = 1})
  local L15_140015 = A0_140000
end

L5_139992.execute_impl = L6_139993
return L5_139992
