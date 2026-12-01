local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.time"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.battle.hero"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.hero"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.pet"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.titan"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.battle.pet"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.battle.titan"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.player_limits_class"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "utils.unit_utils"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L13_1 = L13_1()
L14_1 = "available"

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2._ctx = A1_2
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.get_user_profile_data
  L4_2 = "new_relics"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._new_relics = L2_2
  L2_2 = A0_2._new_relics
  if not L2_2 then
    L2_2 = {}
    A0_2._new_relics = L2_2
    L2_2 = A0_2._ctx
    L3_2 = L2_2
    L2_2 = L2_2.set_user_profile_data
    L4_2 = "new_relics"
    L5_2 = A0_2._new_relics
    L2_2(L3_2, L4_2, L5_2)
  end
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.get_user_profile_data
  L4_2 = "new_titans_relics"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._new_titans_relics = L2_2
  L2_2 = A0_2._new_titans_relics
  if not L2_2 then
    L2_2 = {}
    A0_2._new_titans_relics = L2_2
    L2_2 = A0_2._ctx
    L3_2 = L2_2
    L2_2 = L2_2.set_user_profile_data
    L4_2 = "new_titans_relics"
    L5_2 = A0_2._new_titans_relics
    L2_2(L3_2, L4_2, L5_2)
  end
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.get_user_profile_data
  L4_2 = "skins_for_heroes"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._new_skins = L2_2
  L2_2 = A0_2._new_skins
  if not L2_2 then
    L2_2 = {}
    A0_2._new_skins = L2_2
    L2_2 = A0_2._ctx
    L3_2 = L2_2
    L2_2 = L2_2.set_user_profile_data
    L4_2 = "skins_for_heroes"
    L5_2 = A0_2._new_skins
    L2_2(L3_2, L4_2, L5_2)
  end
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.get_user_profile_data
  L4_2 = "new_runes"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._new_runes = L2_2
  L2_2 = A0_2._new_runes
  if not L2_2 then
    L2_2 = {}
    A0_2._new_runes = L2_2
    L2_2 = A0_2._ctx
    L3_2 = L2_2
    L2_2 = L2_2.set_user_profile_data
    L4_2 = "new_runes"
    L5_2 = A0_2._new_runes
    L2_2(L3_2, L4_2, L5_2)
  end
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.get_user_profile_data
  L4_2 = "new_titans_runes"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._new_titans_runes = L2_2
  L2_2 = A0_2._new_titans_runes
  if not L2_2 then
    L2_2 = {}
    A0_2._new_titans_runes = L2_2
    L2_2 = A0_2._ctx
    L3_2 = L2_2
    L2_2 = L2_2.set_user_profile_data
    L4_2 = "new_titans_runes"
    L5_2 = A0_2._new_titans_runes
    L2_2(L3_2, L4_2, L5_2)
  end
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.get_user_profile_data
  L4_2 = "skins_for_titans"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._new_titans_skins = L2_2
  L2_2 = A0_2._new_titans_skins
  if not L2_2 then
    L2_2 = {}
    A0_2._new_titans_skins = L2_2
    L2_2 = A0_2._ctx
    L3_2 = L2_2
    L2_2 = L2_2.set_user_profile_data
    L4_2 = "skins_for_titans"
    L5_2 = A0_2._new_titans_skins
    L2_2(L3_2, L4_2, L5_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.reset_cache
  L2_2(L3_2)
end

L13_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = L14_1
  L3_2 = "load_world"
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_new_relic
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_new_skin
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_new_rune
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_new_titans_rune
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_new_titans_relic
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.reset_cache
  L1_2(L2_2)
end

L13_1.load_world = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2._new_relics
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2._ctx
    L7_2 = L7_2.model
    L7_2 = L7_2.inventory
    L7_2 = L7_2.parse_relic
    L8_2 = L5_2
    L7_2, L8_2 = L7_2(L8_2)
    if not L7_2 then
      L9_2 = log
      L9_2 = L9_2.debug
      L10_2 = L14_1
      L11_2 = "failed parse"
      L12_2 = L5_2
      L9_2(L10_2, L11_2, L12_2)
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L1_2
      L11_2 = L5_2
      L9_2(L10_2, L11_2)
    else
      L9_2 = L1_1.relics
      L9_2 = L9_2.by_id
      L9_2 = L9_2[L7_2]
      if not L9_2 then
        L9_2 = log
        L9_2 = L9_2.debug
        L10_2 = L14_1
        L11_2 = "not found def"
        L12_2 = L5_2
        L13_2 = L7_2
        L9_2(L10_2, L11_2, L12_2, L13_2)
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L1_2
        L11_2 = L5_2
        L9_2(L10_2, L11_2)
      else
        L9_2 = A0_2._ctx
        L9_2 = L9_2.model
        L9_2 = L9_2.inventory
        L10_2 = L9_2
        L9_2 = L9_2.get_relic_count
        L11_2 = L7_2
        L12_2 = L8_2
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        if L9_2 == 0 then
          L10_2 = log
          L10_2 = L10_2.debug
          L11_2 = L14_1
          L12_2 = "zero cnt"
          L13_2 = L5_2
          L14_2 = L7_2
          L15_2 = L8_2
          L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = L1_2
          L12_2 = L5_2
          L10_2(L11_2, L12_2)
        end
      end
    end
  end
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2._new_relics
    L7_2[L6_2] = nil
  end
end

L13_1.check_new_relic = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2._new_skins
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if L6_2 then
      L7_2 = tonumber
      L8_2 = L5_2
      L7_2 = L7_2(L8_2)
      L8_2 = L1_1.skins
      L8_2 = L8_2.by_id
      L8_2 = L8_2[L7_2]
      if not L8_2 then
        L9_2 = log
        L9_2 = L9_2.debug
        L10_2 = L14_1
        L11_2 = "not found skin def for "
        L12_2 = L7_2
        L9_2(L10_2, L11_2, L12_2)
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L1_2
        L11_2 = L5_2
        L9_2(L10_2, L11_2)
      else
        L9_2 = A0_2._ctx
        L9_2 = L9_2.model
        L9_2 = L9_2.heroes
        L10_2 = L8_2.hero_id
        L9_2 = L9_2[L10_2]
        L11_2 = L9_2
        L10_2 = L9_2.get_skin_level
        L12_2 = L7_2
        L10_2 = L10_2(L11_2, L12_2)
        if L10_2 == 0 then
          L11_2 = log
          L11_2 = L11_2.debug
          L12_2 = L14_1
          L13_2 = "skin is lock "
          L14_2 = L7_2
          L11_2(L12_2, L13_2, L14_2)
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = L1_2
          L13_2 = L5_2
          L11_2(L12_2, L13_2)
        end
      end
    else
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L1_2
      L9_2 = L5_2
      L7_2(L8_2, L9_2)
    end
  end
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2._new_skins
    L7_2[L6_2] = nil
  end
  L2_2 = {}
  L1_2 = L2_2
  L2_2 = pairs
  L3_2 = A0_2._new_titans_skins
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if L6_2 then
      L7_2 = tonumber
      L8_2 = L5_2
      L7_2 = L7_2(L8_2)
      L8_2 = L1_1.titans_skins
      L8_2 = L8_2.by_id
      L8_2 = L8_2[L7_2]
      if not L8_2 then
        L9_2 = log
        L9_2 = L9_2.debug
        L10_2 = L14_1
        L11_2 = "not found titan skin def for "
        L12_2 = L7_2
        L9_2(L10_2, L11_2, L12_2)
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L1_2
        L11_2 = L5_2
        L9_2(L10_2, L11_2)
      else
        L9_2 = A0_2._ctx
        L9_2 = L9_2.model
        L9_2 = L9_2.titans
        L10_2 = L8_2.hero_id
        L9_2 = L9_2[L10_2]
        L11_2 = L9_2
        L10_2 = L9_2.get_skin_level
        L12_2 = L7_2
        L10_2 = L10_2(L11_2, L12_2)
        if L10_2 == 0 then
          L11_2 = log
          L11_2 = L11_2.debug
          L12_2 = L14_1
          L13_2 = "skin is lock "
          L14_2 = L7_2
          L11_2(L12_2, L13_2, L14_2)
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = L1_2
          L13_2 = L5_2
          L11_2(L12_2, L13_2)
        end
      end
    else
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L1_2
      L9_2 = L5_2
      L7_2(L8_2, L9_2)
    end
  end
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2._new_titans_skins
    L7_2[L6_2] = nil
  end
end

L13_1.check_new_skin = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2._new_runes
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2._ctx
    L7_2 = L7_2.model
    L7_2 = L7_2.inventory
    L7_2 = L7_2.parse_rune
    L8_2 = L5_2
    L7_2, L8_2 = L7_2(L8_2)
    if not L7_2 then
      L9_2 = log
      L9_2 = L9_2.debug
      L10_2 = L14_1
      L11_2 = "failed parse"
      L12_2 = L5_2
      L9_2(L10_2, L11_2, L12_2)
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L1_2
      L11_2 = L5_2
      L9_2(L10_2, L11_2)
    else
      L9_2 = L1_1.runes
      L9_2 = L9_2.by_id
      L9_2 = L9_2[L7_2]
      if not L9_2 then
        L9_2 = log
        L9_2 = L9_2.debug
        L10_2 = L14_1
        L11_2 = "not found def"
        L12_2 = L5_2
        L13_2 = L7_2
        L9_2(L10_2, L11_2, L12_2, L13_2)
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L1_2
        L11_2 = L5_2
        L9_2(L10_2, L11_2)
      else
        L9_2 = A0_2._ctx
        L9_2 = L9_2.model
        L9_2 = L9_2.inventory
        L10_2 = L9_2
        L9_2 = L9_2.get_rune_count
        L11_2 = L7_2
        L12_2 = L8_2
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        if L9_2 == 0 then
          L10_2 = log
          L10_2 = L10_2.debug
          L11_2 = L14_1
          L12_2 = "zero cnt"
          L13_2 = L5_2
          L14_2 = L7_2
          L15_2 = L8_2
          L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = L1_2
          L12_2 = L5_2
          L10_2(L11_2, L12_2)
        end
      end
    end
  end
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2._new_runes
    L7_2[L6_2] = nil
  end
end

L13_1.check_new_rune = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2._new_titans_runes
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2._ctx
    L7_2 = L7_2.model
    L7_2 = L7_2.inventory
    L7_2 = L7_2.parse_rune
    L8_2 = L5_2
    L7_2, L8_2 = L7_2(L8_2)
    if not L7_2 then
      L9_2 = log
      L9_2 = L9_2.debug
      L10_2 = L14_1
      L11_2 = "failed parse"
      L12_2 = L5_2
      L9_2(L10_2, L11_2, L12_2)
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L1_2
      L11_2 = L5_2
      L9_2(L10_2, L11_2)
    else
      L9_2 = L1_1.titans_runes
      L9_2 = L9_2.by_id
      L9_2 = L9_2[L7_2]
      if not L9_2 then
        L9_2 = log
        L9_2 = L9_2.debug
        L10_2 = L14_1
        L11_2 = "not found def"
        L12_2 = L5_2
        L13_2 = L7_2
        L9_2(L10_2, L11_2, L12_2, L13_2)
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L1_2
        L11_2 = L5_2
        L9_2(L10_2, L11_2)
      else
        L9_2 = A0_2._ctx
        L9_2 = L9_2.model
        L9_2 = L9_2.inventory
        L10_2 = L9_2
        L9_2 = L9_2.get_titans_rune_count
        L11_2 = L7_2
        L12_2 = L8_2
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        if L9_2 == 0 then
          L10_2 = log
          L10_2 = L10_2.debug
          L11_2 = L14_1
          L12_2 = "zero cnt"
          L13_2 = L5_2
          L14_2 = L7_2
          L15_2 = L8_2
          L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = L1_2
          L12_2 = L5_2
          L10_2(L11_2, L12_2)
        end
      end
    end
  end
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2._new_titans_runes
    L7_2[L6_2] = nil
  end
end

L13_1.check_new_titans_rune = L15_1
L15_1 = {}
L16_1 = "equip1_id"
L17_1 = "equip2_id"
L18_1 = "equip3_id"
L19_1 = "equip4_id"
L20_1 = "equip5_id"
L21_1 = "equip6_id"
L15_1[1] = L16_1
L15_1[2] = L17_1
L15_1[3] = L18_1
L15_1[4] = L19_1
L15_1[5] = L20_1
L15_1[6] = L21_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2
  L2_2 = A1_2.get_equip_info
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = {}
  L5_2 = 1
  L6_2 = 6
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L15_1[L8_2]
    L10_2 = L2_2[L9_2]
    L12_2 = A1_2
    L11_2 = A1_2.get_equip_id
    L13_2 = L8_2
    L11_2 = L11_2(L12_2, L13_2)
    if L10_2 and L10_2 ~= 0 and L11_2 == 0 then
      L12_2 = L1_1.items
      L12_2 = L12_2.by_id
      L12_2 = L12_2[L10_2]
      L13_2 = A0_2._ctx
      L13_2 = L13_2.model
      L13_2 = L13_2.inventory
      L13_2 = L13_2.items
      L13_2 = L13_2[L10_2]
      if not L13_2 then
        L13_2 = 0
      end
      if L13_2 then
        L14_2 = L12_2.level
        L15_2 = A1_2.level
        if L14_2 <= L15_2 then
          L14_2 = L4_2[L10_2]
          if not L14_2 then
            L14_2 = 0
          end
          L14_2 = L13_2 - L14_2
          if 0 < L14_2 then
            L14_2 = L4_2[L10_2]
            if not L14_2 then
              L14_2 = 0
            end
            L14_2 = L14_2 + 1
            L4_2[L10_2] = L14_2
            L14_2 = #L3_2
            L14_2 = L14_2 + 1
            L3_2[L14_2] = L10_2
          end
        end
      end
    end
  end
  return L3_2
end

L13_1.get_all_available_equip = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A1_2
  L2_2 = A1_2.get_equip_info
  L2_2 = L2_2(L3_2)
  L3_2 = 1
  L4_2 = 6
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L15_1[L6_2]
    L8_2 = L2_2[L7_2]
    L10_2 = A1_2
    L9_2 = A1_2.get_equip_id
    L11_2 = L6_2
    L9_2 = L9_2(L10_2, L11_2)
    if L8_2 and L8_2 ~= 0 and L9_2 == 0 then
      L10_2 = L1_1.items
      L10_2 = L10_2.by_id
      L10_2 = L10_2[L8_2]
      L12_2 = A0_2
      L11_2 = A0_2.get_equip_info
      L13_2 = L8_2
      L11_2 = L11_2(L12_2, L13_2)
      if L11_2 then
        L12_2 = L10_2.level
        L13_2 = A1_2.level
        if L12_2 <= L13_2 then
          return L6_2
        end
      end
    end
  end
  L3_2 = nil
  return L3_2
end

L13_1.get_first_available_equip = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2
  L2_2 = A1_2.get_equip_info
  L2_2 = L2_2(L3_2)
  L3_2 = 1
  L4_2 = 6
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L15_1[L6_2]
    L8_2 = L2_2[L7_2]
    L10_2 = A1_2
    L9_2 = A1_2.get_equip_id
    L11_2 = L6_2
    L9_2 = L9_2(L10_2, L11_2)
    if L8_2 and L8_2 ~= 0 and L9_2 == 0 then
      L10_2 = false
      return L10_2
    end
  end
  L3_2 = true
  return L3_2
end

L13_1.is_ready_to_improve = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2._caches
  L2_2 = L2_2.hero_equip
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = L2_2[1]
    return L3_2
  end
  L4_2 = A1_2
  L3_2 = A1_2.get_equip_info
  L3_2 = L3_2(L4_2)
  L4_2 = 0
  L5_2 = 1
  L6_2 = 6
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L15_1[L8_2]
    L10_2 = L3_2[L9_2]
    L12_2 = A1_2
    L11_2 = A1_2.get_equip_id
    L13_2 = L8_2
    L11_2 = L11_2(L12_2, L13_2)
    if L10_2 and L10_2 ~= 0 then
      if L11_2 == 0 then
        L12_2 = L1_1.items
        L12_2 = L12_2.by_id
        L12_2 = L12_2[L10_2]
        L14_2 = A0_2
        L13_2 = A0_2.get_equip_info
        L15_2 = L10_2
        L13_2, L14_2 = L13_2(L14_2, L15_2)
        if L13_2 or L14_2 then
          L15_2 = L12_2.level
          L16_2 = A1_2.level
          if L15_2 <= L16_2 then
            L15_2 = A0_2._caches
            L15_2 = L15_2.hero_equip
            L16_2 = A1_2.id
            L17_2 = {}
            L18_2 = true
            L17_2[1] = L18_2
            L15_2[L16_2] = L17_2
            L15_2 = true
            return L15_2
          end
        end
      else
        L4_2 = L4_2 + 1
      end
    else
    end
  end
  if L4_2 == 6 then
    L5_2 = A1_2.rank
    L6_2 = L2_1.max_promote_level
    if L5_2 < L6_2 then
      L5_2 = A0_2._caches
      L5_2 = L5_2.hero_equip
      L6_2 = A1_2.id
      L7_2 = {}
      L8_2 = true
      L9_2 = true
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L5_2[L6_2] = L7_2
      L5_2 = true
      return L5_2
    end
  end
  L5_2 = A0_2._caches
  L5_2 = L5_2.hero_equip
  L6_2 = A1_2.id
  L7_2 = {}
  L8_2 = false
  L7_2[1] = L8_2
  L5_2[L6_2] = L7_2
  L5_2 = false
  return L5_2
end

L13_1.has_equip_for_hero = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2
  L2_2 = A0_2.has_equip_for_hero
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = true
    return L2_2
  end
  L3_2 = A1_2
  L2_2 = A1_2.get_equip_info
  L2_2 = L2_2(L3_2)
  L3_2 = 1
  L4_2 = 6
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L15_1[L6_2]
    L8_2 = L2_2[L7_2]
    L10_2 = A1_2
    L9_2 = A1_2.get_equip_id
    L11_2 = L6_2
    L9_2 = L9_2(L10_2, L11_2)
    if L8_2 and L8_2 ~= 0 and L9_2 == 0 then
      L10_2 = L1_1.items
      L10_2 = L10_2.by_id
      L10_2 = L10_2[L8_2]
      L12_2 = A0_2
      L11_2 = A0_2.get_equip_info
      L13_2 = L8_2
      L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
      if L13_2 then
        L14_2 = L10_2.level
        L15_2 = A1_2.level
        if L14_2 <= L15_2 then
          L14_2 = true
          return L14_2
        end
      end
    end
  end
  L3_2 = false
  return L3_2
end

L13_1.has_or_can_find_equip_for_hero = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2._caches
  L2_2 = L2_2.hero_equip
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = L2_2[1]
    if not L3_2 then
      L3_2 = false
      return L3_2
    end
  end
  if L2_2 then
    L3_2 = L2_2[1]
    if L3_2 then
      L3_2 = L2_2[2]
      if L3_2 then
        L3_2 = true
        return L3_2
      end
    end
  end
  if L2_2 then
    L3_2 = type
    L4_2 = L2_2[3]
    L3_2 = L3_2(L4_2)
    if L3_2 ~= "nil" then
      L3_2 = L2_2[3]
      return L3_2
    end
  end
  if not L2_2 then
    L3_2 = {}
    L4_2 = false
    L3_2[1] = L4_2
    L2_2 = L3_2
  end
  L4_2 = A1_2
  L3_2 = A1_2.get_equip_info
  L3_2 = L3_2(L4_2)
  L4_2 = 0
  L5_2 = {}
  L6_2 = true
  L7_2 = 1
  L8_2 = 6
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L15_1[L10_2]
    L12_2 = L3_2[L11_2]
    L14_2 = A1_2
    L13_2 = A1_2.get_equip_id
    L15_2 = L10_2
    L13_2 = L13_2(L14_2, L15_2)
    if L12_2 and L12_2 ~= 0 then
      if L13_2 == 0 then
        L14_2 = L1_1.items
        L14_2 = L14_2.by_id
        L14_2 = L14_2[L12_2]
        L16_2 = A0_2
        L15_2 = A0_2.get_equip_info
        L17_2 = L12_2
        L15_2, L16_2 = L15_2(L16_2, L17_2)
        if L15_2 or L16_2 then
          L17_2 = L14_2.level
          L18_2 = A1_2.level
          if L17_2 <= L18_2 then
            L2_2[1] = true
          else
            L6_2 = false
          end
        end
        if L15_2 then
          L17_2 = L5_2[L12_2]
          if not L17_2 then
            L17_2 = 0
          end
          L17_2 = L17_2 + 1
          L5_2[L12_2] = L17_2
        end
      else
        L4_2 = L4_2 + 1
      end
    else
    end
  end
  if L4_2 == 6 then
    L7_2 = A1_2.rank
    L8_2 = L2_1.max_promote_level
    if L7_2 < L8_2 then
      L2_2[1] = true
      L2_2[2] = true
      L2_2[3] = true
  end
  else
    L7_2 = L2_2[1]
    if L7_2 then
      L7_2 = 0
      L8_2 = pairs
      L9_2 = L5_2
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L13_2 = A0_2._ctx
        L13_2 = L13_2.model
        L13_2 = L13_2.inventory
        L13_2 = L13_2.items
        L13_2 = L13_2[L11_2]
        if L12_2 > L13_2 then
          L2_2[3] = false
          break
        end
        L7_2 = L7_2 + L12_2
      end
      L8_2 = L7_2 + L4_2
      L8_2 = L8_2 == 6
      L2_2[3] = L8_2
    else
      L2_2[3] = false
    end
  end
  L7_2 = A0_2._caches
  L7_2 = L7_2.hero_equip
  L8_2 = A1_2.id
  L7_2[L8_2] = L2_2
  L7_2 = L2_2[3]
  return L7_2
end

L13_1.has_all_equip_for_hero = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  if not A1_2 then
    L2_2 = type
    L3_2 = A0_2._caches
    L3_2 = L3_2.has_any_applicable_for_heroes
    L2_2 = L2_2(L3_2)
    if L2_2 ~= "nil" then
      L2_2 = A0_2._caches
      L2_2 = L2_2.has_any_applicable_for_heroes
      return L2_2
    end
  end
  L2_2 = false
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.team
  L3_2 = L3_2.level
  L4_2 = require
  L5_2 = "client.config"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.gui_mechanics_lv_show
  L5_2 = L5_2.view_skins_tab
  if L3_2 >= L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.has_new_skin
    L5_2 = L5_2(L6_2)
    L2_2 = L5_2
  end
  if not L2_2 then
    L5_2 = A0_2._ctx
    L6_2 = L5_2
    L5_2 = L5_2.server_time
    L5_2 = L5_2(L6_2)
    L6_2 = pairs
    L7_2 = L1_1.units
    L7_2 = L7_2.by_id
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.unit_type
      L12_2 = L2_1.unit_type
      L12_2 = L12_2.hero
      if L11_2 == L12_2 then
        L11_2 = L12_1.is_unit_active
        L12_2 = L10_2
        L13_2 = L5_2
        L11_2 = L11_2(L12_2, L13_2)
        if L11_2 then
          L12_2 = A0_2
          L11_2 = A0_2.is_smth_new_for_hero
          L13_2 = L10_2.id
          L14_2 = A1_2
          L11_2 = L11_2(L12_2, L13_2, L14_2)
          L2_2 = L11_2
          if L2_2 then
            break
          end
        end
      end
    end
  end
  if not A1_2 then
    L5_2 = A0_2._caches
    L5_2.has_any_applicable_for_heroes = L2_2
  end
  return L2_2
end

L13_1.has_any_applicable_for_heroes = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2._caches
  L2_2 = L2_2.stones_info
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = L2_2[1]
    L4_2 = L2_2[2]
    L3_2 = L3_2 >= L4_2
    L4_2 = L2_2[1]
    L5_2 = L2_2[2]
    return L3_2, L4_2, L5_2
  end
  L4_2 = A1_2
  L3_2 = A1_2.get_stone_item_def
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A0_2._ctx
    L4_2 = L4_2.model
    L4_2 = L4_2.inventory
    L5_2 = L4_2
    L4_2 = L4_2.get_items_count
    L6_2 = L3_2.id
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = A1_2
    L5_2 = A1_2.get_stones_for_open
    L5_2 = L5_2(L6_2)
    L6_2 = A0_2._caches
    L6_2 = L6_2.stones_info
    L7_2 = A1_2.id
    L8_2 = {}
    L9_2 = L4_2
    L10_2 = L5_2
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L6_2[L7_2] = L8_2
    L6_2 = L4_2 >= L5_2
    L7_2 = L4_2
    L8_2 = L5_2
    return L6_2, L7_2, L8_2
  end
  L4_2 = false
  L5_2 = 0
  L6_2 = 0
  return L4_2, L5_2, L6_2
end

L13_1.has_stones_for_hero = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2._caches
  L2_2 = L2_2.evolve_info
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L4_2 = A1_2
    L3_2 = A1_2.get_stone_item_def
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L4_2 = false
      return L4_2
    end
    L5_2 = A1_2
    L4_2 = A1_2.get_stones_for_evolve
    L4_2 = L4_2(L5_2)
    L5_2 = A0_2._ctx
    L5_2 = L5_2.model
    L5_2 = L5_2.inventory
    L6_2 = L5_2
    L5_2 = L5_2.get_items_count
    L7_2 = L3_2.id
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = {}
    L7_2 = L5_2
    L8_2 = L4_2 ~= 0 and L8_2
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L2_2 = L6_2
    L6_2 = A0_2._caches
    L6_2 = L6_2.evolve_info
    L7_2 = A1_2.id
    L6_2[L7_2] = L2_2
  end
  L3_2 = L2_2[2]
  if L3_2 then
    L3_2 = L2_2[1]
    L4_2 = L2_2[2]
    L3_2 = L3_2 >= L4_2
    L4_2 = L2_2[1]
    L5_2 = L2_2[2]
    return L3_2, L4_2, L5_2
  else
    L3_2 = false
    L4_2 = L2_2[1]
    return L3_2, L4_2
  end
end

L13_1.has_stones_for_evolve = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2._caches
  L2_2 = L2_2.equip_info
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L3_2 = L2_2[1]
    L4_2 = L2_2[2]
    L5_2 = L2_2[3]
    return L3_2, L4_2, L5_2
  end
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.inventory
  L3_2 = L3_2.items
  L3_2 = L3_2[A1_2]
  if not L3_2 then
    L3_2 = 0
  end
  L3_2 = 0 < L3_2
  L4_2 = A0_2._ctx
  L4_2 = L4_2.model
  L4_2 = L4_2.inventory
  L5_2 = L4_2
  L4_2 = L4_2.get_craft_item_available_recursive
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2._ctx
  L5_2 = L5_2.model
  L5_2 = L5_2.inventory
  L6_2 = L5_2
  L5_2 = L5_2.can_get_missed_items_recursive
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2._caches
  L6_2 = L6_2.equip_info
  L7_2 = {}
  L8_2 = L3_2
  L9_2 = L4_2
  L10_2 = L5_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L6_2[A1_2] = L7_2
  L6_2 = L3_2
  L7_2 = L4_2
  L8_2 = L5_2
  return L6_2, L7_2, L8_2
end

L13_1.get_equip_info = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.heroes
  L3_2 = L3_2[A1_2]
  if A2_2 then
    L5_2 = L3_2
    L4_2 = L3_2.is_unlocked
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.get_first_available_equip
      L6_2 = L3_2
      L4_2 = L4_2(L5_2, L6_2)
      if not L4_2 then
        L5_2 = A0_2
        L4_2 = A0_2.is_ready_to_improve
        L6_2 = L3_2
        L4_2 = L4_2(L5_2, L6_2)
      end
    end
    return L4_2
  end
  L5_2 = L3_2
  L4_2 = L3_2.is_unlocked
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.has_equip_for_hero
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.has_stones_for_evolve
      L6_2 = L3_2
      L4_2 = L4_2(L5_2, L6_2)
      if not L4_2 then
        L5_2 = A0_2
        L4_2 = A0_2.has_resonance_upgrade
        L6_2 = L3_2
        L4_2 = L4_2(L5_2, L6_2)
      end
    end
    return L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.has_stones_for_hero
  L6_2 = L3_2
  return L4_2(L5_2, L6_2)
end

L13_1.is_smth_new_for_hero = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._caches
  L2_2 = L2_2.resonance
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = type
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if L3_2 ~= "nil" then
    return L2_2
  end
  L4_2 = A1_2
  L3_2 = A1_2.can_upgrade_resonance
  L5_2 = true
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._caches
  L4_2 = L4_2.resonance
  L5_2 = A1_2.id
  L6_2 = not L3_2
  L6_2 = not L6_2
  L4_2[L5_2] = L6_2
  return L3_2
end

L13_1.has_resonance_upgrade = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = type
  L2_2 = A0_2._caches
  L2_2 = L2_2.has_hero_for_summon
  L1_2 = L1_2(L2_2)
  if L1_2 ~= "nil" then
    L1_2 = A0_2._caches
    L1_2 = L1_2.has_hero_for_summon
    return L1_2
  end
  L1_2 = false
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = pairs
  L4_2 = L1_1.units
  L4_2 = L4_2.by_id
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.unit_type
    L9_2 = L2_1.unit_type
    L9_2 = L9_2.hero
    if L8_2 == L9_2 then
      L8_2 = L12_1.is_unit_active
      L9_2 = L7_2
      L10_2 = L2_2
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L8_2 = A0_2._ctx
        L8_2 = L8_2.model
        L8_2 = L8_2.heroes
        L9_2 = L7_2.id
        L8_2 = L8_2[L9_2]
        L10_2 = L8_2
        L9_2 = L8_2.is_unlocked
        L9_2 = L9_2(L10_2)
        if not L9_2 then
          L10_2 = A0_2
          L9_2 = A0_2.has_stones_for_hero
          L11_2 = L8_2
          L9_2 = L9_2(L10_2, L11_2)
          if L9_2 then
            L9_2 = A0_2._ctx
            L9_2 = L9_2.model
            L9_2 = L9_2.inventory
            L10_2 = L9_2
            L9_2 = L9_2.get_hero_drop
            L11_2 = L7_2.id
            L9_2 = L9_2(L10_2, L11_2)
            if L9_2 == 0 then
              L1_2 = true
              break
            end
          end
        end
      end
    end
  end
  L3_2 = A0_2._caches
  L3_2.has_hero_for_summon = L1_2
  return L1_2
end

L13_1.has_hero_for_summon = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = type
  L2_2 = A0_2._caches
  L2_2 = L2_2.has_hero_for_upgrade
  L1_2 = L1_2(L2_2)
  if L1_2 ~= "nil" then
    L1_2 = A0_2._caches
    L1_2 = L1_2.has_hero_for_upgrade
    return L1_2
  end
  L1_2 = false
  L2_2 = pairs
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.heroes
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.is_unlocked
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L8_2 = A0_2
      L7_2 = A0_2.has_all_equip_for_hero
      L9_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L1_2 = true
        break
      end
    end
  end
  L2_2 = A0_2._caches
  L2_2.has_hero_for_upgrade = L1_2
  return L1_2
end

L13_1.has_hero_for_upgrade = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2
  L2_2 = A1_2.has_skill_for_upgrade
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  if L2_2 then
    L5_2 = A0_2._ctx
    L5_2 = L5_2.model
    L5_2 = L5_2.user
    L5_2 = L5_2.resources
    L5_2 = L5_2.gold
    if L3_2 <= L5_2 then
      L5_2 = A0_2._ctx
      L5_2 = L5_2.model
      L5_2 = L5_2.user
      L6_2 = L5_2
      L5_2 = L5_2.get_skillpoints
      L7_2 = A0_2._ctx
      L8_2 = L7_2
      L7_2 = L7_2.server_time
      L7_2, L8_2 = L7_2(L8_2)
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L5_2 = 0 < L5_2
      L6_2 = L4_2
      return L5_2, L6_2
    end
  end
  L5_2 = false
  return L5_2
end

L13_1.has_skill_upgrade_for_hero = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = type
  L2_2 = A0_2._caches
  L2_2 = L2_2.has_hero_for_skill_upgrade
  L1_2 = L1_2(L2_2)
  if L1_2 ~= "nil" then
    L1_2 = A0_2._caches
    L1_2 = L1_2.has_hero_for_skill_upgrade
    return L1_2
  end
  L1_2 = false
  L2_2 = pairs
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.heroes
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.is_unlocked
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L8_2 = A0_2
      L7_2 = A0_2.has_skill_upgrade_for_hero
      L9_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L1_2 = L6_2.id
        break
      end
    end
  end
  L2_2 = A0_2._caches
  L2_2.has_hero_for_skill_upgrade = L1_2
  return L1_2
end

L13_1.has_hero_for_skill_upgrade = L16_1
L16_1 = {}
L17_1 = {}
L17_1.order = 1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2
  if A0_2 < A2_2 and A2_2 <= A1_2 then
    L3_2 = "use"
    return L3_2
  end
  if A1_2 < A2_2 then
    L3_2 = "get"
    if L3_2 then
      goto lbl_13
    end
  end
  L3_2 = false
  ::lbl_13::
  return L3_2
end

L17_1.get_state = L18_1
L16_1.use = L17_1
L17_1 = {}
L17_1.order = 2

function L18_1(A0_2, A1_2, A2_2)
  local L3_2
  if A0_2 < A2_2 then
    L3_2 = "get"
    if L3_2 then
      goto lbl_7
    end
  end
  L3_2 = false
  ::lbl_7::
  return L3_2
end

L17_1.get_state = L18_1
L16_1.get = L17_1
L17_1 = {}
L17_1.order = 3

function L18_1(A0_2, A1_2, A2_2)
  local L3_2
  if A0_2 < A2_2 and A2_2 <= A1_2 then
    L3_2 = "lvl"
    return L3_2
  end
  L3_2 = false
  return L3_2
end

L17_1.get_state = L18_1
L16_1.lvl = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  if not A1_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A1_2.type
  if L3_2 then
    L3_2 = A1_2.type
    L4_2 = L2_1.reward_type
    L4_2 = L4_2.item
    if L3_2 ~= L4_2 then
      L3_2 = false
      return L3_2
    end
  end
  L3_2 = A1_2.titan
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_titans_for_item
    L5_2 = A1_2.id
    L3_2(L4_2, L5_2)
  else
    L4_2 = A0_2
    L3_2 = A0_2.get_heroes_for_item
    L5_2 = A1_2.id
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2._caches
  L3_2 = L3_2.titan_item_requirements_data
  L4_2 = A1_2.id
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    L3_2 = A0_2._caches
    L3_2 = L3_2.item_requirements_data
    L4_2 = A1_2.id
    L3_2 = L3_2[L4_2]
  end
  if L3_2 then
    L4_2 = L3_2.needs
    if L4_2 then
      goto lbl_42
    end
  end
  L4_2 = false
  do return L4_2 end
  ::lbl_42::
  L4_2 = L3_2.needs
  L5_2 = nil
  L6_2 = nil
  L8_2 = A0_2
  L7_2 = A0_2.get_craft_count
  L9_2 = A1_2.id
  L7_2 = L7_2(L8_2, L9_2)
  if A2_2 then
    L8_2 = A0_2._ctx
    L8_2 = L8_2.model
    L8_2 = L8_2.inventory
    L9_2 = L8_2
    L8_2 = L8_2.get_items_count
    L10_2 = A1_2.id
    L8_2 = L8_2(L9_2, L10_2)
    L6_2 = L8_2 + L7_2
    L8_2 = A1_2.amount
    if not L8_2 then
      L8_2 = 1
    end
    L5_2 = L6_2 - L8_2
  else
    L8_2 = A0_2._ctx
    L8_2 = L8_2.model
    L8_2 = L8_2.inventory
    L9_2 = L8_2
    L8_2 = L8_2.get_items_count
    L10_2 = A1_2.id
    L8_2 = L8_2(L9_2, L10_2)
    L5_2 = L8_2 + L7_2
    L8_2 = A1_2.amount
    if not L8_2 then
      L8_2 = 1
    end
    L6_2 = L5_2 + L8_2
  end
  if L6_2 <= 0 then
    L8_2 = false
    return L8_2
  end
  L8_2 = ipairs
  L9_2 = L4_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.name
    L13_2 = L16_1[L13_2]
    if L13_2 then
      L14_2 = L13_2.get_state
      L15_2 = L5_2
      L16_2 = L6_2
      L17_2 = L12_2.need
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      if L14_2 then
        return L14_2
      end
    end
  end
  L8_2 = false
  return L8_2
end

L13_1.is_reward_usable = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.is_reward_usable
  L4_2 = A1_2
  L5_2 = true
  return L2_2(L3_2, L4_2, L5_2)
end

L13_1.is_reward_new_usable = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.is_reward_usable
  L4_2 = A1_2
  L5_2 = false
  return L2_2(L3_2, L4_2, L5_2)
end

L13_1.is_reward_will_usable = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L1_1.craft
  L3_2 = L3_2.by_item_id
  L3_2 = L3_2[A2_2]
  if L3_2 then
    L4_2 = ipairs
    L5_2 = L3_2.components
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L10_2 = A0_2
      L9_2 = A0_2.append_recursive
      L11_2 = A1_2
      L12_2 = L8_2.id
      L9_2(L10_2, L11_2, L12_2)
    end
  else
    A1_2[A2_2] = true
  end
end

L13_1.append_recursive = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2._ctx
  L4_2 = L4_2.model
  L4_2 = L4_2.heroes
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.is_unlocked
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.get_stone_item_def
      L8_2 = L8_2(L9_2)
      L8_2 = L8_2.id
      L2_2[L8_2] = L6_2
    end
  end
  return L2_2
end

L13_1.get_requestable_items = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A0_2._caches
  L2_2 = L2_2.item_requirements_data
  L2_2 = L2_2[A1_2]
  if L2_2 ~= nil then
    if L2_2 then
      L3_2 = L2_2.heroes
      if L3_2 then
        goto lbl_12
      end
    end
    L3_2 = nil
    ::lbl_12::
    return L3_2
  end
  L3_2 = nil
  L4_2 = L1_1.items
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  L5_2 = {}
  L6_2 = pairs
  L7_2 = A0_2._ctx
  L7_2 = L7_2.model
  L7_2 = L7_2.heroes
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L10_2
    L11_2 = L10_2.get_stone_item_def
    L11_2 = L11_2(L12_2)
    L11_2 = L11_2.id
    if L11_2 == A1_2 then
      if not L3_2 then
        L11_2 = {}
        L3_2 = L11_2
      end
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L3_2
      L13_2 = {}
      L14_2 = L10_2.id
      L13_2.id = L14_2
      L11_2(L12_2, L13_2)
    end
    L12_2 = L10_2
    L11_2 = L10_2.is_unlocked
    L11_2 = L11_2(L12_2)
    if L11_2 then
      L12_2 = L10_2
      L11_2 = L10_2.check_equip_requiremets
      L13_2 = A1_2
      L11_2 = L11_2(L12_2, L13_2)
      if L11_2 then
        L12_2 = #L11_2
        if 0 < L12_2 then
          L12_2 = ipairs
          L13_2 = L11_2
          L12_2, L13_2, L14_2 = L12_2(L13_2)
          for L15_2, L16_2 in L12_2, L13_2, L14_2 do
            L17_2 = L16_2.name
            L17_2 = L5_2[L17_2]
            L18_2 = table
            L18_2 = L18_2.insert
            L19_2 = L5_2
            L20_2 = L16_2
            L18_2(L19_2, L20_2)
          end
          if not L3_2 then
            L12_2 = {}
            L3_2 = L12_2
          end
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = L3_2
          L14_2 = {}
          L15_2 = L10_2.id
          L14_2.id = L15_2
          L12_2(L13_2, L14_2)
        end
      end
    end
  end
  L6_2 = nil
  if L3_2 then
    L7_2 = {}
    L6_2 = L7_2
    L6_2.heroes = L3_2
    L7_2 = #L5_2
    if 0 < L7_2 then
      L7_2 = table
      L7_2 = L7_2.sort
      L8_2 = L5_2
      
      function L9_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3
        L2_3 = A0_3.need
        L3_3 = A1_3.need
        if L2_3 == L3_3 then
          L2_3 = A0_3.name
          L2_3 = L16_1[L2_3]
          L2_3 = L2_3.order
          L3_3 = A1_3.name
          L3_3 = L16_1[L3_3]
          L3_3 = L3_3.order
          L4_3 = L2_3 < L3_3
          return L4_3
        end
        L2_3 = A0_3.need
        L3_3 = A1_3.need
        L2_3 = L2_3 < L3_3
        return L2_3
      end
      
      L7_2(L8_2, L9_2)
      L7_2 = 2
      while true do
        L8_2 = #L5_2
        if not (L7_2 < L8_2) then
          break
        end
        L8_2 = L7_2 - 1
        L8_2 = L5_2[L8_2]
        L9_2 = L5_2[L7_2]
        L10_2 = L8_2.need
        L11_2 = L9_2.need
        if L10_2 ~= L11_2 then
          L7_2 = L7_2 + 1
        else
          L10_2 = table
          L10_2 = L10_2.remove
          L11_2 = L5_2
          L12_2 = L7_2
          L10_2(L11_2, L12_2)
        end
      end
      L6_2.needs = L5_2
    end
  end
  L7_2 = A0_2._caches
  L7_2 = L7_2.item_requirements_data
  L8_2 = L6_2 or L8_2
  if not L6_2 then
    L8_2 = false
  end
  L7_2[A1_2] = L8_2
  if L6_2 then
    L7_2 = L6_2.heroes
    if L7_2 then
      goto lbl_124
    end
  end
  L7_2 = nil
  ::lbl_124::
  return L7_2
end

L13_1.get_heroes_for_item = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2._caches
  L2_2 = L2_2.titan_item_requirements_data
  L2_2 = L2_2[A1_2]
  if L2_2 ~= nil then
    if L2_2 then
      L3_2 = L2_2.heroes
      if L3_2 then
        goto lbl_12
      end
    end
    L3_2 = nil
    ::lbl_12::
    return L3_2
  end
  L3_2 = nil
  L4_2 = {}
  L5_2 = pairs
  L6_2 = A0_2._ctx
  L6_2 = L6_2.model
  L6_2 = L6_2.titans
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.get_stone_item_def
    L10_2 = L10_2(L11_2)
    L10_2 = L10_2.id
    if L10_2 == A1_2 then
      if not L3_2 then
        L10_2 = {}
        L3_2 = L10_2
      end
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L3_2
      L12_2 = {}
      L13_2 = L9_2.id
      L12_2.id = L13_2
      L10_2(L11_2, L12_2)
    end
    L11_2 = L9_2
    L10_2 = L9_2.is_unlocked
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L11_2 = L9_2
      L10_2 = L9_2.check_equip_requiremets
      L12_2 = A1_2
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        L11_2 = #L10_2
        if 0 < L11_2 then
          L11_2 = ipairs
          L12_2 = L10_2
          L11_2, L12_2, L13_2 = L11_2(L12_2)
          for L14_2, L15_2 in L11_2, L12_2, L13_2 do
            L16_2 = table
            L16_2 = L16_2.insert
            L17_2 = L4_2
            L18_2 = L15_2
            L16_2(L17_2, L18_2)
          end
          if not L3_2 then
            L11_2 = {}
            L3_2 = L11_2
          end
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = L3_2
          L13_2 = {}
          L14_2 = L9_2.id
          L13_2.id = L14_2
          L11_2(L12_2, L13_2)
        end
      end
    end
  end
  if L3_2 then
    L5_2 = #L4_2
    if 0 < L5_2 then
      L5_2 = A0_2._ctx
      L5_2 = L5_2.model
      L5_2 = L5_2.inventory
      L6_2 = L5_2
      L5_2 = L5_2.get_titans_items_count
      L7_2 = A1_2
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = L4_2[1]
      L6_2 = L6_2.need
      L7_2 = #L3_2
      L7_2 = L7_2 * L6_2
      if L5_2 >= L6_2 and L5_2 < L7_2 then
        L8_2 = ipairs
        L9_2 = L4_2
        L8_2, L9_2, L10_2 = L8_2(L9_2)
        for L11_2, L12_2 in L8_2, L9_2, L10_2 do
          L12_2.need = L7_2
        end
      elseif L5_2 >= L7_2 then
        L8_2 = {}
        L4_2 = L8_2
        L8_2 = {}
        L3_2 = L8_2
      end
    end
  end
  L5_2 = nil
  if L3_2 then
    L6_2 = {}
    L5_2 = L6_2
    L5_2.heroes = L3_2
    L6_2 = #L4_2
    if 0 < L6_2 then
      L6_2 = table
      L6_2 = L6_2.sort
      L7_2 = L4_2
      
      function L8_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3
        L2_3 = A0_3.need
        L3_3 = A1_3.need
        if L2_3 == L3_3 then
          L2_3 = A0_3.name
          L2_3 = L16_1[L2_3]
          L2_3 = L2_3.order
          L3_3 = A1_3.name
          L3_3 = L16_1[L3_3]
          L3_3 = L3_3.order
          L4_3 = L2_3 < L3_3
          return L4_3
        end
        L2_3 = A0_3.need
        L3_3 = A1_3.need
        L2_3 = L2_3 < L3_3
        return L2_3
      end
      
      L6_2(L7_2, L8_2)
      L6_2 = 2
      while true do
        L7_2 = #L4_2
        if not (L6_2 < L7_2) then
          break
        end
        L7_2 = L6_2 - 1
        L7_2 = L4_2[L7_2]
        L8_2 = L4_2[L6_2]
        L9_2 = L7_2.need
        L10_2 = L8_2.need
        if L9_2 ~= L10_2 then
          L6_2 = L6_2 + 1
        else
          L9_2 = table
          L9_2 = L9_2.remove
          L10_2 = L4_2
          L11_2 = L6_2
          L9_2(L10_2, L11_2)
        end
      end
      L5_2.needs = L4_2
    end
  end
  L6_2 = A0_2._caches
  L6_2 = L6_2.titan_item_requirements_data
  L7_2 = L5_2 or L7_2
  if not L5_2 then
    L7_2 = false
  end
  L6_2[A1_2] = L7_2
  if L5_2 then
    L6_2 = L5_2.heroes
    if L6_2 then
      goto lbl_152
    end
  end
  L6_2 = nil
  ::lbl_152::
  return L6_2
end

L13_1.get_titans_for_item = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._caches
  L2_2 = L2_2.can_craft_items
  L2_2 = L2_2[A1_2]
  if L2_2 then
    return L2_2
  end
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.inventory
  L4_2 = L3_2
  L3_2 = L3_2.get_craft_count
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._caches
  L4_2 = L4_2.can_craft_items
  L4_2[A1_2] = L3_2
  return L3_2
end

L13_1.get_craft_count = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2._caches
  L2_2 = L2_2.can_equip_items
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L3_2 = L2_2[1]
    L4_2 = L2_2[2]
    return L3_2, L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.check_can_equip
  L5_2 = A1_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2._caches
  L5_2 = L5_2.can_equip_items
  L6_2 = {}
  L7_2 = L3_2
  L8_2 = L4_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2[A1_2] = L6_2
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L13_1.can_equip = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L2_2 = A0_2._ctx
  L2_2 = L2_2.tutorial
  L3_2 = L2_2
  L2_2 = L2_2.is_line_complete
  L4_2 = "intro"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2._ctx
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L2_2 = L2_2[A1_2]
  L4_2 = L2_2
  L3_2 = L2_2.dump
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.rank
  if not L4_2 then
    L4_2 = 1
  end
  L5_2 = L1_1.hero_equipment_slots
  L5_2 = L5_2.by_id
  L6_2 = L3_2.id
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.ranks
  L5_2 = L5_2[L4_2]
  L6_2 = 0
  L7_2 = {}
  L8_2 = {}
  L9_2 = {}
  if L5_2 then
    L10_2 = {}
    L11_2 = 1
    L12_2 = 6
    L13_2 = 1
    for L14_2 = L11_2, L12_2, L13_2 do
      L15_2 = L3_2.equip
      L15_2 = L15_2[L14_2]
      if not L15_2 then
        L15_2 = {}
        L15_2.id = 0
      end
      L16_2 = L15_2.id
      if L16_2 == 0 then
        L16_2 = "equip"
        L17_2 = L14_2
        L18_2 = "_id"
        L16_2 = L16_2 .. L17_2 .. L18_2
        L17_2 = L5_2[L16_2]
        L18_2 = L1_1.items
        L18_2 = L18_2.by_id
        L18_2 = L18_2[L17_2]
        L19_2 = L3_2.level
        L20_2 = L18_2.level
        if L19_2 >= L20_2 then
          L20_2 = A0_2
          L19_2 = A0_2.get_equip_info
          L21_2 = L17_2
          L19_2, L20_2, L21_2 = L19_2(L20_2, L21_2)
          if L19_2 or L20_2 then
            if L19_2 then
              L22_2 = A0_2._ctx
              L22_2 = L22_2.model
              L22_2 = L22_2.inventory
              L23_2 = L22_2
              L22_2 = L22_2.get_items_count
              L24_2 = L17_2
              L22_2 = L22_2(L23_2, L24_2)
              L23_2 = L10_2[L17_2]
              if not L23_2 then
                L23_2 = 0
              end
              L23_2 = L23_2 + 1
              if L22_2 >= L23_2 then
                L22_2 = L10_2[L17_2]
                if not L22_2 then
                  L22_2 = 0
                end
                L22_2 = L22_2 + 1
                L10_2[L17_2] = L22_2
                L22_2 = table
                L22_2 = L22_2.insert
                L23_2 = L8_2
                L24_2 = {}
                L24_2.id = L17_2
                L24_2.position = L14_2
                L22_2(L23_2, L24_2)
            end
            elseif L20_2 then
              L22_2 = A0_2._ctx
              L22_2 = L22_2.model
              L22_2 = L22_2.inventory
              L23_2 = L22_2
              L22_2 = L22_2.get_craft_order_recursive_sorted
              L24_2 = L17_2
              L25_2 = 1
              L26_2 = L10_2
              L22_2, L23_2, L24_2, L25_2 = L22_2(L23_2, L24_2, L25_2, L26_2)
              if L22_2 then
                L6_2 = L6_2 + L23_2
                L26_2 = table
                L26_2 = L26_2.insert
                L27_2 = L7_2
                L28_2 = L25_2
                L26_2(L27_2, L28_2)
                L26_2 = table
                L26_2 = L26_2.insert
                L27_2 = L8_2
                L28_2 = {}
                L28_2.id = L17_2
                L28_2.position = L14_2
                L26_2(L27_2, L28_2)
              end
            end
          end
        end
      end
    end
    L11_2 = pairs
    L12_2 = L10_2
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      if 0 < L15_2 then
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L9_2
        L18_2 = {}
        L18_2.id = L14_2
        L18_2.amount = L15_2
        L19_2 = L1_1.items
        L19_2 = L19_2.by_id
        L19_2 = L19_2[L14_2]
        L18_2.def = L19_2
        L16_2(L17_2, L18_2)
      end
    end
    L11_2 = next
    L12_2 = L8_2
    L11_2 = L11_2(L12_2)
    if not L11_2 then
      L11_2 = false
      return L11_2
    end
    L11_2 = true
    L12_2 = L6_2
    L13_2 = L9_2
    return L11_2, L12_2, L13_2
  else
    L10_2 = log
    L10_2 = L10_2.error
    L11_2 = "not found quip slots for"
    L12_2 = A1_2
    L13_2 = L4_2
    L10_2(L11_2, L12_2, L13_2)
  end
end

L13_1.check_can_equip = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._caches
  L2_2 = L2_2.hero_gs
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L2_2 = A0_2._caches
    L2_2 = L2_2.hero_gs
    L2_2 = L2_2[A1_2]
    return L2_2
  end
  L2_2 = A0_2._ctx
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2
  L2_2 = L2_2.dump
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L2_2.selected_at = L3_2
  L3_2 = L5_1
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.gs
  L5_2 = A0_2._caches
  L5_2 = L5_2.hero_gs
  L5_2[A1_2] = L4_2
  return L4_2
end

L13_1.get_hero_gs = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._caches
  L2_2 = L2_2.hero_max_gs
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L2_2 = A0_2._caches
    L2_2 = L2_2.hero_max_gs
    L2_2 = L2_2[A1_2]
    return L2_2
  end
  L2_2 = L6_1.get_ideal
  L3_2 = A1_2
  L4_2 = A0_2._ctx
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.team
  L4_2 = L4_2.level
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L2_2.selected_at = L3_2
  L3_2 = L5_1
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.gs
  L5_2 = A0_2._caches
  L5_2 = L5_2.hero_max_gs
  L5_2[A1_2] = L4_2
  return L4_2
end

L13_1.get_hero_max_gs = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._ctx
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = false
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.pair_chests
  L4_2 = L3_2
  L3_2 = L3_2.free_available
  L5_2 = L1_2
  L6_2 = "vip"
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L2_2 = true
  else
    L3_2 = A0_2._ctx
    L3_2 = L3_2.model
    L3_2 = L3_2.user
    L4_2 = L3_2
    L3_2 = L3_2.get_vip_rewards_available
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L2_2 = true
    else
      L3_2 = A0_2._ctx
      L3_2 = L3_2.model
      L3_2 = L3_2.quests_daily
      L4_2 = L3_2
      L3_2 = L3_2.has_complete
      L5_2 = "vip_shop"
      L3_2 = L3_2(L4_2, L5_2)
      if L3_2 then
        L2_2 = true
      else
        L3_2 = A0_2._ctx
        L3_2 = L3_2.model
        L3_2 = L3_2.donate
        L4_2 = L3_2
        L3_2 = L3_2.check_donate_benefit
        L5_2 = L1_2
        L6_2 = A0_2._ctx
        L3_2 = L3_2(L4_2, L5_2, L6_2)
        if L3_2 then
          L2_2 = true
        else
          L3_2 = A0_2._ctx
          L3_2 = L3_2.model
          L3_2 = L3_2.donate
          L4_2 = L3_2
          L3_2 = L3_2.get_subscriptions_chest_state
          L5_2 = L1_2
          L3_2, L4_2 = L3_2(L4_2, L5_2)
          L5_2 = L2_1.subscription_chest_state
          L5_2 = L5_2.available
          if L3_2 == L5_2 and L4_2 then
            L2_2 = true
          else
            L5_2 = A0_2._ctx
            L5_2 = L5_2.model
            L5_2 = L5_2.pair_chests
            L6_2 = L5_2
            L5_2 = L5_2.free_available
            L7_2 = L1_2
            L8_2 = "weekly_hero"
            L5_2 = L5_2(L6_2, L7_2, L8_2)
            if L5_2 then
              L2_2 = true
            else
              L5_2 = A0_2._ctx
              L5_2 = L5_2.model
              L5_2 = L5_2.user
              L5_2 = L5_2.weekly_hero
              L6_2 = L5_2
              L5_2 = L5_2.is_enabled
              L5_2 = L5_2(L6_2)
              if L5_2 then
                L5_2 = A0_2._ctx
                L5_2 = L5_2.model
                L5_2 = L5_2.user
                L5_2 = L5_2.weekly_hero
                L6_2 = L5_2
                L5_2 = L5_2.is_bulk_reward_available
                L5_2 = L5_2(L6_2)
                if L5_2 then
                  L2_2 = true
              end
              else
                L5_2 = A0_2._ctx
                L5_2 = L5_2.model
                L5_2 = L5_2.pair_chests
                L6_2 = L5_2
                L5_2 = L5_2.free_available
                L7_2 = L1_2
                L8_2 = "month_bonus"
                L5_2 = L5_2(L6_2, L7_2, L8_2)
                if L5_2 then
                  L5_2 = A0_2._ctx
                  L5_2 = L5_2.model
                  L5_2 = L5_2.pair_chests
                  L6_2 = L5_2
                  L5_2 = L5_2.can_open_month_bonus
                  L7_2 = L1_2
                  L5_2 = L5_2(L6_2, L7_2)
                  if L5_2 then
                    L2_2 = true
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  L3_2 = A0_2._caches
  L3_2.has_vip_action = L2_2
end

L13_1.update_vip_actions = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L2_2 = L1_2
  L1_2 = L1_2.get_relics
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.tag
    L2_2[L8_2] = true
  end
  L3_2 = A0_2._caches
  L3_2.relic_tags = L2_2
end

L13_1.update_relics_tags = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = type
  L2_2 = A0_2._caches
  L2_2 = L2_2.has_vip_action
  L1_2 = L1_2(L2_2)
  if L1_2 == "nil" then
    L2_2 = A0_2
    L1_2 = A0_2.update_vip_actions
    L1_2(L2_2)
  end
  L1_2 = A0_2._ctx
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.has_champion_privileges_sale
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._caches
  L3_2 = L3_2.has_vip_action
  L3_2 = L2_2 or L3_2
  if not L3_2 and not L2_2 then
    L3_2 = A0_2._ctx
    L3_2 = L3_2.model
    L3_2 = L3_2.actions
    L3_2 = L3_2.week_of_gifts
    L4_2 = L3_2
    L3_2 = L3_2.has_rewards
    L5_2 = L1_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  return L3_2
end

L13_1.has_vip_action = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._caches
  L2_2 = L2_2.relic_tags
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_relics_tags
    L2_2(L3_2)
  end
  L2_2 = A0_2._caches
  L2_2 = L2_2.relic_tags
  L2_2 = L2_2.any
  if L2_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = ipairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2._caches
    L7_2 = L7_2.relic_tags
    L7_2 = L7_2[L6_2]
    if L7_2 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

L13_1.has_relic_for_tags = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = A0_2._caches
  L3_2 = L3_2.has_relic_for_hero
  L3_2 = L3_2[A1_2]
  L4_2 = type
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if L4_2 == "boolean" then
    return L3_2
  end
  L4_2 = L1_1.units
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  L6_2 = A0_2
  L5_2 = A0_2.has_relic_for_tags
  L7_2 = L4_2.tags
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L3_2 = false
    L5_2 = A0_2._caches
    L5_2 = L5_2.has_relic_for_hero
    L5_2[A1_2] = L3_2
    return L3_2
  end
  L5_2 = A0_2._ctx
  L5_2 = L5_2.model
  L5_2 = L5_2.heroes
  L5_2 = L5_2[A1_2]
  L7_2 = L5_2
  L6_2 = L5_2.is_unlocked
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L6_2 = L5_2.def
    L8_2 = L5_2
    L7_2 = L5_2.get_relics_chain
    L7_2, L8_2 = L7_2(L8_2)
    L9_2 = 0
    if A2_2 then
      L9_2 = A2_2
    else
      L10_2 = L0_1.ifind
      L11_2 = L7_2
      
      function L12_2(A0_3)
        local L1_3
        L1_3 = A0_3.slot
        L1_3 = L1_3 == 0
        return L1_3
      end
      
      L10_2, L11_2 = L10_2(L11_2, L12_2)
      if not L11_2 then
        L9_2 = 100500
      else
        L12_2 = ipairs
        L13_2 = L8_2
        L12_2, L13_2, L14_2 = L12_2(L13_2)
        for L15_2, L16_2 in L12_2, L13_2, L14_2 do
          L17_2 = L16_2.quality
          if L17_2 then
            L17_2 = L0_1.ifind
            L18_2 = L7_2
            
            function L19_2(A0_3)
              local L1_3, L2_3
              L1_3 = A0_3.slot
              L2_3 = L16_2.id
              L1_3 = L1_3 == L2_3
              return L1_3
            end
            
            L17_2, L18_2 = L17_2(L18_2, L19_2)
            if not L18_2 then
              L19_2 = L16_2.quality
              if L9_2 < L19_2 then
                L9_2 = L16_2.quality
              end
            end
          end
        end
      end
    end
    if 0 < L9_2 then
      L10_2 = A0_2._ctx
      L10_2 = L10_2.model
      L10_2 = L10_2.inventory
      L11_2 = L10_2
      L10_2 = L10_2.get_relics
      L10_2 = L10_2(L11_2)
      L11_2 = ipairs
      L12_2 = L10_2
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = L15_2.def
        L16_2 = L16_2.quality
        if L9_2 >= L16_2 then
          L16_2 = L15_2.tag
          if L16_2 ~= "any" then
            L16_2 = L0_1.is_element_in_table
            L17_2 = L6_2.tags
            L18_2 = L15_2.tag
            L16_2 = L16_2(L17_2, L18_2)
            if not L16_2 then
              goto lbl_93
            end
          end
          L3_2 = true
          break
        end
        ::lbl_93::
      end
    end
  end
  L6_2 = A0_2._caches
  L6_2 = L6_2.has_relic_for_hero
  L6_2[A1_2] = L3_2
  return L3_2
end

L13_1.has_relic_for_hero = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2._caches
  L2_2 = L2_2.relic_quality
  if not L2_2 then
    L2_2 = {}
    L3_2 = A0_2._ctx
    L3_2 = L3_2.model
    L3_2 = L3_2.inventory
    L4_2 = L3_2
    L3_2 = L3_2.get_relics
    L3_2 = L3_2(L4_2)
    L4_2 = ipairs
    L5_2 = L3_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.def
      L9_2 = L9_2.quality
      L2_2[L9_2] = true
    end
    L4_2 = A0_2._caches
    L4_2.relic_quality = L2_2
  end
  L2_2 = L1_1.relic_chain_slots
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L3_2 = ipairs
    L4_2 = L2_2.slot
    L4_2 = L4_2.by_quality_sorted
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = A0_2._caches
      L8_2 = L8_2.relic_quality
      L9_2 = L7_2.quality
      L8_2 = L8_2[L9_2]
      if L8_2 then
        L8_2 = true
        return L8_2
      end
    end
  end
  L3_2 = false
  return L3_2
end

L13_1.has_relic_for_lock_socket = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2._caches
  L2_2 = L2_2.relic_quality
  if not L2_2 then
    L2_2 = {}
    L3_2 = A0_2._ctx
    L3_2 = L3_2.model
    L3_2 = L3_2.inventory
    L4_2 = L3_2
    L3_2 = L3_2.get_relics
    L3_2 = L3_2(L4_2)
    L4_2 = ipairs
    L5_2 = L3_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.def
      L9_2 = L9_2.quality
      L2_2[L9_2] = true
    end
    L4_2 = A0_2._caches
    L4_2.relic_quality = L2_2
  end
  L2_2 = 1
  L3_2 = A1_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2._caches
    L6_2 = L6_2.relic_quality
    L6_2 = L6_2[L5_2]
    if L6_2 then
      L6_2 = true
      return L6_2
    end
  end
  L2_2 = false
  return L2_2
end

L13_1.has_relic_for_socket = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = type
  L2_2 = A0_2._caches
  L2_2 = L2_2.has_relic_on_hero
  L1_2 = L1_2(L2_2)
  if L1_2 ~= "nil" then
    L1_2 = A0_2._caches
    L1_2 = L1_2.has_relic_on_hero
    return L1_2
  end
  L1_2 = false
  L2_2 = pairs
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.heroes
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.normalize_relics
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L8_2 = L7_2[1]
      if L8_2 then
        L1_2 = true
        break
      end
    end
  end
  L2_2 = A0_2._caches
  L2_2.has_relic_on_hero = L1_2
  return L1_2
end

L13_1.has_relic_on_any_hero = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "relic"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L1_2 = A0_2._ctx
    L1_2 = L1_2.model
    L1_2 = L1_2.inventory
    L2_2 = L1_2
    L1_2 = L1_2.has_relics
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.has_relic_on_any_hero
      L3_2 = A0_2._ctx
      L1_2 = L1_2(L2_2, L3_2)
    end
  end
  return L1_2
end

L13_1.relics_unlocked = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = {}
  L1_2.equip_info = L2_2
  L2_2 = {}
  L1_2.stones_info = L2_2
  L2_2 = {}
  L1_2.evolve_info = L2_2
  L2_2 = {}
  L1_2.hero_equip = L2_2
  L2_2 = {}
  L1_2.item_requirements_data = L2_2
  L2_2 = {}
  L1_2.titan_item_requirements_data = L2_2
  L2_2 = {}
  L1_2.can_craft_items = L2_2
  L2_2 = {}
  L1_2.can_equip_items = L2_2
  L2_2 = {}
  L1_2.hero_gs = L2_2
  L2_2 = {}
  L1_2.hero_max_gs = L2_2
  L2_2 = {}
  L1_2.pets_gs = L2_2
  L2_2 = {}
  L1_2.pets_max_gs = L2_2
  L1_2.pets_stones = nil
  L2_2 = {}
  L1_2.titans_gs = L2_2
  L2_2 = {}
  L1_2.titans_max_gs = L2_2
  L2_2 = {}
  L1_2.titans_equip_info = L2_2
  L2_2 = {}
  L1_2.titan_equip = L2_2
  L2_2 = {}
  L1_2.has_relic_for_hero = L2_2
  L2_2 = {}
  L1_2.resonance = L2_2
  A0_2._caches = L1_2
  L1_2 = A0_2._ctx
  L2_2 = L1_2
  L1_2 = L1_2.get_user_profile_data
  L3_2 = "last_view_offer_video"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L1_2 = 0
  end
  A0_2._last_view_offer_video = L1_2
end

L13_1.reset_cache = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  if A2_2 then
    L3_2 = A2_2.skip_available
    if L3_2 then
      goto lbl_7
    end
  end
  L3_2 = nil
  ::lbl_7::
  L4_2 = L4_1.split
  L5_2 = ","
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = string
    L11_2 = L11_2.match
    L12_2 = L10_2
    L13_2 = "^([%w_]+)/([%w_]+)/([%w_]+)=(.*)"
    L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2, L13_2)
    if L11_2 and L12_2 and L13_2 then
      L15_2 = L5_2[L11_2]
      if not L15_2 then
        L15_2 = {}
        L16_2 = {}
        L16_2[L13_2] = L14_2
        L15_2[L12_2] = L16_2
        L5_2[L11_2] = L15_2
      else
        L15_2 = L5_2[L11_2]
        L15_2 = L15_2[L12_2]
        if L15_2 then
          L15_2 = L5_2[L11_2]
          L15_2 = L15_2[L12_2]
          L15_2[L13_2] = L14_2
        else
          L15_2 = L5_2[L11_2]
          L16_2 = {}
          L16_2[L13_2] = L14_2
          L15_2[L12_2] = L16_2
        end
      end
    end
  end
  L6_2 = L5_2.heroes
  if L6_2 then
    L6_2 = pairs
    L7_2 = L5_2.heroes
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = tonumber
      L12_2 = L9_2
      L11_2 = L11_2(L12_2)
      L12_2 = A0_2._caches
      L12_2 = L12_2.hero_equip
      L12_2[L11_2] = nil
      L12_2 = A0_2._caches
      L12_2 = L12_2.evolve_info
      L12_2[L11_2] = nil
      L12_2 = A0_2._caches
      L12_2 = L12_2.hero_gs
      L12_2[L11_2] = nil
      L12_2 = A0_2._caches
      L12_2 = L12_2.can_equip_items
      L12_2[L11_2] = nil
      L12_2 = A0_2._caches
      L12_2 = L12_2.resonance
      L12_2[L11_2] = nil
      L12_2 = pairs
      L13_2 = L10_2
      L12_2, L13_2, L14_2 = L12_2(L13_2)
      for L15_2, L16_2 in L12_2, L13_2, L14_2 do
        L17_2 = string
        L17_2 = L17_2.match
        L18_2 = L15_2
        L19_2 = "^skin(%d+)_level$"
        L17_2 = L17_2(L18_2, L19_2)
        L18_2 = L1_1.skins
        L18_2 = L18_2.by_hero_id
        L18_2 = L18_2[L11_2]
        L19_2 = tonumber
        L20_2 = L16_2
        L19_2 = L19_2(L20_2)
        if L19_2 == 1 and L18_2 then
          L19_2 = ipairs
          L20_2 = L18_2
          L19_2, L20_2, L21_2 = L19_2(L20_2)
          for L22_2, L23_2 in L19_2, L20_2, L21_2 do
            L24_2 = L23_2.slot_id
            L25_2 = tonumber
            L26_2 = L17_2
            L25_2 = L25_2(L26_2)
            if L24_2 == L25_2 then
              L24_2 = L23_2.is_default
              if not L24_2 then
                L25_2 = A0_2
                L24_2 = A0_2.set_new_skin_for_hero
                L26_2 = L23_2.id
                L27_2 = true
                L24_2(L25_2, L26_2, L27_2)
                break
              end
            end
          end
        end
        L19_2 = string
        L19_2 = L19_2.find
        L20_2 = L15_2
        L21_2 = "relic_slot"
        L19_2 = L19_2(L20_2, L21_2)
        if L19_2 then
          L19_2 = A0_2._caches
          L19_2 = L19_2.has_relic_for_hero
          L19_2[L11_2] = nil
        end
        L19_2 = string
        L19_2 = L19_2.find
        L20_2 = L15_2
        L21_2 = "relic"
        L19_2 = L19_2(L20_2, L21_2)
        if L19_2 then
          L19_2 = A0_2._caches
          L19_2.used_relics = nil
        end
      end
    end
    L6_2 = A0_2._caches
    L7_2 = {}
    L6_2.item_requirements_data = L7_2
    L6_2 = A0_2._caches
    L6_2.has_hero_for_skill_upgrade = nil
    L6_2 = A0_2._caches
    L6_2.has_hero_for_summon = nil
    L6_2 = A0_2._caches
    L6_2.has_hero_for_upgrade = nil
    L6_2 = A0_2._caches
    L6_2.has_any_applicable_for_heroes = nil
    L6_2 = A0_2._caches
    L6_2.has_relic_on_hero = nil
  end
  L6_2 = L5_2.pets
  if L6_2 then
    L6_2 = pairs
    L7_2 = L5_2.pets
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = tonumber
      L12_2 = L9_2
      L11_2 = L11_2(L12_2)
      if L11_2 then
        L12_2 = A0_2._caches
        L12_2 = L12_2.pets_gs
        L12_2[L11_2] = nil
      end
    end
    L6_2 = A0_2._caches
    L6_2.have_pet = true
  end
  L6_2 = L5_2.titans
  if L6_2 then
    L6_2 = pairs
    L7_2 = L5_2.titans
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = tonumber
      L12_2 = L9_2
      L11_2 = L11_2(L12_2)
      if L11_2 then
        L12_2 = A0_2._caches
        L12_2 = L12_2.titans_gs
        L12_2[L11_2] = nil
      end
      L12_2 = pairs
      L13_2 = L10_2
      L12_2, L13_2, L14_2 = L12_2(L13_2)
      for L15_2, L16_2 in L12_2, L13_2, L14_2 do
        L17_2 = string
        L17_2 = L17_2.match
        L18_2 = L15_2
        L19_2 = "^skin(%d+)_level$"
        L17_2 = L17_2(L18_2, L19_2)
        L18_2 = L1_1.titans_skins
        L18_2 = L18_2.by_hero_id
        L18_2 = L18_2[L11_2]
        L19_2 = tonumber
        L20_2 = L16_2
        L19_2 = L19_2(L20_2)
        if L19_2 == 1 and L18_2 then
          L19_2 = ipairs
          L20_2 = L18_2
          L19_2, L20_2, L21_2 = L19_2(L20_2)
          for L22_2, L23_2 in L19_2, L20_2, L21_2 do
            L24_2 = L23_2.slot_id
            L25_2 = tonumber
            L26_2 = L17_2
            L25_2 = L25_2(L26_2)
            if L24_2 == L25_2 then
              L24_2 = L23_2.is_default
              if not L24_2 then
                L25_2 = A0_2
                L24_2 = A0_2.set_new_skin_for_titan
                L26_2 = L23_2.id
                L27_2 = true
                L24_2(L25_2, L26_2, L27_2)
                break
              end
            end
          end
        end
        L19_2 = string
        L19_2 = L19_2.find
        L20_2 = L15_2
        L21_2 = "relic"
        L19_2 = L19_2(L20_2, L21_2)
        if L19_2 then
          L19_2 = A0_2._caches
          L19_2.used_titans_relics = nil
        end
      end
    end
    L6_2 = A0_2._caches
    L7_2 = {}
    L6_2.titan_item_requirements_data = L7_2
    L6_2 = A0_2._caches
    L6_2.has_any_applicable_for_titans = nil
  end
  L6_2 = L5_2.inventory
  if L6_2 then
    L6_2 = A0_2._caches
    L7_2 = {}
    L6_2.can_craft_items = L7_2
    L6_2 = A0_2._caches
    L7_2 = {}
    L6_2.item_requirements_data = L7_2
    L6_2 = A0_2._caches
    L7_2 = {}
    L6_2.equip_info = L7_2
    L6_2 = A0_2._caches
    L7_2 = {}
    L6_2.hero_equip = L7_2
    L6_2 = A0_2._caches
    L7_2 = {}
    L6_2.evolve_info = L7_2
    L6_2 = A0_2._caches
    L7_2 = {}
    L6_2.stones_info = L7_2
    L6_2 = A0_2._caches
    L7_2 = {}
    L6_2.can_equip_items = L7_2
    L6_2 = A0_2._caches
    L6_2.has_hero_for_summon = nil
    L6_2 = A0_2._caches
    L6_2.has_hero_for_upgrade = nil
    L6_2 = A0_2._caches
    L6_2.has_any_applicable_for_heroes = nil
    L6_2 = A0_2._caches
    L6_2.pets_stones = nil
    L6_2 = A0_2._caches
    L6_2.has_titan_for_summon = nil
    L6_2 = A0_2._caches
    L6_2.has_any_applicable_for_titans = nil
    L6_2 = L5_2.inventory
    L6_2 = L6_2.relics
    if L6_2 then
      L6_2 = A0_2._caches
      L6_2.relic_tags = nil
      L6_2 = A0_2._caches
      L6_2.relic_quality = nil
      L6_2 = A0_2._caches
      L7_2 = {}
      L6_2.has_relic_for_hero = L7_2
      L6_2 = pairs
      L7_2 = L5_2.inventory
      L7_2 = L7_2.relics
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        if L10_2 ~= "0" then
          L11_2 = A0_2._new_relics
          L11_2[L9_2] = true
        end
      end
    end
    L6_2 = L5_2.inventory
    L6_2 = L6_2.titans_relics
    if L6_2 then
      L6_2 = A0_2._caches
      L6_2.relic_tags = nil
      L6_2 = pairs
      L7_2 = L5_2.inventory
      L7_2 = L7_2.titans_relics
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        if L10_2 ~= "0" then
          L11_2 = A0_2._new_titans_relics
          L11_2[L9_2] = true
        end
      end
    end
    L6_2 = L5_2.inventory
    L6_2 = L6_2.runes
    if L6_2 then
      L6_2 = A0_2._caches
      L6_2.used_runes = nil
      L6_2 = pairs
      L7_2 = L5_2.inventory
      L7_2 = L7_2.runes
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        if L3_2 then
          L11_2 = L3_2[L9_2]
        end
        if not L11_2 and L10_2 ~= "0" then
          L11_2 = A0_2._new_runes
          L11_2[L9_2] = true
        end
      end
    end
    L6_2 = L5_2.inventory
    L6_2 = L6_2.titans_runes
    if L6_2 then
      L6_2 = pairs
      L7_2 = L5_2.inventory
      L7_2 = L7_2.titans_runes
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        if L3_2 then
          L11_2 = L3_2[L9_2]
        end
        if not L11_2 and L10_2 ~= "0" then
          L11_2 = A0_2._new_titans_runes
          L11_2[L9_2] = true
        end
      end
    end
    L6_2 = L5_2.inventory
    L6_2 = L6_2.titans_items
    if L6_2 then
      L6_2 = A0_2._caches
      L7_2 = {}
      L6_2.titans_equip_info = L7_2
      L6_2 = A0_2._caches
      L7_2 = {}
      L6_2.titan_equip = L7_2
      L6_2 = A0_2._caches
      L7_2 = {}
      L6_2.titan_item_requirements_data = L7_2
    end
  end
  L6_2 = L5_2.user
  if L6_2 then
    L6_2 = L5_2.user
    L6_2 = L6_2.team
    if L6_2 then
      L6_2 = A0_2._caches
      L7_2 = {}
      L6_2.hero_max_gs = L7_2
      L6_2 = A0_2._caches
      L7_2 = {}
      L6_2.pets_max_gs = L7_2
      L6_2 = A0_2._caches
      L7_2 = {}
      L6_2.titans_max_gs = L7_2
      L6_2 = L5_2.user
      L6_2 = L6_2.team
      L6_2 = L6_2.level
      if L6_2 then
        L6_2 = {}
        A0_2.premium_hero_actions = L6_2
      end
    end
  end
  L6_2 = L5_2.user
  if L6_2 then
    L6_2 = L5_2.user
    L6_2 = L6_2.resources
    if L6_2 then
      L6_2 = L5_2.user
      L6_2 = L6_2.resources
      L6_2 = L6_2.relic_socket_coins
      if L6_2 then
        L6_2 = A0_2._caches
        L7_2 = {}
        L6_2.resonance = L7_2
        L6_2 = A0_2._caches
        L6_2.has_any_applicable_for_heroes = nil
      end
    end
  end
  L6_2 = L5_2.pair_chests
  if not L6_2 then
    L6_2 = L5_2.quests_daily
    if not L6_2 then
      L6_2 = L5_2.donate
      if not L6_2 then
        goto lbl_424
      end
    end
  end
  L6_2 = A0_2._caches
  L6_2.has_vip_action = nil
  L6_2 = {}
  A0_2.premium_hero_actions = L6_2
  ::lbl_424::
  L6_2 = L5_2.user
  if L6_2 then
    L6_2 = L5_2.user
    L6_2 = L6_2.weekly_hero
    if L6_2 then
      L6_2 = A0_2._caches
      L6_2.has_vip_action = nil
    end
  end
  L6_2 = string
  L6_2 = L6_2.find
  L7_2 = A1_2
  L8_2 = "vip_rewards_collected"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2 = A0_2._caches
    L6_2.has_vip_action = nil
  end
  L6_2 = L5_2.stages
  if L6_2 then
    L6_2 = pairs
    L7_2 = L5_2.stages
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.stars
      if L11_2 then
        L11_2 = A0_2._caches
        L12_2 = A0_2._caches
        L12_2 = L12_2.campaign_stars
        L11_2.old_campaign_stars = L12_2
        L11_2 = A0_2._caches
        L11_2.campaign_stars = nil
        L11_2 = A0_2._caches
        L11_2.next_campaign_task = nil
        break
      end
    end
  end
  if A2_2 then
    L6_2 = A2_2.name
    if L6_2 ~= "start_action" then
      L6_2 = A2_2.name
      if L6_2 ~= "collection_start_action" then
        goto lbl_475
      end
    end
    L6_2 = {}
    A0_2.skins_in_actions = L6_2
    L6_2 = {}
    A0_2.premium_hero_actions = L6_2
  end
  ::lbl_475::
end

L13_1.process_cmd_result = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2._ctx
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._ctx
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get_offer_shop_action
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = pairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.active
    if L9_2 then
      L9_2 = L8_2.def
      L9_2 = L9_2.level
      if L2_2 >= L9_2 then
        L9_2 = string
        L9_2 = L9_2.match
        L10_2 = L8_2.def
        L10_2 = L10_2.name
        L11_2 = "^offer_shop_([%w_]+)"
        L9_2 = L9_2(L10_2, L11_2)
        L10_2 = L8_2.start_at
        L11_2 = A0_2._ctx
        L12_2 = L11_2
        L11_2 = L11_2.get_user_profile_data
        L13_2 = "last_view_time_"
        L14_2 = L9_2
        L13_2 = L13_2 .. L14_2
        L11_2 = L11_2(L12_2, L13_2)
        if not L11_2 then
          L11_2 = 0
        end
        if L10_2 > L11_2 then
          if L9_2 == "diamonds_fund" then
            L13_2 = A0_2
            L12_2 = A0_2.has_diamonds_fund_reward
            L12_2 = L12_2(L13_2)
            if L12_2 then
              L12_2 = true
              return L12_2
            end
          else
            L12_2 = true
            return L12_2
          end
        end
      end
    end
  end
  L4_2 = false
  return L4_2
end

L13_1.has_new_offer_pack = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.offer_shop
  L2_2 = L1_2
  L1_2 = L1_2.get_diamonds_fund_data
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.rewards
  if L2_2 then
    L2_2 = L1_2.rewards
    L2_2 = L2_2.available_rewards
    L2_2 = L2_2[1]
  end
  return L2_2
end

L13_1.has_diamonds_fund_reward = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2._ctx
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._ctx
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get_offer_shop_action
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = pairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.active
    if L9_2 then
      L9_2 = L8_2.def
      L9_2 = L9_2.level
      if L2_2 >= L9_2 then
        L9_2 = true
        return L9_2
      end
    end
  end
  L4_2 = false
  return L4_2
end

L13_1.has_any_offer_pack = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._video_available
  if not L2_2 then
    L2_2 = {}
  end
  A0_2._video_available = L2_2
  L2_2 = A0_2._last_update_video
  if not L2_2 then
    L2_2 = {}
  end
  A0_2._last_update_video = L2_2
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._last_update_video
  L3_2 = L3_2[A1_2]
  if not L3_2 then
    L3_2 = A0_2._last_update_video
    L3_2[A1_2] = L2_2
    L4_2 = A0_2
    L3_2 = A0_2.check_video
    L5_2 = A1_2
    return L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2._last_update_video
  L3_2 = L3_2[A1_2]
  L3_2 = L2_2 - L3_2
  if 5 < L3_2 then
    L3_2 = A0_2._last_update_video
    L3_2[A1_2] = L2_2
    L4_2 = A0_2
    L3_2 = A0_2.check_video
    L5_2 = A1_2
    return L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2._video_available
  L3_2 = L3_2[A1_2]
  return L3_2
end

L13_1.check_video_cached = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._video_available
  if not L2_2 then
    L2_2 = {}
  end
  A0_2._video_available = L2_2
  L2_2 = A0_2._video_available
  L3_2 = A0_2._ctx
  L3_2 = L3_2.video_ad
  L4_2 = L3_2
  L3_2 = L3_2.is_available
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2[A1_2] = L3_2
  L2_2 = A0_2._video_available
  L2_2 = L2_2[A1_2]
  return L2_2
end

L13_1.check_video = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._ctx
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._last_update_offer_video
  if not L2_2 then
    A0_2._last_update_offer_video = L1_2
  end
  L2_2 = A0_2._last_update_offer_video
  L2_2 = L1_2 - L2_2
  if 5 < L2_2 then
    A0_2._last_update_offer_video = L1_2
    L3_2 = A0_2
    L2_2 = A0_2.check_offer_video
    return L2_2(L3_2)
  end
  L2_2 = A0_2._offer_video_available
  return L2_2
end

L13_1.check_offer_video_cached = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._offer_video_available
  if not L1_2 then
    L1_2 = A0_2._ctx
    L1_2 = L1_2.video_ad
    L2_2 = L1_2
    L1_2 = L1_2.is_available
    L3_2 = "offer_shop"
    L1_2 = L1_2(L2_2, L3_2)
    A0_2._offer_video_available = L1_2
    L1_2 = A0_2._offer_video_available
    if L1_2 then
      L1_2 = A0_2._ctx
      L2_2 = L1_2
      L1_2 = L1_2.server_time
      L1_2 = L1_2(L2_2)
      A0_2._last_activate_offer_video = L1_2
    end
  else
    L1_2 = A0_2._ctx
    L1_2 = L1_2.video_ad
    L2_2 = L1_2
    L1_2 = L1_2.is_available
    L3_2 = "offer_shop"
    L1_2 = L1_2(L2_2, L3_2)
    A0_2._offer_video_available = L1_2
  end
  L1_2 = A0_2._offer_video_available
  return L1_2
end

L13_1.check_offer_video = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.check_offer_video
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2._last_view_offer_video
    L2_2 = A0_2._last_activate_offer_video
    L1_2 = L1_2 < L2_2
  end
  return L1_2
end

L13_1.is_new_offer_video = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._ctx
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  A0_2._last_view_offer_video = L1_2
  L1_2 = A0_2._ctx
  L2_2 = L1_2
  L1_2 = L1_2.set_user_profile_data
  L3_2 = "last_view_offer_video"
  L4_2 = A0_2._last_view_offer_video
  L1_2(L2_2, L3_2, L4_2)
end

L13_1.update_offer_video = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2._caches
  L2_2 = {}
  L1_2.used_relics = L2_2
  L1_2 = pairs
  L2_2 = A0_2._ctx
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.is_unlocked
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = L5_2.def
      if L6_2 then
        L7_2 = L1_1
        L8_2 = L7_2
        L7_2 = L7_2.is_hero_disabled
        L9_2 = L6_2
        L7_2 = L7_2(L8_2, L9_2)
        if not L7_2 then
          L8_2 = L5_2
          L7_2 = L5_2.get_relics_chain
          L7_2, L8_2 = L7_2(L8_2)
          L9_2 = ipairs
          L10_2 = L7_2
          L9_2, L10_2, L11_2 = L9_2(L10_2)
          for L12_2, L13_2 in L9_2, L10_2, L11_2 do
            L14_2 = L1_1.relics
            L14_2 = L14_2.by_id
            L15_2 = L13_2.id
            L14_2 = L14_2[L15_2]
            if L14_2 then
              L15_2 = table
              L15_2 = L15_2.insert
              L16_2 = A0_2._caches
              L16_2 = L16_2.used_relics
              L17_2 = {}
              L18_2 = L13_2.id
              L17_2.id = L18_2
              L17_2.def = L14_2
              L18_2 = L13_2.tag
              L17_2.tag = L18_2
              L18_2 = L13_2.slot
              L17_2.slot_id = L18_2
              L18_2 = L6_2.id
              L17_2.hero_id = L18_2
              L15_2(L16_2, L17_2)
            end
          end
        end
      end
    end
  end
end

L13_1.update_used_relics = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = type
  L2_2 = A0_2._caches
  L2_2 = L2_2.used_relics
  L1_2 = L1_2(L2_2)
  if L1_2 == "nil" then
    L2_2 = A0_2
    L1_2 = A0_2.update_used_relics
    L1_2(L2_2)
  end
  L1_2 = A0_2._caches
  L1_2 = L1_2.used_relics
  return L1_2
end

L13_1.get_used_relics = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._new_relics
  L4_2 = A2_2
  L5_2 = "_"
  L6_2 = A1_2
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  return L3_2
end

L13_1.relic_is_new = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = next
  L2_2 = A0_2._new_relics
  L1_2 = L1_2(L2_2)
  L1_2 = not L1_2
  L1_2 = not L1_2
  return L1_2
end

L13_1.has_new_relic = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._new_skins
  L2_2 = next
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  L2_2 = not L2_2
  L2_2 = not L2_2
  return L2_2
end

L13_1.has_new_skin = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2._new_skins
  L3_2 = L1_1.skins
  L3_2 = L3_2.by_hero_id
  L3_2 = L3_2[A1_2]
  L4_2 = false
  if L3_2 then
    L5_2 = ipairs
    L6_2 = L3_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = tostring
      L11_2 = L9_2.id
      L10_2 = L10_2(L11_2)
      L10_2 = L2_2[L10_2]
      L10_2 = not L10_2
      L4_2 = not L10_2
      if L4_2 then
        break
      end
    end
  end
  return L4_2
end

L13_1.has_new_skin_for_hero = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._new_skins
  L3_2 = tostring
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L3_2 = L2_2[L3_2]
  L3_2 = not L3_2
  L3_2 = not L3_2
  return L3_2
end

L13_1.is_new_skin = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2._new_skins
  L4_2 = tostring
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  if A2_2 then
    L5_2 = true
    if L5_2 then
      goto lbl_11
    end
  end
  L5_2 = nil
  ::lbl_11::
  L3_2[L4_2] = L5_2
end

L13_1.set_new_skin_for_hero = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._new_relics
  L4_2 = A2_2
  L5_2 = "_"
  L6_2 = A1_2
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2[L4_2] = nil
end

L13_1.reset_relic_new = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.campaign_trophy_road
  L3_2 = L1_2
  L2_2 = L1_2.calc_all_stars
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._caches
  L3_2.campaign_stars = L2_2
end

L13_1.update_campaign_stars = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = type
  L2_2 = A0_2._caches
  L2_2 = L2_2.campaign_stars
  L1_2 = L1_2(L2_2)
  if L1_2 == "nil" then
    L2_2 = A0_2
    L1_2 = A0_2.update_campaign_stars
    L1_2(L2_2)
  end
  L1_2 = A0_2._caches
  L1_2 = L1_2.campaign_stars
  L2_2 = A0_2._caches
  L2_2 = L2_2.old_campaign_stars
  return L1_2, L2_2
end

L13_1.get_user_campaign_stars = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._caches
  L1_2.next_campaign_task = false
  L1_2 = ipairs
  L2_2 = L1_1.campaign_tasks
  L2_2 = L2_2.by_id_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2._ctx
    L6_2 = L6_2.model
    L6_2 = L6_2.stages
    L7_2 = L5_2.stage_id
    L6_2 = L6_2[L7_2]
    L8_2 = L6_2
    L7_2 = L6_2.is_completed
    L7_2 = L7_2(L8_2)
    if not L7_2 then
      L7_2 = A0_2._caches
      L7_2.next_campaign_task = L4_2
      break
    end
  end
end

L13_1.update_campaign_task = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.instance
  L1_2 = L1_2.tutorial
  L2_2 = L1_2
  L1_2 = L1_2.is_line_complete
  L3_2 = "intro"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L1_2 = nil
    return L1_2
  end
  L1_2 = L1_1.settings
  L1_2 = L1_2.campaign_task_available
  if not L1_2 then
    L1_2 = nil
    return L1_2
  end
  L1_2 = type
  L2_2 = A0_2._caches
  L2_2 = L2_2.next_campaign_task
  L1_2 = L1_2(L2_2)
  if L1_2 == "nil" then
    L2_2 = A0_2
    L1_2 = A0_2.update_campaign_task
    L1_2(L2_2)
  end
  L1_2 = A0_2._caches
  L1_2 = L1_2.next_campaign_task
  return L1_2
end

L13_1.get_campaign_task = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L2_2 = L1_2
  L1_2 = L1_2.get_all_pets_stone
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._caches
  L2_2.pets_stones = L1_2
end

L13_1.update_pets_stones = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = type
  L2_2 = A0_2._caches
  L2_2 = L2_2.pets_stones
  L1_2 = L1_2(L2_2)
  if L1_2 == "nil" then
    L2_2 = A0_2
    L1_2 = A0_2.update_pets_stones
    L1_2(L2_2)
  end
  L1_2 = A0_2._caches
  L1_2 = L1_2.pets_stones
  return L1_2
end

L13_1.get_all_pets_stones = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._caches
  L2_2 = L2_2.pets_gs
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L2_2 = A0_2._caches
    L2_2 = L2_2.pets_gs
    L2_2 = L2_2[A1_2]
    return L2_2
  end
  L2_2 = A0_2._ctx
  L2_2 = L2_2.model
  L2_2 = L2_2.pets
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2
  L2_2 = L2_2.dump
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L2_2.selected_at = L3_2
  L3_2 = L9_1
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.gs
  L5_2 = A0_2._caches
  L5_2 = L5_2.pets_gs
  L5_2[A1_2] = L4_2
  return L4_2
end

L13_1.get_pet_gs = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._caches
  L2_2 = L2_2.pets_max_gs
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L2_2 = A0_2._caches
    L2_2 = L2_2.pets_max_gs
    L2_2 = L2_2[A1_2]
    return L2_2
  end
  L2_2 = L7_1.get_ideal
  L3_2 = A1_2
  L4_2 = A0_2._ctx
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.team
  L4_2 = L4_2.level
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L2_2.selected_at = L3_2
  L3_2 = L9_1
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.gs
  L5_2 = A0_2._caches
  L5_2 = L5_2.pets_max_gs
  L5_2[A1_2] = L4_2
  return L4_2
end

L13_1.get_pet_max_gs = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = type
  L2_2 = A0_2._caches
  L2_2 = L2_2.have_pet
  L1_2 = L1_2(L2_2)
  if L1_2 == "nil" then
    L1_2 = A0_2._caches
    L2_2 = A0_2._ctx
    L2_2 = L2_2.model
    L2_2 = L2_2.pets
    L3_2 = L2_2
    L2_2 = L2_2.have_pet
    L2_2 = L2_2(L3_2)
    L1_2.have_pet = L2_2
  end
  L1_2 = A0_2._caches
  L1_2 = L1_2.have_pet
  return L1_2
end

L13_1.have_pet = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A1_2
  L2_2 = A1_2.all_slots_upgraded
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A1_2.rank
    L3_2 = L2_1.max_pet_rank
    L2_2 = L2_2 < L3_2
    return L2_2
  end
end

L13_1.pet_ready_to_improve = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2
  L2_2 = A1_2.has_skill_for_upgrade
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  if L2_2 then
    L5_2 = A0_2._ctx
    L5_2 = L5_2.model
    L5_2 = L5_2.user
    L5_2 = L5_2.resources
    L5_2 = L5_2.pet_fragments
    if L3_2 <= L5_2 then
      L5_2 = A0_2._ctx
      L5_2 = L5_2.model
      L5_2 = L5_2.user
      L6_2 = L5_2
      L5_2 = L5_2.get_skillpoints
      L7_2 = A0_2._ctx
      L8_2 = L7_2
      L7_2 = L7_2.server_time
      L7_2, L8_2 = L7_2(L8_2)
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L5_2 = 0 < L5_2
      L6_2 = L4_2
      return L5_2, L6_2
    end
  end
  L5_2 = false
  return L5_2
end

L13_1.has_skill_upgrade_for_pet = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.pets
  L3_2 = L3_2[A1_2]
  L5_2 = L3_2
  L4_2 = L3_2.is_unlocked
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.has_stones_for_evolve
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.pet_ready_to_improve
      L6_2 = L3_2
      L4_2 = L4_2(L5_2, L6_2)
    end
    return L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.has_stones_for_hero
  L6_2 = L3_2
  return L4_2(L5_2, L6_2)
end

L13_1.is_smth_new_for_pet = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = type
  L2_2 = A0_2._caches
  L2_2 = L2_2.used_runes
  L1_2 = L1_2(L2_2)
  if L1_2 == "nil" then
    L2_2 = A0_2
    L1_2 = A0_2.update_used_runes
    L1_2(L2_2)
  end
  L1_2 = A0_2._caches
  L1_2 = L1_2.used_runes
  return L1_2
end

L13_1.get_used_runes = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2._caches
  L2_2 = {}
  L1_2.used_runes = L2_2
  L1_2 = pairs
  L2_2 = A0_2._ctx
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.is_unlocked
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = L5_2.def
      if L6_2 then
        L7_2 = L1_1
        L8_2 = L7_2
        L7_2 = L7_2.is_hero_disabled
        L9_2 = L6_2
        L7_2 = L7_2(L8_2, L9_2)
        if not L7_2 then
          L8_2 = L5_2
          L7_2 = L5_2.get_runes
          L7_2 = L7_2(L8_2)
          L8_2 = pairs
          L9_2 = L7_2
          L8_2, L9_2, L10_2 = L8_2(L9_2)
          for L11_2, L12_2 in L8_2, L9_2, L10_2 do
            L13_2 = table
            L13_2 = L13_2.insert
            L14_2 = A0_2._caches
            L14_2 = L14_2.used_runes
            L15_2 = {}
            L16_2 = L12_2.id
            L15_2.id = L16_2
            L16_2 = L12_2.def
            L15_2.def = L16_2
            L16_2 = L12_2.level
            L15_2.level = L16_2
            L16_2 = L6_2.id
            L15_2.hero_id = L16_2
            L15_2.slot_id = L11_2
            L13_2(L14_2, L15_2)
          end
        end
      end
    end
  end
end

L13_1.update_used_runes = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._new_runes
  L4_2 = A1_2
  L5_2 = "_"
  L6_2 = A2_2
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  return L3_2
end

L13_1.rune_is_new = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._new_titans_runes
  L4_2 = A1_2
  L5_2 = "_"
  L6_2 = A2_2
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  return L3_2
end

L13_1.titans_rune_is_new = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = next
  L2_2 = A0_2._new_titans_runes
  L1_2 = L1_2(L2_2)
  L1_2 = not L1_2
  L1_2 = not L1_2
  return L1_2
end

L13_1.has_new_titans_rune = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._new_titans_runes
  L4_2 = A1_2
  L5_2 = "_"
  L6_2 = A2_2
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2[L4_2] = nil
end

L13_1.reset_titans_rune_new = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = next
  L2_2 = A0_2._new_runes
  L1_2 = L1_2(L2_2)
  L1_2 = not L1_2
  L1_2 = not L1_2
  return L1_2
end

L13_1.has_new_rune = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._new_runes
  L4_2 = A1_2
  L5_2 = "_"
  L6_2 = A2_2
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2[L4_2] = nil
end

L13_1.reset_rune_new = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  A0_2._new_relics = L1_2
  L1_2 = {}
  A0_2._new_skins = L1_2
  L1_2 = {}
  A0_2._new_runes = L1_2
  L1_2 = {}
  A0_2._new_titans_runes = L1_2
  L1_2 = {}
  A0_2._new_titans_relics = L1_2
  L1_2 = {}
  A0_2._new_titans_skins = L1_2
  L1_2 = A0_2._ctx
  L2_2 = L1_2
  L1_2 = L1_2.set_user_profile_data
  L3_2 = "new_relics"
  L4_2 = A0_2._new_relics
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2._ctx
  L2_2 = L1_2
  L1_2 = L1_2.set_user_profile_data
  L3_2 = "skins_for_heroes"
  L4_2 = A0_2._new_skins
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2._ctx
  L2_2 = L1_2
  L1_2 = L1_2.set_user_profile_data
  L3_2 = "new_runes"
  L4_2 = A0_2._new_runes
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2._ctx
  L2_2 = L1_2
  L1_2 = L1_2.set_user_profile_data
  L3_2 = "new_titans_runes"
  L4_2 = A0_2._new_titans_runes
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2._ctx
  L2_2 = L1_2
  L1_2 = L1_2.set_user_profile_data
  L3_2 = "new_titans_relics"
  L4_2 = A0_2._new_titans_relics
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2._ctx
  L2_2 = L1_2
  L1_2 = L1_2.set_user_profile_data
  L3_2 = "skins_for_titans"
  L4_2 = A0_2._new_titans_skins
  L1_2(L2_2, L3_2, L4_2)
end

L13_1.on_init_world = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.get_user_profile_data
  L4_2 = "champion_privileges"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = -1
  end
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.champion_privileges
  L4_2 = L3_2
  L3_2 = L3_2.extend_enabled
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A0_2._ctx
    L4_2 = L4_2.model
    L4_2 = L4_2.champion_privileges
    L5_2 = L4_2
    L4_2 = L4_2.get_end_at
    L4_2 = L4_2(L5_2)
    if L2_2 ~= L4_2 then
      L4_2 = true
      return L4_2
    end
  end
  L4_2 = false
  return L4_2
end

L13_1.has_champion_privileges_sale = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._caches
  L2_2 = L2_2.titans_gs
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L2_2 = A0_2._caches
    L2_2 = L2_2.titans_gs
    L2_2 = L2_2[A1_2]
    return L2_2
  end
  L2_2 = A0_2._ctx
  L2_2 = L2_2.model
  L2_2 = L2_2.titans
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2
  L2_2 = L2_2.dump
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L2_2.selected_at = L3_2
  L3_2 = L10_1
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.gs
  L5_2 = A0_2._caches
  L5_2 = L5_2.titans_gs
  L5_2[A1_2] = L4_2
  return L4_2
end

L13_1.get_titan_gs = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._caches
  L2_2 = L2_2.titans_max_gs
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L2_2 = A0_2._caches
    L2_2 = L2_2.titans_max_gs
    L2_2 = L2_2[A1_2]
    return L2_2
  end
  L2_2 = L8_1.get_ideal
  L3_2 = A1_2
  L4_2 = A0_2._ctx
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.team
  L4_2 = L4_2.level
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L2_2.selected_at = L3_2
  L3_2 = L10_1
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.gs
  L5_2 = A0_2._caches
  L5_2 = L5_2.titans_max_gs
  L5_2[A1_2] = L4_2
  return L4_2
end

L13_1.get_titan_max_gs = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2._caches
  L2_2 = L2_2.titans_equip_info
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L3_2 = L2_2[1]
    L4_2 = L2_2[2]
    return L3_2, L4_2
  end
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.inventory
  L3_2 = L3_2.titans_items
  L3_2 = L3_2[A1_2]
  if not L3_2 then
    L3_2 = 0
  end
  L3_2 = 0 < L3_2
  L4_2 = L1_1.titans_items
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  L5_2 = L4_2.fragment_id
  L6_2 = false
  if L5_2 then
    L7_2 = A0_2._ctx
    L7_2 = L7_2.model
    L7_2 = L7_2.inventory
    L7_2 = L7_2.titans_items
    L7_2 = L7_2[L5_2]
    L8_2 = L1_1.titans_items_evolve
    L8_2 = L8_2.by_id
    L9_2 = L4_2.min_star
    L8_2 = L8_2[L9_2]
    L9_2 = L8_2.quality
    L9_2 = L9_2.by_id
    L10_2 = L4_2.quality
    L9_2 = L9_2[L10_2]
    L10_2 = L9_2.need_fragments
    L6_2 = L7_2 >= L10_2
  end
  L7_2 = A0_2._caches
  L7_2 = L7_2.titans_equip_info
  L8_2 = {}
  L9_2 = L3_2
  L10_2 = L6_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2[A1_2] = L8_2
  L7_2 = L3_2
  L8_2 = L6_2
  L9_2 = false
  return L7_2, L8_2, L9_2
end

L13_1.get_titan_equip_info = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._ctx
  L2_2 = L2_2.model
  L2_2 = L2_2.titans
  L2_2 = L2_2[A1_2]
  L4_2 = L2_2
  L3_2 = L2_2.is_unlocked
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.has_stones_for_evolve
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.titan_ready_to_improve
      L5_2 = L2_2
      L3_2 = L3_2(L4_2, L5_2)
    end
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.has_stones_for_hero
  L5_2 = L2_2
  return L3_2(L4_2, L5_2)
end

L13_1.is_smth_new_for_titan = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A1_2
  L2_2 = A1_2.all_slots_upgraded
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A1_2.rank
    L3_2 = L2_1.max_titan_rank
    L2_2 = L2_2 < L3_2
    return L2_2
  end
end

L13_1.titan_ready_to_improve = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2._ctx
  L2_2 = L2_2.model
  L2_2 = L2_2.titans
  L2_2 = L2_2[A1_2]
  L4_2 = L2_2
  L3_2 = L2_2.has_skill_for_upgrade
  L3_2, L4_2 = L3_2(L4_2)
  if L3_2 then
    L5_2 = A0_2._ctx
    L5_2 = L5_2.model
    L5_2 = L5_2.user
    L6_2 = L5_2
    L5_2 = L5_2.get_skillpoints
    L7_2 = A0_2._ctx
    L8_2 = L7_2
    L7_2 = L7_2.server_time
    L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L7_2(L8_2)
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    if 0 < L5_2 then
      L5_2 = ipairs
      L6_2 = L4_2 or L6_2
      if not L4_2 then
        L6_2 = {}
      end
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = A0_2._ctx
        L10_2 = L10_2.model
        L10_2 = L10_2.user
        L11_2 = L10_2
        L10_2 = L10_2.get_resource_value
        L12_2 = L9_2.elemental_stone
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = L9_2.price
        if L10_2 > L11_2 then
          L11_2 = true
          L12_2 = L9_2.skill_id
          return L11_2, L12_2
        end
      end
    end
  end
  L5_2 = false
  return L5_2
end

L13_1.has_skill_upgrade_for_titan = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2
  L2_2 = A0_2.has_equip_for_titan
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = true
    return L2_2
  end
  L3_2 = A1_2
  L2_2 = A1_2.get_equip_info
  L2_2 = L2_2(L3_2)
  L3_2 = 1
  L4_2 = 3
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L15_1[L6_2]
    L8_2 = L2_2[L7_2]
    L10_2 = A1_2
    L9_2 = A1_2.get_curr_equip_id
    L11_2 = L6_2
    L9_2 = L9_2(L10_2, L11_2)
    if L8_2 and L8_2 ~= 0 and not L9_2 then
      L10_2 = L1_1.titans_items
      L10_2 = L10_2.by_id
      L10_2 = L10_2[L8_2]
      L12_2 = A0_2
      L11_2 = A0_2.get_titan_equip_info
      L13_2 = L8_2
      L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
      if L13_2 then
        L14_2 = L10_2.level
        L15_2 = A1_2.level
        if L14_2 <= L15_2 then
          L14_2 = true
          return L14_2
        end
      end
    end
  end
  L3_2 = false
  return L3_2
end

L13_1.has_or_can_find_equip_for_titan = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2._caches
  L2_2 = L2_2.titan_equip
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = L2_2[1]
    return L3_2
  end
  L4_2 = A1_2
  L3_2 = A1_2.get_equip_info
  L3_2 = L3_2(L4_2)
  L4_2 = 0
  L5_2 = 1
  L6_2 = 3
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L15_1[L8_2]
    L10_2 = L3_2[L9_2]
    L12_2 = A1_2
    L11_2 = A1_2.get_curr_equip_id
    L13_2 = L8_2
    L11_2 = L11_2(L12_2, L13_2)
    if L10_2 and L10_2 ~= 0 then
      if not L11_2 then
        L12_2 = L1_1.titans_items
        L12_2 = L12_2.by_id
        L12_2 = L12_2[L10_2]
        L14_2 = A0_2
        L13_2 = A0_2.get_titan_equip_info
        L15_2 = L10_2
        L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2)
        if L13_2 or L14_2 then
          L16_2 = L12_2.level
          L17_2 = A1_2.level
          if L16_2 <= L17_2 then
            L16_2 = A0_2._caches
            L16_2 = L16_2.titan_equip
            L17_2 = A1_2.id
            L18_2 = {}
            L19_2 = true
            L18_2[1] = L19_2
            L16_2[L17_2] = L18_2
            L16_2 = true
            return L16_2
          end
        end
      else
        L4_2 = L4_2 + 1
      end
    end
  end
  if L4_2 == 3 then
    L5_2 = A1_2.rank
    L6_2 = L2_1.max_titan_rank
    if L5_2 < L6_2 then
      L5_2 = A0_2._caches
      L5_2 = L5_2.titan_equip
      L6_2 = A1_2.id
      L7_2 = {}
      L8_2 = true
      L9_2 = true
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L5_2[L6_2] = L7_2
      L5_2 = true
      return L5_2
    end
  end
  L5_2 = A0_2._caches
  L5_2 = L5_2.titan_equip
  L6_2 = A1_2.id
  L7_2 = {}
  L8_2 = false
  L7_2[1] = L8_2
  L5_2[L6_2] = L7_2
  L5_2 = false
  return L5_2
end

L13_1.has_equip_for_titan = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = type
  L2_2 = A0_2._caches
  L2_2 = L2_2.has_titan_for_summon
  L1_2 = L1_2(L2_2)
  if L1_2 ~= "nil" then
    L1_2 = A0_2._caches
    L1_2 = L1_2.has_titan_for_summon
    return L1_2
  end
  L1_2 = A0_2._ctx
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = pairs
  L3_2 = L1_1._titans_with_stone
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2[1]
    if L7_2 then
      L8_2 = L12_1.is_unit_active
      L9_2 = L7_2
      L10_2 = L1_2
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L8_2 = A0_2._ctx
        L8_2 = L8_2.model
        L8_2 = L8_2.titans
        L9_2 = L7_2.id
        L8_2 = L8_2[L9_2]
        L10_2 = L8_2
        L9_2 = L8_2.is_unlocked
        L9_2 = L9_2(L10_2)
        if not L9_2 then
          L9_2 = A0_2._ctx
          L9_2 = L9_2.model
          L9_2 = L9_2.inventory
          L11_2 = L9_2
          L10_2 = L9_2.get_items_count
          L12_2 = L5_2
          L10_2 = L10_2(L11_2, L12_2)
          L12_2 = L8_2
          L11_2 = L8_2.get_stones_for_open
          L11_2 = L11_2(L12_2)
          if L10_2 >= L11_2 then
            L12_2 = A0_2._caches
            L12_2.has_titan_for_summon = true
            L12_2 = true
            return L12_2
          end
        end
      end
    end
  end
  L2_2 = A0_2._caches
  L2_2.has_titan_for_summon = false
end

L13_1.has_titan_for_open = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = type
  L2_2 = A0_2._caches
  L2_2 = L2_2.has_any_applicable_for_titans
  L1_2 = L1_2(L2_2)
  if L1_2 ~= "nil" then
    L1_2 = A0_2._caches
    L1_2 = L1_2.has_any_applicable_for_titans
    return L1_2
  end
  L1_2 = false
  L2_2 = A0_2._ctx
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L3_2 = require
  L4_2 = "client.config"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.gui_mechanics_lv_show
  L4_2 = L4_2.view_skins_tab
  if L2_2 >= L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.has_new_titan_skin
    L4_2 = L4_2(L5_2)
    L1_2 = L4_2
  end
  if not L1_2 then
    L4_2 = A0_2._ctx
    L5_2 = L4_2
    L4_2 = L4_2.server_time
    L4_2 = L4_2(L5_2)
    L5_2 = pairs
    L6_2 = L1_1._titans_with_stone
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L9_2[1]
      L11_2 = L12_1.is_unit_active
      L12_2 = L10_2
      L13_2 = L4_2
      L11_2 = L11_2(L12_2, L13_2)
      if L11_2 then
        L12_2 = A0_2
        L11_2 = A0_2.is_smth_new_for_titan
        L13_2 = L10_2.id
        L11_2 = L11_2(L12_2, L13_2)
        L1_2 = L11_2
        if L1_2 then
          break
        end
      end
    end
  end
  L4_2 = A0_2._caches
  L4_2.has_any_applicable_for_titans = L1_2
  return L1_2
end

L13_1.has_any_applicable_for_titans = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2
  L3_2 = A0_2.skins_in_actions
  if not L3_2 then
    L3_2 = {}
    A0_2.skins_in_actions = L3_2
  end
  L3_2 = A0_2.skins_in_actions
  L3_2 = L3_2[A2_2]
  if L3_2 then
    L4_2 = ipairs
    L5_2 = L3_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.end_at
      if A1_2 < L9_2 then
        L9_2 = L8_2.data
        return L9_2
      end
    end
    L4_2 = false
    return L4_2
  end
  L4_2 = {}
  L3_2 = L4_2
  L4_2 = A0_2._ctx
  L4_2 = L4_2.model
  L4_2 = L4_2.actions
  L6_2 = L4_2
  L5_2 = L4_2.get
  L7_2 = "skin_packs"
  L8_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L5_2.active
  if L6_2 then
    L6_2 = L5_2.sale_def
    L6_2 = L6_2.items
    if L6_2 then
      L6_2 = pairs
      L7_2 = L5_2.sale_def
      L7_2 = L7_2.items
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        L11_2 = L10_2.item_id
        if L11_2 == A2_2 then
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = L3_2
          L13_2 = {}
          L14_2 = L5_2.end_at
          if not L14_2 then
            L14_2 = 0
          end
          L13_2.end_at = L14_2
          L13_2.data = "skin_packs"
          L11_2(L12_2, L13_2)
        end
      end
    end
  end
  L7_2 = L4_2
  L6_2 = L4_2.get
  L8_2 = "fortune_action"
  L9_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L6_2.active
  if L7_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.season_def
    L7_2 = L7_2.unique_rewards
    L8_2 = ipairs
    L9_2 = L7_2.by_variant_sorted
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.type
      L14_2 = L2_1.reward_type
      L14_2 = L14_2.skin
      if L13_2 == L14_2 then
        L13_2 = L12_2.id
        if L13_2 == A2_2 then
          L13_2 = nil
          L14_2 = L6_2.def
          L14_2 = L14_2.special_text
          if L14_2 then
            L14_2 = L6_2.def
            L14_2 = L14_2.special_text
            if L14_2 ~= "" then
            end
          end
          L14_2 = table
          L14_2 = L14_2.insert
          L15_2 = L3_2
          L16_2 = {}
          L17_2 = L6_2.end_at
          if not L17_2 then
            L17_2 = 0
          end
          L16_2.end_at = L17_2
          L17_2 = {}
          L17_2.name = "fortune_action"
          L17_2.special_text = L13_2
          L16_2.data = L17_2
          L14_2(L15_2, L16_2)
        end
      end
    end
  end
  L8_2 = L4_2
  L7_2 = L4_2.get
  L9_2 = "legend_packs"
  L10_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L7_2.active
  if L8_2 then
    L8_2 = L7_2.sale_def
    L9_2 = ipairs
    L10_2 = L8_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L13_2.skin_id
      if L14_2 then
        L14_2 = L13_2.skin_id
        if L14_2 == A2_2 then
          L14_2 = table
          L14_2 = L14_2.insert
          L15_2 = L3_2
          L16_2 = {}
          L17_2 = L7_2.end_at
          if not L17_2 then
            L17_2 = 0
          end
          L16_2.end_at = L17_2
          L16_2.data = "legend_packs"
          L14_2(L15_2, L16_2)
        end
      end
    end
  end
  L9_2 = L4_2
  L8_2 = L4_2.get
  L10_2 = "collection"
  L11_2 = A1_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = L8_2.active
  if L9_2 then
    L9_2 = L8_2.current_season
    if L9_2 then
      L9_2 = nil
      L10_2 = L8_2.current_season
      L10_2 = L10_2.chest
      L10_2 = L10_2.list
      if L10_2 then
        L10_2 = ipairs
        L11_2 = L8_2.current_season
        L11_2 = L11_2.chest
        L11_2 = L11_2.list
        L11_2 = L11_2.by_id_sorted
        L10_2, L11_2, L12_2 = L10_2(L11_2)
        for L13_2, L14_2 in L10_2, L11_2, L12_2 do
          L15_2 = L14_2.drop_type
          L16_2 = L2_1.drop_type
          L16_2 = L16_2.skin
          if L15_2 == L16_2 then
            L15_2 = L14_2.reward_id
            if L15_2 == A2_2 then
              L9_2 = "collection"
            end
          end
        end
      end
      if not L9_2 then
        L10_2 = L8_2.current_season
        L10_2 = L10_2.complete_rewards
        if L10_2 then
          L10_2 = ipairs
          L11_2 = L8_2.current_season
          L11_2 = L11_2.complete_rewards
          L11_2 = L11_2.list
          L11_2 = L11_2.by_id_sorted
          L10_2, L11_2, L12_2 = L10_2(L11_2)
          for L13_2, L14_2 in L10_2, L11_2, L12_2 do
            L15_2 = L14_2.drop_type
            L16_2 = L2_1.drop_type
            L16_2 = L16_2.skin
            if L15_2 == L16_2 then
              L15_2 = L14_2.reward_id
              if L15_2 == A2_2 then
                L9_2 = "collection"
              end
            end
          end
        end
      end
      if not L9_2 then
        L10_2 = L8_2.current_season
        L10_2 = L10_2.road
        if L10_2 then
          L10_2 = pairs
          L11_2 = L8_2.current_season
          L11_2 = L11_2.road
          L11_2 = L11_2.list
          L11_2 = L11_2.by_id
          L10_2, L11_2, L12_2 = L10_2(L11_2)
          for L13_2, L14_2 in L10_2, L11_2, L12_2 do
            L15_2 = L14_2.reward_type
            L16_2 = L2_1.reward_type
            L16_2 = L16_2.skin
            if L15_2 == L16_2 then
              L15_2 = L14_2.reward_id
              if L15_2 == A2_2 then
                L9_2 = "collection"
              end
            end
          end
        end
      end
      if L9_2 then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L3_2
        L12_2 = {}
        L13_2 = L8_2.end_at
        if not L13_2 then
          L13_2 = 0
        end
        L12_2.end_at = L13_2
        L12_2.data = L9_2
        L10_2(L11_2, L12_2)
      end
    end
  end
  L10_2 = L4_2
  L9_2 = L4_2.get
  L11_2 = "guild_battle_pass"
  L12_2 = A1_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = L9_2.active
  if L10_2 then
    L10_2 = A0_2._ctx
    L10_2 = L10_2.model
    L10_2 = L10_2.guild_battle_pass_rewards
    L11_2 = L10_2
    L10_2 = L10_2.get_defs_list
    L10_2 = L10_2(L11_2)
    L11_2 = pairs
    L12_2 = L10_2
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L16_2 = L15_2.reward_type
      L17_2 = L2_1.reward_type
      L17_2 = L17_2.skin
      if L16_2 == L17_2 then
        L16_2 = L15_2.reward_id
        if A2_2 == L16_2 then
          L16_2 = table
          L16_2 = L16_2.insert
          L17_2 = L3_2
          L18_2 = {}
          L19_2 = L9_2.end_at
          if not L19_2 then
            L19_2 = 0
          end
          L18_2.end_at = L19_2
          L18_2.data = "guild_battle_pass"
          L16_2(L17_2, L18_2)
        end
      end
    end
  end
  L10_2 = L4_2.vip_tree
  L11_2 = L10_2
  L10_2 = L10_2.is_skin_in_action_available
  L12_2 = A1_2
  L13_2 = A2_2
  L10_2, L11_2 = L10_2(L11_2, L12_2, L13_2)
  if L10_2 then
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L3_2
    L14_2 = {}
    L15_2 = L11_2 or L15_2
    if not L11_2 then
      L15_2 = 0
    end
    L14_2.end_at = L15_2
    L14_2.data = "vip_tree"
    L12_2(L13_2, L14_2)
  end
  L12_2 = L4_2.cyber
  L13_2 = L12_2
  L12_2 = L12_2.is_skin_in_action_available
  L14_2 = A1_2
  L15_2 = A2_2
  L12_2, L13_2 = L12_2(L13_2, L14_2, L15_2)
  if L12_2 then
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L3_2
    L16_2 = {}
    L17_2 = L13_2 or L17_2
    if not L13_2 then
      L17_2 = 0
    end
    L16_2.end_at = L17_2
    L16_2.data = "cyber"
    L14_2(L15_2, L16_2)
  end
  L14_2 = L4_2.treasure
  L15_2 = L14_2
  L14_2 = L14_2.is_skin_in_action_available
  L16_2 = A1_2
  L17_2 = A2_2
  L14_2, L15_2 = L14_2(L15_2, L16_2, L17_2)
  if L14_2 then
    L16_2 = {}
    L16_2.name = "treasure"
    if L14_2 == "pass" then
      L16_2.wnd_action = "show_pass_modal"
    end
    L17_2 = table
    L17_2 = L17_2.insert
    L18_2 = L3_2
    L19_2 = {}
    L20_2 = L15_2 or L20_2
    if not L15_2 then
      L20_2 = 0
    end
    L19_2.end_at = L20_2
    L19_2.data = L16_2
    L17_2(L18_2, L19_2)
  end
  L16_2 = L4_2.bastion
  L17_2 = L16_2
  L16_2 = L16_2.is_skin_in_action_available
  L18_2 = A1_2
  L19_2 = A2_2
  L16_2, L17_2 = L16_2(L17_2, L18_2, L19_2)
  if L16_2 then
    L18_2 = table
    L18_2 = L18_2.insert
    L19_2 = L3_2
    L20_2 = {}
    L21_2 = L17_2 or L21_2
    if not L17_2 then
      L21_2 = 0
    end
    L20_2.end_at = L21_2
    L20_2.data = "bastion"
    L18_2(L19_2, L20_2)
  end
  L18_2 = L4_2.clanwar
  L19_2 = L18_2
  L18_2 = L18_2.is_skin_in_action_available
  L20_2 = A1_2
  L21_2 = A2_2
  L18_2, L19_2 = L18_2(L19_2, L20_2, L21_2)
  if L18_2 then
    L20_2 = table
    L20_2 = L20_2.insert
    L21_2 = L3_2
    L22_2 = {}
    L23_2 = L19_2 or L23_2
    if not L19_2 then
      L23_2 = 0
    end
    L22_2.end_at = L23_2
    L22_2.data = "clanwar"
    L20_2(L21_2, L22_2)
  end
  L20_2 = A0_2._ctx
  L20_2 = L20_2.festive_controller
  L20_2 = L20_2.league
  L21_2 = L4_2.festive_event
  L22_2 = L21_2
  L21_2 = L21_2.is_skin_in_action_available
  L23_2 = A1_2
  L24_2 = A2_2
  L25_2 = L20_2
  L21_2, L22_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
  if L21_2 then
    L23_2 = {}
    L23_2.name = "festive_event"
    L24_2 = "festive_event_"
    L25_2 = L21_2
    L24_2 = L24_2 .. L25_2
    L23_2.wnd_type = L24_2
    L24_2 = table
    L24_2 = L24_2.insert
    L25_2 = L3_2
    L26_2 = {}
    L27_2 = L22_2 or L27_2
    if not L22_2 then
      L27_2 = 0
    end
    L26_2.end_at = L27_2
    L26_2.data = L23_2
    L24_2(L25_2, L26_2)
  end
  L23_2 = A0_2._ctx
  L23_2 = L23_2.depths_chaos_event_controller
  L23_2 = L23_2.league
  L24_2 = L4_2.depths_chaos
  L25_2 = L24_2
  L24_2 = L24_2.is_skin_in_action_available
  L26_2 = A1_2
  L27_2 = A2_2
  L28_2 = L23_2
  L24_2, L25_2 = L24_2(L25_2, L26_2, L27_2, L28_2)
  if L24_2 then
    L26_2 = {}
    L26_2.name = "depths_chaos"
    L26_2.special_text = "depths_chaos_common"
    L27_2 = "depths_chaos_event_"
    L28_2 = L24_2
    L27_2 = L27_2 .. L28_2
    L26_2.wnd_type = L27_2
    L27_2 = table
    L27_2 = L27_2.insert
    L28_2 = L3_2
    L29_2 = {}
    L30_2 = L25_2 or L30_2
    if not L25_2 then
      L30_2 = 0
    end
    L29_2.end_at = L30_2
    L29_2.data = L26_2
    L27_2(L28_2, L29_2)
  end
  L26_2 = L4_2.hero_event
  L27_2 = L26_2
  L26_2 = L26_2.is_skin_in_action_available
  L28_2 = A1_2
  L29_2 = A2_2
  L26_2, L27_2 = L26_2(L27_2, L28_2, L29_2)
  if L26_2 then
    L28_2 = table
    L28_2 = L28_2.insert
    L29_2 = L3_2
    L30_2 = {}
    L31_2 = L27_2 or L31_2
    if not L27_2 then
      L31_2 = 0
    end
    L30_2.end_at = L31_2
    L30_2.data = "hero_event"
    L28_2(L29_2, L30_2)
  end
  L28_2 = A0_2.skins_in_actions
  L28_2[A2_2] = L3_2
  L28_2 = L3_2[1]
  if L28_2 then
    L28_2 = L3_2[1]
    L28_2 = L28_2.data
    return L28_2
  end
  L28_2 = false
  return L28_2
end

L13_1.is_skin_in_action_available = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L3_2 = A0_2.premium_hero_actions
  if not L3_2 then
    L3_2 = {}
    A0_2.premium_hero_actions = L3_2
  end
  L3_2 = A0_2.premium_hero_actions
  L3_2 = L3_2[A2_2]
  if L3_2 then
    L4_2 = ipairs
    L5_2 = L3_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.end_at
      if A1_2 < L9_2 then
        L9_2 = L3_2
        L10_2 = L8_2.data
        return L9_2, L10_2
      end
    end
    L4_2 = nil
    L5_2 = nil
    return L4_2, L5_2
  end
  L4_2 = {}
  L3_2 = L4_2
  L4_2 = A0_2._ctx
  L4_2 = L4_2.model
  L4_2 = L4_2.actions
  L5_2 = A0_2._ctx
  L5_2 = L5_2.model
  L5_2 = L5_2.heroes
  L5_2 = L5_2[A2_2]
  L6_2 = L5_2.def
  L6_2 = L6_2.soul_stone
  L7_2 = L6_2.id
  L9_2 = L4_2
  L8_2 = L4_2.get
  L10_2 = "legend_packs"
  L11_2 = A1_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = L8_2.active
  if L9_2 then
    L9_2 = L8_2.sale_def
    L10_2 = ipairs
    L11_2 = L9_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L14_2.item_id
      if L15_2 then
        L15_2 = L14_2.item_id
        if L15_2 == L7_2 then
          L15_2 = table
          L15_2 = L15_2.insert
          L16_2 = L3_2
          L17_2 = {}
          L18_2 = L8_2.end_at
          if not L18_2 then
            L18_2 = 0
          end
          L17_2.end_at = L18_2
          L17_2.data = "legend_packs"
          L15_2(L16_2, L17_2)
          break
        end
      end
    end
  end
  L10_2 = L4_2
  L9_2 = L4_2.get
  L11_2 = "legend_hero_offer"
  L12_2 = A1_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = L9_2.active
  if L10_2 then
    L10_2 = L4_2.legend_hero_offer
    L11_2 = L10_2
    L10_2 = L10_2.is_active
    L12_2 = A1_2
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L10_2 = L4_2.legend_hero_offer
      L11_2 = L10_2
      L10_2 = L10_2.get_hero_id_reward
      L12_2 = A1_2
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 == A2_2 then
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L3_2
        L13_2 = {}
        L14_2 = L9_2.end_at
        if not L14_2 then
          L14_2 = 0
        end
        L13_2.end_at = L14_2
        L13_2.data = "legend_hero_offer"
        L11_2(L12_2, L13_2)
      end
    end
  end
  
  function L10_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L1_3 = ipairs
    L2_3 = A0_3 or L2_3
    if not A0_3 then
      L2_3 = {}
    end
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L6_3 = L1_1.legend_hero_offer_rewards
      L6_3 = L6_3.by_id
      L6_3 = L6_3[L5_3]
      if L6_3 then
        L7_3 = L6_3.rewards
        if L7_3 then
          L7_3 = ipairs
          L8_3 = L6_3.rewards
          L8_3 = L8_3.by_num_sorted
          if not L8_3 then
            L8_3 = {}
          end
          L7_3, L8_3, L9_3 = L7_3(L8_3)
          for L10_3, L11_3 in L7_3, L8_3, L9_3 do
            L12_3 = L11_3.type
            L13_3 = L2_1.reward_type
            L13_3 = L13_3.item
            if L12_3 == L13_3 then
              L12_3 = L11_3.id
              L13_3 = L7_2
              if L12_3 == L13_3 then
                L12_3 = true
                return L12_3
              end
            end
          end
        end
      end
    end
  end
  
  L12_2 = L4_2
  L11_2 = L4_2.get
  L13_2 = "collection"
  L14_2 = A1_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = L11_2.active
  if L12_2 then
    L12_2 = L11_2.current_season
    if L12_2 then
      L12_2 = L11_2.current_season
      L13_2 = L10_2
      L14_2 = L12_2.legend_offer_rewards
      L13_2 = L13_2(L14_2)
      if L13_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L3_2
        L15_2 = {}
        L16_2 = L11_2.end_at
        if not L16_2 then
          L16_2 = 0
        end
        L15_2.end_at = L16_2
        L15_2.data = "collection"
        L13_2(L14_2, L15_2)
      end
    end
  end
  L13_2 = L4_2
  L12_2 = L4_2.get
  L14_2 = "cyber"
  L15_2 = A1_2
  L12_2 = L12_2(L13_2, L14_2, L15_2)
  L13_2 = L1_1
  L14_2 = L13_2
  L13_2 = L13_2.get_cyber_season
  L15_2 = A1_2
  L13_2 = L13_2(L14_2, L15_2)
  if L13_2 then
    L14_2 = L12_2.active
    if L14_2 then
      L14_2 = L1_1.collection_seasons
      L14_2 = L14_2.by_id
      L14_2 = L14_2[L13_2]
      L15_2 = L10_2
      L16_2 = L14_2.legend_offer_rewards
      L15_2 = L15_2(L16_2)
      if L15_2 then
        L15_2 = table
        L15_2 = L15_2.insert
        L16_2 = L3_2
        L17_2 = {}
        L18_2 = L14_2.to
        if not L18_2 then
          L18_2 = 0
        end
        L17_2.end_at = L18_2
        L17_2.data = "cyber"
        L15_2(L16_2, L17_2)
      end
    end
  end
  L14_2 = A0_2._ctx
  L14_2 = L14_2.tournament
  L16_2 = L14_2
  L15_2 = L14_2.get_current_season_id
  L17_2 = A1_2
  L15_2 = L15_2(L16_2, L17_2)
  L17_2 = L4_2
  L16_2 = L4_2.get
  L18_2 = "tournament"
  L19_2 = A1_2
  L16_2 = L16_2(L17_2, L18_2, L19_2)
  if L15_2 then
    L17_2 = L16_2.active
    if L17_2 then
      L17_2 = L1_1.tournament_seasons
      L17_2 = L17_2.by_id
      L17_2 = L17_2[L15_2]
      L18_2 = L10_2
      L19_2 = L17_2.legend_offer_rewards
      L18_2 = L18_2(L19_2)
      if L18_2 then
        L18_2 = table
        L18_2 = L18_2.insert
        L19_2 = L3_2
        L20_2 = {}
        L21_2 = L17_2.to
        if not L21_2 then
          L21_2 = 0
        end
        L20_2.end_at = L21_2
        L20_2.data = "tournament"
        L18_2(L19_2, L20_2)
      end
    end
  end
  L17_2 = A0_2._ctx
  L17_2 = L17_2.bastion
  L19_2 = L17_2
  L18_2 = L17_2.get_current_season_id
  L20_2 = A1_2
  L18_2 = L18_2(L19_2, L20_2)
  L20_2 = L4_2
  L19_2 = L4_2.get
  L21_2 = "bastion"
  L22_2 = A1_2
  L19_2 = L19_2(L20_2, L21_2, L22_2)
  if L18_2 then
    L20_2 = L19_2.active
    if L20_2 then
      L20_2 = L1_1.bastion_seasons
      L20_2 = L20_2.by_id
      L20_2 = L20_2[L18_2]
      L21_2 = L10_2
      L22_2 = L20_2.legend_offer_rewards
      L21_2 = L21_2(L22_2)
      if L21_2 then
        L21_2 = table
        L21_2 = L21_2.insert
        L22_2 = L3_2
        L23_2 = {}
        L24_2 = L20_2.to
        if not L24_2 then
          L24_2 = 0
        end
        L23_2.end_at = L24_2
        L23_2.data = "bastion"
        L21_2(L22_2, L23_2)
      end
    end
  end
  L20_2 = A0_2.premium_hero_actions
  L20_2[A2_2] = L3_2
  L20_2 = L3_2[1]
  if L20_2 then
    L20_2 = L3_2
    L21_2 = L3_2[1]
    return L20_2, L21_2
  end
  L20_2 = nil
  L21_2 = nil
  return L20_2, L21_2
end

L13_1.is_hero_in_premium_action = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "titans"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L1_2 = A0_2._ctx
    L1_2 = L1_2.model
    L1_2 = L1_2.inventory
    L2_2 = L1_2
    L1_2 = L1_2.has_titans_relics
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.has_relic_on_any_titan
      L3_2 = A0_2._ctx
      L1_2 = L1_2(L2_2, L3_2)
    end
  end
  return L1_2
end

L13_1.titans_relics_unlocked = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = type
  L2_2 = A0_2._caches
  L2_2 = L2_2.has_relic_on_titan
  L1_2 = L1_2(L2_2)
  if L1_2 ~= "nil" then
    L1_2 = A0_2._caches
    L1_2 = L1_2.has_relic_on_titan
    return L1_2
  end
  L1_2 = false
  L2_2 = pairs
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.titans
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.normalize_relics
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L8_2 = L7_2[1]
      if L8_2 then
        L1_2 = true
        break
      end
    end
  end
  L2_2 = A0_2._caches
  L2_2.has_relic_on_titan = L1_2
  return L1_2
end

L13_1.has_relic_on_any_titan = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2._caches
  L2_2 = {}
  L1_2.used_titans_relics = L2_2
  L1_2 = pairs
  L2_2 = A0_2._ctx
  L2_2 = L2_2.model
  L2_2 = L2_2.titans
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.is_unlocked
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = L5_2.def
      if L6_2 then
        L7_2 = L1_1
        L8_2 = L7_2
        L7_2 = L7_2.is_hero_disabled
        L9_2 = L6_2
        L7_2 = L7_2(L8_2, L9_2)
        if not L7_2 then
          L8_2 = L5_2
          L7_2 = L5_2.get_relics_chain
          L7_2, L8_2 = L7_2(L8_2)
          L9_2 = ipairs
          L10_2 = L7_2
          L9_2, L10_2, L11_2 = L9_2(L10_2)
          for L12_2, L13_2 in L9_2, L10_2, L11_2 do
            L14_2 = L1_1.titans_relics
            L14_2 = L14_2.by_id
            L15_2 = L13_2.id
            L14_2 = L14_2[L15_2]
            if L14_2 then
              L15_2 = table
              L15_2 = L15_2.insert
              L16_2 = A0_2._caches
              L16_2 = L16_2.used_titans_relics
              L17_2 = {}
              L18_2 = L13_2.id
              L17_2.id = L18_2
              L17_2.def = L14_2
              L18_2 = L13_2.tag
              L17_2.tag = L18_2
              L18_2 = L13_2.slot
              L17_2.slot_id = L18_2
              L18_2 = L6_2.id
              L17_2.hero_id = L18_2
              L15_2(L16_2, L17_2)
            end
          end
        end
      end
    end
  end
end

L13_1.update_used_titans_relics = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = type
  L2_2 = A0_2._caches
  L2_2 = L2_2.used_titans_relics
  L1_2 = L1_2(L2_2)
  if L1_2 == "nil" then
    L2_2 = A0_2
    L1_2 = A0_2.update_used_titans_relics
    L1_2(L2_2)
  end
  L1_2 = A0_2._caches
  L1_2 = L1_2.used_titans_relics
  return L1_2
end

L13_1.get_used_titans_relics = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._new_titans_relics
  L4_2 = A2_2
  L5_2 = "_"
  L6_2 = A1_2
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  return L3_2
end

L13_1.titans_relic_is_new = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = next
  L2_2 = A0_2._new_titans_relics
  L1_2 = L1_2(L2_2)
  L1_2 = not L1_2
  L1_2 = not L1_2
  return L1_2
end

L13_1.has_new_titans_relic = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L2_2 = L1_2
  L1_2 = L1_2.get_titans_relics
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.tag
    L2_2[L8_2] = true
  end
  L3_2 = A0_2._caches
  L3_2.titans_relic_tags = L2_2
end

L13_1.update_titans_relics_tags = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._caches
  L2_2 = L2_2.titans_relic_tags
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_titans_relics_tags
    L2_2(L3_2)
  end
  L2_2 = A0_2._caches
  L2_2 = L2_2.titans_relic_tags
  L2_2 = L2_2.any
  if L2_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = ipairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2._caches
    L7_2 = L7_2.titans_relic_tags
    L7_2 = L7_2[L6_2]
    if L7_2 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

L13_1.has_titans_relic_for_tags = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._new_titans_relics
  L4_2 = A2_2
  L5_2 = "_"
  L6_2 = A1_2
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2[L4_2] = nil
end

L13_1.reset_titans_relic_new = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2._new_titans_relics
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2._ctx
    L7_2 = L7_2.model
    L7_2 = L7_2.inventory
    L7_2 = L7_2.parse_relic
    L8_2 = L5_2
    L7_2, L8_2 = L7_2(L8_2)
    if not L7_2 then
      L9_2 = log
      L9_2 = L9_2.debug
      L10_2 = L14_1
      L11_2 = "failed parse"
      L12_2 = L5_2
      L9_2(L10_2, L11_2, L12_2)
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L1_2
      L11_2 = L5_2
      L9_2(L10_2, L11_2)
    else
      L9_2 = L1_1.titans_relics
      L9_2 = L9_2.by_id
      L9_2 = L9_2[L7_2]
      if not L9_2 then
        L9_2 = log
        L9_2 = L9_2.debug
        L10_2 = L14_1
        L11_2 = "not found def"
        L12_2 = L5_2
        L13_2 = L7_2
        L9_2(L10_2, L11_2, L12_2, L13_2)
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L1_2
        L11_2 = L5_2
        L9_2(L10_2, L11_2)
      else
        L9_2 = A0_2._ctx
        L9_2 = L9_2.model
        L9_2 = L9_2.inventory
        L10_2 = L9_2
        L9_2 = L9_2.get_titans_relic_count
        L11_2 = L7_2
        L12_2 = L8_2
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        if L9_2 == 0 then
          L10_2 = log
          L10_2 = L10_2.debug
          L11_2 = L14_1
          L12_2 = "zero cnt"
          L13_2 = L5_2
          L14_2 = L7_2
          L15_2 = L8_2
          L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = L1_2
          L12_2 = L5_2
          L10_2(L11_2, L12_2)
        end
      end
    end
  end
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2._new_titans_relics
    L7_2[L6_2] = nil
  end
end

L13_1.check_new_titans_relic = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._new_titans_skins
  L2_2 = next
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  L2_2 = not L2_2
  L2_2 = not L2_2
  return L2_2
end

L13_1.has_new_titan_skin = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2._new_titans_skins
  L3_2 = L1_1.titans_skins
  L3_2 = L3_2.by_hero_id
  L3_2 = L3_2[A1_2]
  L4_2 = false
  if L3_2 then
    L5_2 = ipairs
    L6_2 = L3_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = tostring
      L11_2 = L9_2.id
      L10_2 = L10_2(L11_2)
      L10_2 = L2_2[L10_2]
      L10_2 = not L10_2
      L4_2 = not L10_2
      if L4_2 then
        break
      end
    end
  end
  return L4_2
end

L13_1.has_new_skin_for_titan = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2._new_titans_skins
  L4_2 = tostring
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  if A2_2 then
    L5_2 = true
    if L5_2 then
      goto lbl_11
    end
  end
  L5_2 = nil
  ::lbl_11::
  L3_2[L4_2] = L5_2
end

L13_1.set_new_skin_for_titan = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._new_titans_skins
  L3_2 = tostring
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L3_2 = L2_2[L3_2]
  L3_2 = not L3_2
  L3_2 = not L3_2
  return L3_2
end

L13_1.is_new_titan_skin = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2.titans_skins_in_actions
  if not L3_2 then
    L3_2 = {}
    A0_2.titans_skins_in_actions = L3_2
  end
  L3_2 = A0_2.titans_skins_actions
  if not L3_2 then
    L3_2 = {}
    A0_2.titans_skins_actions = L3_2
  end
  L3_2 = nil
  L4_2 = nil
  L5_2 = A0_2.titans_skins_actions
  L5_2 = L5_2.titans_pve
  if L5_2 then
    L5_2 = A0_2.titans_skins_actions
    L5_2 = L5_2.titans_pve
    L4_2 = L5_2.end_at
    L5_2 = L4_2 or L5_2
    if not L4_2 then
      L5_2 = 0
    end
    if A1_2 <= L5_2 then
      L5_2 = A0_2.titans_skins_actions
      L5_2 = L5_2.titans_pve
      L3_2 = L5_2.check_data
    else
      L5_2 = A0_2.titans_skins_actions
      L5_2.titans_pve = nil
      L5_2 = {}
      A0_2.titans_skins_in_actions = L5_2
    end
  end
  L5_2 = A0_2.titans_skins_in_actions
  L5_2 = L5_2[A2_2]
  if L5_2 then
    L6_2 = ipairs
    L7_2 = L5_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.end_at
      if A1_2 < L11_2 then
        L11_2 = L10_2.data
        return L11_2
      end
    end
    L6_2 = false
    return L6_2
  end
  L6_2 = {}
  L5_2 = L6_2
  if not L3_2 then
    L6_2 = A0_2._ctx
    L6_2 = L6_2.model
    L6_2 = L6_2.titans_pve
    L8_2 = L6_2
    L7_2 = L6_2.titan_skins_in_action
    L9_2 = A1_2
    L10_2 = A2_2
    L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
    L4_2 = L8_2
    L3_2 = L7_2
  end
  if L3_2 then
    L6_2 = A0_2.titans_skins_actions
    L7_2 = {}
    L7_2.end_at = L4_2
    L7_2.check_data = L3_2
    L6_2.titans_pve = L7_2
    L6_2 = {}
    L6_2.name = "titans_pve"
    L7_2 = false
    L8_2 = ipairs
    L9_2 = L3_2.road
    if not L9_2 then
      L9_2 = {}
    end
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      if L12_2 == A2_2 then
        L6_2.wnd_action = "show_road_modal"
        L7_2 = true
        break
      end
    end
    L8_2 = ipairs
    L9_2 = L3_2.pass
    if not L9_2 then
      L9_2 = {}
    end
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      if L12_2 == A2_2 then
        L6_2.wnd_action = "show_pass_modal"
        L7_2 = true
      end
    end
    if L7_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L5_2
      L10_2 = {}
      L11_2 = L4_2 or L11_2
      if not L4_2 then
        L11_2 = 0
      end
      L10_2.end_at = L11_2
      L10_2.data = L6_2
      L8_2(L9_2, L10_2)
    end
  end
  L6_2 = A0_2.titans_skins_in_actions
  L6_2[A2_2] = L5_2
  L6_2 = L5_2[1]
  if L6_2 then
    L6_2 = L5_2[1]
    L6_2 = L6_2.data
    return L6_2
  end
  L6_2 = false
  return L6_2
end

L13_1.is_titan_skin_in_action_available = L17_1
return L13_1
