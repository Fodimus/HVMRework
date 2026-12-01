local L0_165939 = require, "model.spaceport_hero"
local L0_165939, L1_165940 = L0_165939("model.spaceport_hero"), "model.spaceport_hero"
L1_165940 = require
local L1_165940, L2_165941 = L1_165940("model.mercenary"), "model.mercenary"
L2_165941 = require
L2_165941 = L2_165941("utils.common")
local L3_165942 = L2_165941.class, L0_165939
local L3_165942, L4_165943 = L3_165942(L0_165939), L0_165939
L4_165943 = L1_165940.is_exist
L3_165942.is_exist = L4_165943
L4_165943 = L1_165940.is_active
L3_165942.is_active = L4_165943
L4_165943 = L1_165940.setup
L3_165942.setup = L4_165943
L4_165943 = L1_165940.use
L3_165942.use = L4_165943

function L4_165943(A0_165944, A1_165945)
  local L3_165946 = L1_165940.setup, A0_165944, A1_165945
  L3_165946(A0_165944, A1_165945)
  local L4_165947 = A0_165944
  A0_165944.hp_percent = 0
  A0_165944.mp_percent = 0
end

L3_165942.setup = L4_165943

function L4_165943(A0_165948)
  local L1_165949 = L1_165940.dump, A0_165948
  L1_165949 = L1_165949(A0_165948)
  local L2_165950, L3_165951 = A0_165948:get_hp_percent(), A0_165948
  L1_165949.hp_percent = L2_165950
  L2_165950 = A0_165948.mp_percent
  L1_165949.mp_percent = L2_165950
  L2_165950 = A0_165948.is_dead
  if L2_165950 then
    L2_165950 = A0_165948.is_dead
    L2_165950 = L2_165950 == 1
  end
  L1_165949.is_dead = L2_165950
  return L1_165949
end

L3_165942.dump = L4_165943

function L4_165943(A0_165952)
  local L1_165953
  A0_165952.is_dead = 0
  A0_165952.hp_percent = 0
  A0_165952.mp_percent = 0
end

L3_165942.resurrect = L4_165943
return L3_165942
