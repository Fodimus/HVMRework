local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.data_storage"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.structured_data_storage"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()
L4_1 = "gamedata/specs/guild_data_storage_structure.lua"

function L5_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1
  L2_2 = A0_2
  L3_2 = true
  L4_2 = L4_1
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2.model = L1_2
  L1_2 = L2_1
  L2_2 = A0_2
  L3_2 = false
  L4_2 = L4_1
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2.ds = L1_2
end

L3_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.data_storage = A1_2
  L2_2 = A0_2.model
  if not L2_2 then
    L2_2 = L2_1
    L3_2 = A0_2
    L4_2 = true
    L5_2 = L4_1
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    A0_2.model = L2_2
  end
  L2_2 = A0_2.ds
  if not L2_2 then
    L2_2 = L2_1
    L3_2 = A0_2
    L4_2 = false
    L5_2 = L4_1
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    A0_2.ds = L2_2
  end
  L2_2 = A0_2.model
  L3_2 = L2_2
  L2_2 = L2_2.set_ds
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.ds
  L3_2 = L2_2
  L2_2 = L2_2.set_ds
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.set_data_storage = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1
  L2_2 = nil
  L3_2 = true
  L4_2 = L4_1
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.set_ds
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  return L1_2
end

L3_1.create_model = L5_1

function L5_1(A0_2)
  local L1_2
  A0_2.data_storage = nil
  A0_2.model = nil
  A0_2.ds = nil
end

L3_1.reset_context = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.data_storage
  return L1_2
end

L3_1.is_valid = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.data_storage
  if not L2_2 then
    L2_2 = error
    L3_2 = "guild world not ready"
    L2_2(L3_2)
  end
  A1_2.need_guild_world = true
end

L3_1.required_context = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A2_2.need_guild_world
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.required_context
    L5_2 = A2_2
    L3_2(L4_2, L5_2)
  end
end

L3_1.begin_cmd_execute = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A2_2.need_guild_world
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.required_context
    L5_2 = A2_2
    L3_2(L4_2, L5_2)
    L3_2 = A0_2.data_storage
    L4_2 = L3_2
    L3_2 = L3_2.get_changes
    L3_2 = L3_2(L4_2)
    A2_2.guild_changes = L3_2
    L4_2 = A0_2.world_id
    A2_2.squad_world_id = L4_2
    L4_2 = A0_2.data_storage
    L5_2 = L4_2
    L4_2 = L4_2.commit
    L4_2(L5_2)
    L4_2 = log
    L4_2 = L4_2.debug
    L5_2 = "##### guild world changed: "
    L6_2 = L3_2
    L7_2 = " ####"
    L5_2 = L5_2 .. L6_2 .. L7_2
    L4_2(L5_2)
  else
    L3_2 = A0_2.data_storage
    if L3_2 then
      L3_2 = A0_2.data_storage
      L4_2 = L3_2
      L3_2 = L3_2.get_changes
      L3_2 = L3_2(L4_2)
      if L3_2 ~= "" then
        L4_2 = error
        L5_2 = "guild world changed"
        L4_2(L5_2)
      end
    end
  end
end

L3_1.end_cmd_execute = L5_1
return L3_1
