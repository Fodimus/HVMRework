local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.new_relic_modal"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.relic_cell"
L5_1 = L5_1(L6_1)
L6_1 = L1_1.class
L7_1 = L4_1
L6_1 = L6_1(L7_1)
L6_1.name = "new_relics"
L6_1.parent_visible = false

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  A0_2.relic_rnd = A1_2
  L5_2 = A0_2
  L4_2 = A0_2.set_data
  L4_2(L5_2)
  L4_2 = L6_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A0_2.relic_id
  L7_2 = A0_2.relic_tag
  L4_2(L5_2, L6_2, L7_2)
  A0_2.layout = "ui/actions/event_sale/new_relics.layout"
  if A2_2 then
    L4_2 = A2_2.preview
    A0_2.preview = L4_2
    L4_2 = A2_2.status
    A0_2.status_text = L4_2
  end
  A0_2._action = A3_2
end

L6_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.preview
  if L1_2 then
    L1_2 = A0_2._action
    if L1_2 then
      L1_2 = "hero_skin."
      L2_2 = A0_2._action
      L3_2 = "_reward_header"
      L1_2 = L1_2 .. L2_2 .. L3_2
      L2_2 = A0_2.root
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = "header"
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = L3_1.get_locale_or_default_by_key
      L4_2 = L1_2
      L5_2 = "default_preview_reward_header"
      L3_2 = L3_2(L4_2, L5_2)
      L2_2.caption = L3_2
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.setup_relic
  L1_2(L2_2)
end

L6_1.on_show = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L0_1.relics_random_lists
  L1_2 = L1_2.by_id
  L2_2 = A0_2.relic_rnd
  L1_2 = L1_2[L2_2]
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L1_2.relics
  L4_2 = L4_2.by_variant_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L2_2
    L10_2 = {}
    L11_2 = L7_2.relic
    L10_2.relic = L11_2
    L11_2 = L7_2.tag
    L10_2.tag = L11_2
    L8_2(L9_2, L10_2)
  end
  A0_2._relics_data = L2_2
  A0_2._idx = 1
  L4_2 = A0_2
  L3_2 = A0_2.update_data
  L3_2(L4_2)
end

L6_1.set_data = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._relics_data
  L2_2 = A0_2._idx
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.relic
  L2_2 = L2_2.id
  A0_2.relic_id = L2_2
  L2_2 = L1_2.tag
  A0_2.relic_tag = L2_2
  A0_2.data = L1_2
end

L6_1.update_data = L7_1

function L7_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.lock_close
  if L1_2 then
    return
  end
  A0_2.lock_close = true
  L1_2 = A0_2._idx
  L1_2 = L1_2 - 1
  if L1_2 <= 0 then
    L2_2 = A0_2._relics_data
    L1_2 = #L2_2
  end
  A0_2._idx = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.update_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_relic
  L2_2(L3_2)
  A0_2.lock_close = nil
end

L6_1.on_prev_button_MouseButtonClick = L7_1

function L7_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.lock_close
  if L1_2 then
    return
  end
  A0_2.lock_close = true
  L1_2 = A0_2._idx
  L1_2 = L1_2 + 1
  L2_2 = A0_2._relics_data
  L2_2 = #L2_2
  if L1_2 > L2_2 then
    L1_2 = 1
  end
  A0_2._idx = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.update_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_relic
  L2_2(L3_2)
  A0_2.lock_close = nil
end

L6_1.on_nex_button_MouseButtonClick = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L6_1.on_close_MouseButtonClick = L7_1
return L6_1
