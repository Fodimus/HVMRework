local L0_262876, L2_262878, L3_262879, L4_262880 = require, "utils.common", nil, nil
L0_262876 = L0_262876(L2_262878)
L2_262878 = L0_262876.class
L2_262878 = L2_262878()
L3_262879 = 25
L4_262880 = 4

function L2_262878._init(A0_262881, A1_262882, A2_262883)
  local L3_262884
  A0_262881.widgetType = 100
  A0_262881.caption = A1_262882
  L3_262884 = L2_262878
  A0_262881.size = L3_262884
  L3_262884 = A2_262883 or "#011b2d"
  A0_262881.lb_color = L3_262884
end

function L2_262878.createWidget(A0_262885, A1_262886)
  local L2_262887, L3_262888 = A1_262886.createWidget, A1_262886, "TextBox"
  local L4_262889 = "TextBox", "nx_label_h1"
  local L5_262890 = "nx_label_h1", MyGUI
  local L9_262894 = MyGUI.IntCoord, 50, L3_262879, 346, 16
  local L9_262894, L10_262895 = L9_262894(50, L3_262879, 346, 16), 50
  L10_262895 = MyGUI
  L10_262895 = L10_262895.Align
  L10_262895 = L10_262895()
  L2_262887(L3_262888, L4_262889, L5_262890, L9_262894, L10_262895, "caption")
  local L8_262893 = "caption"
end

function L2_262878.updateWidget(A0_262896, A1_262897, A2_262898, A3_262899)
  local L4_262900 = A1_262897.findWidget, A1_262897, "caption"
  L4_262900 = L4_262900(A1_262897, "caption")
  local L6_262901 = L4_262900.setProperty, L4_262900, "TextOutlineColour"
  local L7_262902 = L4_262900, "TextOutlineColour", A0_262896.lb_color
  L6_262901(L7_262902, "TextOutlineColour", A0_262896.lb_color)
  local L8_262903 = "TextOutlineColour"
  L6_262901 = A0_262896.caption
  L4_262900.caption = L6_262901
end

return L2_262878
