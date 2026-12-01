local L0_152918 = require, "utils.common"
local L0_152918, L1_152919 = L0_152918("utils.common"), "utils.common"
L1_152919 = require
local L1_152919, L2_152920 = L1_152919("model.hero_event.he_unit"), "model.hero_event.he_unit"
L2_152920 = require
local L2_152920, L3_152921 = L2_152920("model.constants"), "model.constants"
L3_152921 = require
L3_152921 = L3_152921("model.hero")
local L4_152922 = L0_152918.class, L1_152919
local L4_152922, L5_152923 = L4_152922(L1_152919), L1_152919

function L5_152923(A0_152924)
  local L1_152925 = L3_152921.get_ideal, A0_152924.id
  L1_152925 = L1_152925(A0_152924.id, A0_152924.level)
  L1_152925.is_used = A0_152924.used == 1
  local L2_152926, L3_152927 = A0_152924:get_hp_percent(), A0_152924
  L1_152925.hp_percent = L2_152926
  L2_152926 = A0_152924.mp_percent
  L1_152925.mp_percent = L2_152926
  L2_152926 = A0_152924.is_dead
  L2_152926 = L2_152926 == 1
  L1_152925.is_dead = L2_152926
  L2_152926 = A0_152924.def
  L2_152926 = L2_152926.unit_type
  L1_152925.unit_type = L2_152926
  L2_152926 = L2_152920.unit_type
  L2_152926 = L2_152926.mercenary
  L1_152925.type = L2_152926
  return L1_152925
end

L4_152922.dump = L5_152923

function L5_152923(A0_152928, A1_152929)
  A0_152928.level = A1_152929
end

L4_152922.set_data = L5_152923
return L4_152922
