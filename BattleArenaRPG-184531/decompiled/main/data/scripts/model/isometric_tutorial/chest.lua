local L0_157922 = require, "utils.common"
local L0_157922, L1_157923 = L0_157922("utils.common"), "utils.common"
L1_157923 = require
local L1_157923, L2_157924 = L1_157923("model.isometric_battle.engine"), "model.isometric_battle.engine"
L2_157924 = require
local L2_157924, L3_157925 = L2_157924("model.isometric_tutorial.activator"), "model.isometric_tutorial.activator"
L3_157925 = require
L3_157925 = L3_157925("model.isometric_battle.chest")
local L4_157926 = L0_157922.class, L3_157925
local L4_157926, L5_157927 = L4_157926(L3_157925), L3_157925

function L5_157927(A0_157928, A1_157929, A2_157930)
  L4_157926.baseclass._init(A0_157928, A1_157929, A2_157930)
  local L6_157934 = L4_157926.baseclass._init
  L6_157934 = A0_157928.activator
  if L6_157934 then
    L6_157934 = A0_157928.activator
    L6_157934._entity = nil
  end
  L6_157934 = L2_157924
  local L4_157932 = A0_157928, 0
  local L6_157934, L5_157933 = L6_157934(L4_157932, 0), 0
  A0_157928.activator = L6_157934
  A0_157928.hp = 1
end

L4_157926._init = L5_157927

function L5_157927(A0_157935, A1_157936)
  local L2_157937 = A0_157935:is_alive()
  if not L2_157937 then
    return
  end
  L2_157937 = A1_157936.pause
  A0_157935.hp = 0
  local L4_157938 = A0_157935.interact, A0_157935, L2_157937
  L4_157938(A0_157935, L2_157937)
  local L5_157939 = A0_157935
end

L4_157926.take_damage = L5_157927

function L5_157927(A0_157940, A1_157941)
  A0_157940._battle:on_collect_item(A0_157940, 1, A1_157941)
  local L6_157946 = A0_157940._battle.on_collect_item
  L6_157946 = A0_157940.delegate
  if L6_157946 then
    L6_157946 = A0_157940.delegate
    L6_157946 = L6_157946.on_dead
    L6_157946(L6_157946, A1_157941)
    L6_157946 = A0_157940.delegate
    L6_157946 = L6_157946.do_highligt
    L6_157946(L6_157946, A1_157941)
  end
  A0_157940.interacted = true
  L6_157946 = A0_157940._battle
  if L6_157946 then
    L6_157946 = L1_157923.set_in_map
    local L3_157943 = A0_157940._battle.map, {
      position = A0_157940.grid_position,
      size = A0_157940.size
    }
    local L4_157944 = {
      position = A0_157940.grid_position,
      size = A0_157940.size
    }, 0
    L6_157946(L3_157943, L4_157944, 0)
    local L5_157945 = 0
  end
end

L4_157926.interact = L5_157927

function L5_157927(A0_157947)
  return 1
end

L4_157926.get_unit_scale = L5_157927

function L5_157927(A0_157948)
  return 0.15
end

L4_157926.get_skelet_scale = L5_157927
return L4_157926
