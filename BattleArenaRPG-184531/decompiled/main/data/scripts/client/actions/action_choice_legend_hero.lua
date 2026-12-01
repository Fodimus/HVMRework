local L0_83061, L3_83064 = require, "client.context"
L0_83061 = L0_83061(L3_83064)
L3_83064 = require
local L3_83064, L2_83063 = L3_83064("utils.common"), "utils.common"
L2_83063 = L3_83064.class
local L4_83065 = require("client.actions.action_with_btn")
L2_83063 = L2_83063(L4_83065, require("client.actions.action_with_btn"))
L2_83063.main_btn_layout = "ui/main/action_icon.layout"
L2_83063.priority = 7

function L4_83065(A0_83066)
  local L2_83067 = L2_83063.baseclass._init, A0_83066, "choice_legend_hero"
  L2_83067(A0_83066, "choice_legend_hero")
  local L3_83068 = A0_83066
end

L2_83063._init = L4_83065

function L4_83065(A0_83069)
  local L3_83072, L4_83073 = L2_83063.baseclass.get, nil
  L4_83073 = A0_83069
  L3_83072 = L3_83072(L4_83073)
  L4_83073 = L0_83061.instance
  L4_83073 = L4_83073.model
  L4_83073 = L4_83073.actions
  L4_83073 = L4_83073.choice_legend_hero
  if L4_83073:get_reward_data(L0_83061.instance:server_time()).prefix then
    L3_83072.override_text = TRSTR["action.choice_legend_hero." .. L4_83073:get_reward_data(L0_83061.instance:server_time()).prefix .. ".text"]
    local L5_83074 = L4_83073:get_reward_data(L0_83061.instance:server_time()), TRSTR, "action.choice_legend_hero.", L4_83073:get_reward_data(L0_83061.instance:server_time()).prefix
    local L6_83075 = TRSTR, "action.choice_legend_hero.", L4_83073:get_reward_data(L0_83061.instance:server_time()).prefix, ".title"
    local L7_83076 = "action.choice_legend_hero." .. L4_83073:get_reward_data(L0_83061.instance:server_time()).prefix .. ".title"
    L6_83075 = L6_83075[L7_83076]
    L3_83072.override_title = L6_83075
  end
  return L3_83072
end

L2_83063.get = L4_83065

function L4_83065(A0_83077)
  local L1_83078 = A0_83077:get()
  if L1_83078.active then
    local L2_83079 = require("window.actions.choice_legend_hero")()
    L2_83079:show()
    local L3_83080, L4_83081 = L2_83079.show, L2_83079
  end
end

L2_83063.on_click = L4_83065

function L4_83065(A0_83082)
  local L1_83083, L2_83084 = A0_83082:get(), A0_83082
  L2_83084 = L1_83083.active
  return L2_83084
end

L2_83063.need_show_btn = L4_83065
return L2_83063
