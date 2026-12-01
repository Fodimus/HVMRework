local L0_155915 = require, "utils.common"
local L0_155915, L1_155916 = L0_155915("utils.common"), "utils.common"
L1_155916 = require
local L1_155916, L2_155917 = L1_155916("model.battle.entity"), "model.battle.entity"
L2_155917 = require
local L2_155917, L3_155918 = L2_155917("model.isometric_battle.engine"), "model.isometric_battle.engine"
L3_155918 = require
L3_155918 = L3_155918("model.constants")
local L4_155919 = L0_155915.class, L1_155916
local L4_155919, L5_155920 = L4_155919(L1_155916), L1_155916

function L5_155920(A0_155921, A1_155922)
  L4_155919.baseclass._init(A0_155921)
  A0_155921.position[1] = A1_155922.position[1]
  A0_155921.position[2] = A1_155922.position[2]
  local L2_155923 = A0_155921.init_data, A0_155921, A1_155922
  L2_155923(A0_155921, A1_155922)
  L2_155923 = L2_155917.vec_sum
  local L5_155926 = L2_155917.grid_to_iso(A0_155921.art_def.size[1] / 2, A0_155921.art_def.size[2] / 2)
  local L2_155923, L4_155925 = L2_155923(L5_155926, A0_155921.position), A0_155921.position
  A0_155921.center_position = L2_155923
  A0_155921.destructible = true
  A0_155921.collect_on_damage = 1
end

L4_155919._init = L5_155920

function L5_155920(A0_155927, A1_155928)
  local L2_155929
  L2_155929 = {}
  A0_155927.buff_effects = L2_155929
  A0_155927.proto = A1_155928
  L2_155929 = A1_155928.grid_position
  A0_155927.grid_position = L2_155929
  L2_155929 = A1_155928.size
  A0_155927.size = L2_155929
  L2_155929 = A1_155928.art_def
  A0_155927.art_def = L2_155929
  L2_155929 = A1_155928.max_hp
  A0_155927.max_hp = L2_155929
  L2_155929 = A1_155928.max_hp
  A0_155927.hp = L2_155929
  L2_155929 = L3_155918.camp
  L2_155929 = L2_155929.right
  A0_155927.self_camp = L2_155929
end

L4_155919.init_data = L5_155920

function L5_155920(A0_155930)
  local L1_155931
  L1_155931 = A0_155930.hp
  if L1_155931 then
    L1_155931 = A0_155930.hp
    L1_155931 = 0 < L1_155931
  end
  return L1_155931
end

L4_155919.is_alive = L5_155920

function L5_155920(A0_155932, A1_155933)
  local L2_155934, L3_155935
  L2_155934 = A0_155932.hp
  L3_155935 = A0_155932.max_hp
  if A1_155933 > L3_155935 then
    A1_155933 = A0_155932.max_hp
  end
  if A1_155933 < 0 then
    A1_155933 = 0
  end
  A0_155932.hp = A1_155933
  L3_155935 = A1_155933 - L2_155934
  return L3_155935
end

L4_155919.set_hp = L5_155920

function L5_155920(A0_155936, A1_155937, A2_155938)
  if A0_155936.delegate then
    local L4_155939 = A0_155936.delegate.on_dead, A0_155936.delegate, A2_155938
    L4_155939(A0_155936.delegate, A2_155938)
    local L5_155940 = A0_155936.delegate
  end
end

L4_155919.do_die = L5_155920

function L5_155920(A0_155941, A1_155942, A2_155943, A3_155944)
  local L5_155945 = A0_155941.battle.on_collect_item, A0_155941.battle, A0_155941
  local L6_155946 = A0_155941.battle, A0_155941, A1_155942
  local L7_155947 = A0_155941, A1_155942, A3_155944
  L5_155945(L6_155946, L7_155947, A1_155942, A3_155944)
  local L8_155948 = A1_155942
end

L4_155919.on_collect = L5_155920

function L5_155920(A0_155949, A1_155950, A2_155951, A3_155952, A4_155953, A5_155954, A6_155955)
  local L7_155956, L8_155957 = A0_155949.delegate.add_popup, A0_155949.delegate, {}
  local L11_155960 = {}
  local L12_155961 = L2_155917.format_unit_popup, false, A5_155954 and "bonus_" .. A1_155950 or A1_155950, A2_155951
  local L13_155962 = false, A5_155954 and "bonus_" .. A1_155950 or A1_155950, A2_155951, nil
  local L12_155961, L14_155963 = L12_155961(L13_155962, A5_155954 and "bonus_" .. A1_155950 or A1_155950, A2_155951, A3_155952 or A4_155953), A5_155954 and "bonus_" .. A1_155950 or A1_155950
  L11_155960.str = L12_155961
  L12_155961 = A3_155952 or A5_155954
  L11_155960.big_size = L12_155961
  L11_155960.pause = A6_155955
  L7_155956(L8_155957, L11_155960)
end

L4_155919.add_damage_popup = L5_155920

function L5_155920(A0_155964, A1_155965)
  local L2_155966, L3_155967
  L2_155966 = A1_155965.source
  L3_155967 = A1_155965.pause
  local L4_155968, L5_155969 = A0_155964:is_alive(), A0_155964
  if not L4_155968 then
    return
  end
  L4_155968 = false
  L5_155969 = A0_155964.collect_on_damage
  L5_155969 = L5_155969 or 1
  L5_155969 = math.abs(A0_155964:set_hp(A0_155964.hp - L5_155969))
  if A0_155964.hp == 0 then
    A0_155964:do_die(L2_155966, L3_155967)
  end
  local L9_155973 = A0_155964.on_collect, A0_155964, L5_155969, L2_155966, L3_155967
  L9_155973(A0_155964, L5_155969, L2_155966, L3_155967)
  local L10_155974 = A0_155964
  L9_155973 = A0_155964.delegate
  if L9_155973 and L5_155969 ~= 0 then
    L9_155973 = A0_155964.delegate
    L10_155974 = L9_155973
    L9_155973 = L9_155973.do_highligt
    L9_155973(L10_155974, L3_155967)
    local L8_155972 = L3_155967
  end
  L9_155973 = L5_155969
  L10_155974 = L4_155968
  return L9_155973, L10_155974
end

L4_155919.take_damage = L5_155920

function L5_155920(A0_155975)
  local L1_155976
  L1_155976 = "??"
  if A0_155975.proto and A0_155975.proto.id then
    L1_155976 = A0_155975.proto.id
  end
  local L2_155977 = "[collectable:", A0_155975.proto
  local L3_155978 = A0_155975.proto.type, "] "
  local L4_155979 = "] ", L1_155976
  local L5_155980 = L1_155976, "]"
  local L2_155977, L6_155981 = L2_155977 .. L3_155978 .. L4_155979 .. L5_155980 .. "]", "]"
  return L2_155977
end

L4_155919.name = L5_155920

function L5_155920(A0_155982)
  local L1_155983
  A0_155982.available = false
  A0_155982.destructible = false
end

L4_155919.on_defender_attach = L5_155920

function L5_155920(A0_155984)
  if not A0_155984.interacted then
    A0_155984.available = true
    A0_155984.destructible = true
  end
end

L4_155919.on_defender_die = L5_155920
return L4_155919
