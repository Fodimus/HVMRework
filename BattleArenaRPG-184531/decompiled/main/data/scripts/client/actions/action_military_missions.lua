local L0_84179, L3_84182 = require, "utils.common"
L0_84179 = L0_84179(L3_84182)
L3_84182 = require
local L3_84182, L2_84181 = L3_84182("client.context"), "client.context"
L2_84181 = L0_84179.class
local L4_84183 = require("client.actions.action_with_btn")
L2_84181 = L2_84181(L4_84183, require("client.actions.action_with_btn"))
L2_84181.place_area = "right_actions"
L2_84181.main_btn_layout = "ui/main/challenge_icon.layout"
L2_84181.priority = 1.5

function L4_84183(A0_84184)
  local L2_84185 = L2_84181.baseclass._init, A0_84184, "military_missions"
  L2_84185(A0_84184, "military_missions")
  local L3_84186 = A0_84184
end

L2_84181._init = L4_84183

function L4_84183(A0_84187)
  local L1_84188 = L2_84181.baseclass.get, A0_84187
  local L1_84188, L2_84189 = L1_84188(A0_84187), A0_84187
  L2_84189 = L1_84188.active
  if not L2_84189 then
    return L1_84188
  end
  L2_84189 = L1_84180.instance
  local L3_84190, L4_84191 = L2_84189:server_time(), L2_84189
  L4_84191 = L2_84189.model
  L4_84191 = L4_84191.actions
  L4_84191 = L4_84191.military_missions
  if L4_84191:has_advance_donate_pass(L3_84190) then
    L1_84188.icon = "military_missions/icon_advance.nxi"
  elseif L4_84191:has_donate_pass(L3_84190) then
    L1_84188.icon = "military_missions/icon_gold.nxi"
  end
  L1_84188.override_text = L0_84179.format(TRSTR["action." .. L1_84188.name .. ".text"])
  local L5_84192 = L4_84191.has_avail_trophy_reward, L4_84191, L3_84190
  L5_84192 = L5_84192(L4_84191, L3_84190)
  local L6_84193 = L2_84189.model.military_quests:has_complete()
  local L7_84194, L8_84195 = L4_84191.endless_bank_ready, L4_84191, L3_84190
  local L7_84194, L9_84196 = L7_84194(L8_84195, L3_84190), L3_84190
  L8_84195 = L5_84192 or L6_84193 or L7_84194
  L1_84188.need_notification = L8_84195
  return L1_84188
end

L2_84181.get = L4_84183

function L4_84183(A0_84197)
  local L1_84198 = A0_84197:get()
  if L1_84198.active then
    local L2_84199 = require("window.actions.military_missions.general_modal")()
    L2_84199:show()
    local L3_84200, L4_84201 = L2_84199.show, L2_84199
  end
end

L2_84181.on_click = L4_84183

function L4_84183(A0_84202)
  local L1_84203, L2_84204 = A0_84202:get(), A0_84202
  L2_84204 = L1_84203.active
  return L2_84204
end

L2_84181.need_show_btn = L4_84183
return L2_84181
