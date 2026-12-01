local L0_151129, L2_151131 = require, "model.defs"
L0_151129 = L0_151129(L2_151131)
L2_151131 = {}

function L2_151131.add_activity(A0_151132, A1_151133)
  local L2_151134
  L2_151134 = A0_151132.resources
  L2_151134 = L2_151134.activity_points
  L2_151134 = L2_151134 + A1_151133
  A0_151132.resources.activity_points = L2_151134
  if L2_151134 >= L0_151129.expedition_settings.open_activity_points and not A0_151132.root.expedition:is_unlocked() then
    A0_151132.root.expedition:unlock()
    local L3_151135, L4_151136 = A0_151132.root.expedition.unlock, A0_151132.root.expedition
  end
end

function L2_151131.get_resource_value(A0_151137, A1_151138, A2_151139)
  local L3_151140 = "get_", A1_151138
  L3_151140 = L3_151140 .. A1_151138
  if L1_151130[L3_151140] then
    local L4_151141 = A0_151137[L3_151140], A0_151137
    local L5_151142 = A0_151137, A2_151139
    do return L4_151141(L5_151142, A2_151139) end
    local L6_151143 = A2_151139
  end
  L4_151141 = A0_151137.resources
  L4_151141 = L4_151141[A1_151138]
  return L4_151141
end

function L2_151131.get_rename_cost(A0_151144)
  local L1_151145
  L1_151145 = A0_151144.stat
  L1_151145 = L1_151145.rename_count
  if L1_151145 ~= 0 then
    L1_151145 = L0_151129.settings
    L1_151145 = L1_151145.guild_rename_cost
    if L1_151145 then
      goto lbl_10
    end
  end
  L1_151145 = 0
  ::lbl_10::
  return L1_151145
end

function L2_151131.on_renamed(A0_151146)
  local L1_151147, L2_151148
  L1_151147 = A0_151146.stat
  L2_151148 = A0_151146.stat
  L2_151148 = L2_151148.rename_count
  L2_151148 = L2_151148 + 1
  L1_151147.rename_count = L2_151148
end

function L2_151131.rename_disabled(A0_151149)
  local L1_151150
  L1_151150 = A0_151149.stat
  L1_151150 = L1_151150.name_disabled
  L1_151150 = L1_151150 ~= 0
  return L1_151150
end

return L2_151131
