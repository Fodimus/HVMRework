local L0_228890, L3_228893 = require, "utils.common"
L0_228890 = L0_228890(L3_228893)
L3_228893 = require
L3_228893 = L3_228893("ui.message_box")
local L2_228892 = L0_228890.class()

function L2_228892._init(A0_228894, A1_228895)
  A0_228894.data = A1_228895
end

function L2_228892.show(A0_228896)
  local L1_228897 = L1_228891.show, {
    caption = A0_228896.data.chapter
  }
  local L5_228901 = {
    caption = A0_228896.data.chapter
  }, L0_228890.format, {
    TRSTR["map.select_chapter.locked_format"],
    cause = A0_228896.data.cause
  }, TRSTR["map.select_chapter.locked_format"], A0_228896.data
  local L6_228902 = L0_228890.format
  L6_228902 = L6_228902({
    TRSTR["map.select_chapter.locked_format"],
    cause = A0_228896.data.cause
  })
  L5_228901.text = L6_228902
  L1_228897(L5_228901)
end

return L2_228892
