local L0_83085, L2_83087 = require, "utils.common"
L0_83085 = L0_83085(L2_83087)
L2_83087 = L0_83085.class
local L3_83088 = require("client.actions.action_with_btn")
L2_83087 = L2_83087(L3_83088, require("client.actions.action_with_btn"))
L2_83087.main_btn_layout = "ui/main/action_icon.layout"
L2_83087.priority = 9.9

function L3_83088(A0_83089)
  local L2_83090 = L1_83086.baseclass._init, A0_83089, "choice_pet"
  L2_83090(A0_83089, "choice_pet")
  local L3_83091 = A0_83089
end

L2_83087._init = L3_83088

function L3_83088(A0_83092)
  local L1_83093 = L1_83086.baseclass.get, A0_83092
  local L1_83093, L2_83094 = L1_83093(A0_83092), A0_83092
  L2_83094 = TRSTR
  L2_83094 = L2_83094["action.choice_pet.name"]
  L1_83093.override_title = L2_83094
  L2_83094 = TRSTR
  L2_83094 = L2_83094["action.choice_pet.anonce.text"]
  L1_83093.override_text = L2_83094
  return L1_83093
end

L2_83087.get = L3_83088

function L3_83088(A0_83095)
  local L1_83096 = A0_83095:get()
  if L1_83096.active then
    local L2_83097 = require("window.actions.choice_pet")()
    L2_83097:show()
    local L3_83098, L4_83099 = L2_83097.show, L2_83097
  end
end

L2_83087.on_click = L3_83088

function L3_83088(A0_83100)
  local L1_83101, L2_83102 = A0_83100:get(), A0_83100
  L2_83102 = L1_83101.active
  return L2_83102
end

L2_83087.need_show_btn = L3_83088
return L2_83087
