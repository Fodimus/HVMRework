local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "checkers.base"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.message_box"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = L1_1.class
L6_1 = L0_1
L5_1 = L5_1(L6_1)
L5_1.name = "new_hero"

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = {}
  A0_2.dropped = L1_2
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L5_1.baseclass
  L3_2 = L3_2.process
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = pairs
  L4_2 = A1_2.model
  L4_2 = L4_2.inventory
  L4_2 = L4_2.heroes
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.dropped
    L9_2 = tonumber
    L10_2 = L6_2
    L9_2 = L9_2(L10_2)
    L8_2[L9_2] = true
    L8_2 = log
    L8_2 = L8_2.debug
    L9_2 = "[new_hero]"
    L10_2 = "schedule "
    L11_2 = tonumber
    L12_2 = L6_2
    L11_2, L12_2 = L11_2(L12_2)
    L8_2(L9_2, L10_2, L11_2, L12_2)
    A0_2.triggered = true
  end
end

L5_1.process = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = require
  L3_2 = "client.context"
  L2_2 = L2_2(L3_2)
  L3_2 = assert
  L4_2 = A1_2
  L3_2(L4_2)
  L3_2 = L2_2.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.inventory
  L3_2 = L3_2.heroes
  L3_2 = L3_2[A1_2]
  if L3_2 == 0 then
    L3_2 = "not_found"
    return L3_2
  end
  L3_2 = A0_2.dropped
  L3_2[A1_2] = nil
  L3_2 = next
  L4_2 = A0_2.dropped
  L3_2 = L3_2(L4_2)
  A0_2.triggered = L3_2
  L3_2 = log
  L3_2 = L3_2.debug
  L4_2 = "[new_hero]"
  L5_2 = "exec accept for "
  L6_2 = A1_2
  L7_2 = A0_2.triggered
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L2_1.accept_hero
  L4_2 = {}
  L4_2.hero_id = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.instance
  L5_2 = L4_2
  L4_2 = L4_2.execute
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = L3_2.accepted
    if L4_2 then
      L4_2 = require
      L5_2 = "window.new_hero_modal"
      L4_2 = L4_2(L5_2)
      L5_2 = L2_2.instance
      L5_2 = L5_2.model
      L5_2 = L5_2.heroes
      L5_2 = L5_2[A1_2]
      L6_2 = L5_2
      L5_2 = L5_2.dump
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L6_2 = L4_2
      L5_2 = L4_2.show
      L5_2(L6_2)
      L6_2 = L4_2
      L5_2 = L4_2.wait_close
      L5_2(L6_2)
      L5_2 = "accepted"
      return L5_2
    else
      L4_2 = L4_1.units
      L4_2 = L4_2.by_id
      L4_2 = L4_2[A1_2]
      L5_2 = require
      L6_2 = "alerts.already_have_hero"
      L5_2 = L5_2(L6_2)
      L6_2 = {}
      L6_2.hero_def = L4_2
      L7_2 = L3_2.stones
      L6_2.stone_count = L7_2
      L5_2 = L5_2(L6_2)
      L7_2 = L5_2
      L6_2 = L5_2.show
      L6_2(L7_2)
      L7_2 = L5_2
      L6_2 = L5_2.wait_close
      L6_2(L7_2)
      L6_2 = "converted"
      L7_2 = L3_2.stones
      return L6_2, L7_2
    end
  end
end

L5_1.accept_hero = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  while true do
    L4_2 = A0_2
    L3_2 = A0_2.accept_hero
    L5_2 = A1_2
    L3_2, L4_2 = L3_2(L4_2, L5_2)
    if L3_2 == "accepted" then
      L2_2.accepted = true
    elseif L3_2 == "converted" then
      L2_2.converted = true
      L5_2 = L2_2.stones
      if not L5_2 then
        L5_2 = 0
      end
      L5_2 = L5_2 + L4_2
      L2_2.stones = L5_2
    else
      break
    end
  end
  return L2_2
end

L5_1.accept_hero_full = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.present
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = nil
  while not L1_2 do
    L2_2 = pairs
    L3_2 = A0_2.dropped
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L1_2 = L5_2
      break
    end
    if not L1_2 then
      L2_2 = {}
      A0_2.dropped = L2_2
      return
    end
    L2_2 = require
    L3_2 = "client.context"
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.inventory
    L3_2 = L3_2.heroes
    L3_2 = L3_2[L1_2]
    if L3_2 == 0 then
      L3_2 = A0_2.dropped
      L3_2[L1_2] = nil
      L1_2 = nil
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.accept_hero
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L5_1.present = L6_1
return L5_1
