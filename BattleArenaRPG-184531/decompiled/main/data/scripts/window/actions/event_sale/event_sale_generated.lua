local L0_205957 = require, "utils.common"
local L0_205957, L1_205958 = L0_205957("utils.common"), "utils.common"
L1_205958 = require
local L1_205958, L2_205959 = L1_205958("model.constants"), "model.constants"
L2_205959 = require
local L2_205959, L3_205960 = L2_205959("client.context"), "client.context"
L3_205960 = require
local L3_205960, L4_205961 = L3_205960("window.actions.event_sale.event_sale_base"), "window.actions.event_sale.event_sale_base"
L4_205961 = require
local L4_205961, L5_205962 = L4_205961("window.actions.event_sale.event_sale_item"), "window.actions.event_sale.event_sale_item"
L5_205962 = require
local L5_205962, L6_205963 = L5_205962("window.actions.event_sale.event_sale_relic"), "window.actions.event_sale.event_sale_relic"
L6_205963 = require
L6_205963 = L6_205963("window.actions.event_sale.event_sale_single_item")
local L7_205964 = L0_205957.class, L3_205960
local L7_205964, L8_205965 = L7_205964(L3_205960), L3_205960

function L8_205965(A0_205966, A1_205967, A2_205968, A3_205969)
  A0_205966.generate_type = A2_205968.generate_type
  local L4_205970 = L7_205964.baseclass._init, A0_205966
  L4_205970(A0_205966, A1_205967, A2_205968, A3_205969)
  L4_205970 = L2_205959.instance
  A0_205966._n = A2_205968.collection .. "_" .. A2_205968.pack_id
  local L5_205971, L6_205972 = L4_205970.model.event_sale_packs.dump, L4_205970.model.event_sale_packs, A0_205966._n
  local L7_205973 = A0_205966._n, A2_205968
  local L5_205971, L8_205974 = L5_205971(L6_205972, L7_205973, A2_205968), A2_205968
  A0_205966.reward = L5_205971
  L5_205971 = A0_205966.generate_type
  L6_205972 = L1_205958.generate_type
  L6_205972 = L6_205972.relic
  if L5_205971 == L6_205972 then
    L5_205971 = A0_205966.reward
    L5_205971 = L5_205971[1]
    A0_205966.reward = L5_205971
  end
  A0_205966._origin_def = A2_205968
end

L7_205964._init = L8_205965

function L8_205965(A0_205975)
  if A0_205975.generate_type == L1_205958.generate_type.pet then
    return L6_205963.get_layout(A0_205975)
  elseif A0_205975.generate_type == L1_205958.generate_type.relic then
    return L5_205962.get_layout(A0_205975)
  else
    local L1_205976 = A0_205975.generate_type, L1_205958.generate_type
    if L1_205976 == L1_205958.generate_type.hero then
      L1_205976 = L4_205961.get_layout
      do return L1_205976(A0_205975) end
      local L2_205977 = A0_205975
    end
  end
end

L7_205964.get_layout = L8_205965

function L8_205965(A0_205978)
  local L1_205979
  L1_205979 = L2_205959.instance
  local L2_205980 = L1_205979.model.actions.event_sale.get_pack_def
  L2_205980 = L2_205980(L1_205979.model.actions.event_sale, L1_205979:server_time(), A0_205978._origin_def.collection, A0_205978._origin_def.pack_id)
  A0_205978._origin_def = L2_205980
  local L3_205981, L4_205982 = L1_205979.model.event_sale_packs.dump, L1_205979.model.event_sale_packs, A0_205978._n
  local L5_205983 = A0_205978._n, L2_205980
  local L3_205981, L6_205984 = L3_205981(L4_205982, L5_205983, L2_205980), L2_205980
  A0_205978.reward = L3_205981
  L3_205981 = A0_205978.generate_type
  L4_205982 = L1_205958.generate_type
  L4_205982 = L4_205982.relic
  if L3_205981 == L4_205982 then
    L3_205981 = A0_205978.reward
    L3_205981 = L3_205981[1]
    A0_205978.reward = L3_205981
  end
end

L7_205964.on_generate_update = L8_205965

function L8_205965(A0_205985)
  if A0_205985.generate_type == L1_205958.generate_type.pet then
    L6_205963.fill_layout(A0_205985)
  elseif A0_205985.generate_type == L1_205958.generate_type.relic then
    L5_205962.fill_layout(A0_205985)
  else
    local L1_205986 = A0_205985.generate_type, L1_205958.generate_type
    if L1_205986 == L1_205958.generate_type.hero then
      L1_205986 = L4_205961.fill_layout
      L1_205986(A0_205985)
      local L2_205987 = A0_205985
    end
  end
end

L7_205964.fill_layout = L8_205965

function L8_205965(A0_205988)
  if A0_205988.generate_type == L1_205958.generate_type.pet then
    L6_205963.fill_common_info(A0_205988)
  elseif A0_205988.generate_type == L1_205958.generate_type.relic then
    L5_205962.fill_common_info(A0_205988)
  else
    local L1_205989 = A0_205988.generate_type, L1_205958.generate_type
    if L1_205989 == L1_205958.generate_type.hero then
      L1_205989 = L4_205961.fill_common_info
      L1_205989(A0_205988)
      local L2_205990 = A0_205988
    end
  end
end

L7_205964.fill_common_info = L8_205965

function L8_205965(A0_205991)
  if A0_205991.generate_type == L1_205958.generate_type.relic then
    return L5_205962.get_popup_text(A0_205991)
  else
    local L1_205992 = L7_205964.baseclass.get_popup_text, A0_205991
    return L1_205992(A0_205991)
  end
end

L7_205964.get_popup_text = L8_205965

function L8_205965(A0_205993, A1_205994)
  if A0_205993.generate_type == L1_205958.generate_type.relic then
    L5_205962.on_icon_click(A0_205993, A1_205994)
  else
    local L2_205995 = L7_205964.baseclass.on_icon_click, A0_205993
    L2_205995(A0_205993, A1_205994)
    local L4_205996 = A0_205993
  end
end

L7_205964.on_icon_click = L8_205965

function L8_205965(A0_205997, A1_205998, A2_205999)
  local L3_206000, L4_206001
  L3_206000 = A1_205998.model
  L3_206000 = L3_206000.event_sale_packs
  L4_206001 = A0_205997._n
  L3_206000 = L3_206000[L4_206001]
  L4_206001 = A1_205998.model
  L4_206001 = L4_206001.donate
  L4_206001 = L4_206001[A0_205997.def.id]
  local L5_206002 = L4_206001.state, L4_206001, A2_205999
  L5_206002 = L5_206002(L4_206001, A2_205999)
  if L5_206002 == L1_205958.donate_state.available then
    local L8_206005 = A0_205997.purchase_count or 1, L4_206001.get_purchases_from, L4_206001, L3_206000.generated_at
    local L9_206006 = L4_206001:get_purchases_from(L3_206000.generated_at)
    if L8_206005 <= L9_206006 then
      L5_206002 = L1_205958.donate_state.disabled
    end
  end
  A0_205997.state = L5_206002
  L9_206006 = L4_206001
  L8_206005 = L4_206001.gems_all
  L8_206005 = L8_206005(L9_206006)
  A0_205997.gems_all = L8_206005
  L9_206006 = A0_205997
  L8_206005 = A0_205997.update_localized_price
  L8_206005(L9_206006)
end

L7_205964.update_data = L8_205965
return L7_205964
