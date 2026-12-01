local L0_187835, L1_187836, L2_187837
L0_187835 = {}
L1_187836 = 100

function L2_187837(A0_187838, A1_187839)
  local L2_187840
  L2_187840 = A0_187838.top
  L2_187840 = L2_187840 + A0_187838.height
  local L3_187841 = MyGUI.ControllerManager.getInstancePtr().createItem, MyGUI.ControllerManager.getInstancePtr(), "ControllerPosition"
  L3_187841 = L3_187841(MyGUI.ControllerManager.getInstancePtr(), "ControllerPosition")
  L3_187841.position = A0_187838.position
  L3_187841.time = A1_187839 or L2_187840 / L1_187836
  L3_187841["function"] = "Inertional"
  A0_187838.position = MyGUI.IntPoint(A0_187838.left, -L2_187840)
  local L4_187842, L5_187843 = MyGUI.ControllerManager.getInstancePtr().addItem, MyGUI.ControllerManager.getInstancePtr(), A0_187838
  local L6_187844 = A0_187838, L3_187841
  L4_187842(L5_187843, L6_187844, L3_187841)
  local L7_187845 = L3_187841
end

L0_187835.show_drop_down = L2_187837

function L2_187837(A0_187846, A1_187847)
  local L2_187848
  L2_187848 = application
  L2_187848 = L2_187848.size
  L2_187848 = L2_187848.height
  L2_187848 = L2_187848 - A0_187846.top
  local L3_187849 = MyGUI.ControllerManager.getInstancePtr().createItem, MyGUI.ControllerManager.getInstancePtr(), "ControllerPosition"
  L3_187849 = L3_187849(MyGUI.ControllerManager.getInstancePtr(), "ControllerPosition")
  L3_187849.position = A0_187846.position
  L3_187849.time = A1_187847 or L2_187848 / L1_187836
  L3_187849["function"] = "Inertional"
  A0_187846.position = MyGUI.IntPoint(A0_187846.left, application.size.height + L2_187848)
  local L4_187850, L5_187851 = MyGUI.ControllerManager.getInstancePtr().addItem, MyGUI.ControllerManager.getInstancePtr(), A0_187846
  local L6_187852 = A0_187846, L3_187849
  L4_187850(L5_187851, L6_187852, L3_187849)
  local L7_187853 = L3_187849
end

L0_187835.show_drop_up = L2_187837

function L2_187837(A0_187854, A1_187855)
  local L2_187856, L3_187857 = MyGUI.ControllerManager.getInstancePtr().createItem, MyGUI.ControllerManager.getInstancePtr(), "ControllerPosition"
  L2_187856 = L2_187856(L3_187857, "ControllerPosition")
  L3_187857 = application
  L3_187857 = L3_187857.size
  L3_187857 = L3_187857.height
  L3_187857 = L3_187857 - A0_187854.top
  L2_187856.position = {
    A0_187854.left,
    application.size.height
  }
  L2_187856.time = A1_187855 or L3_187857 / L1_187836
  L2_187856["function"] = "Inertional"
  local L4_187858, L5_187859 = MyGUI.ControllerManager.getInstancePtr().addItem, MyGUI.ControllerManager.getInstancePtr(), A0_187854
  local L6_187860 = A0_187854, L2_187856
  L4_187858(L5_187859, L6_187860, L2_187856)
  local L7_187861 = L2_187856
end

L0_187835.hide_down = L2_187837

function L2_187837(A0_187862, A1_187863)
  local L2_187864, L3_187865 = MyGUI.ControllerManager.getInstancePtr().createItem, MyGUI.ControllerManager.getInstancePtr(), "ControllerPosition"
  L2_187864 = L2_187864(L3_187865, "ControllerPosition")
  L3_187865 = A0_187862.top
  L3_187865 = L3_187865 + A0_187862.height
  L2_187864.position = {
    A0_187862.left,
    -A0_187862.height
  }
  L2_187864.time = A1_187863 or L3_187865 / L1_187836
  L2_187864["function"] = "Inertional"
  local L4_187866, L5_187867 = MyGUI.ControllerManager.getInstancePtr().addItem, MyGUI.ControllerManager.getInstancePtr(), A0_187862
  local L6_187868 = A0_187862, L2_187864
  L4_187866(L5_187867, L6_187868, L2_187864)
  local L7_187869 = L2_187864
end

L0_187835.hide_up = L2_187837

function L2_187837(A0_187870, A1_187871)
  local L2_187872
  L2_187872 = A0_187870.top
  L2_187872 = -L2_187872
  local L3_187873 = MyGUI.ControllerManager.getInstancePtr().createItem, MyGUI.ControllerManager.getInstancePtr(), "ControllerPosition"
  L3_187873 = L3_187873(MyGUI.ControllerManager.getInstancePtr(), "ControllerPosition")
  L3_187873.position = {
    A0_187870.left,
    0
  }
  L3_187873.time = A1_187871 or L2_187872 / L1_187836
  L3_187873["function"] = "Inertional"
  local L4_187874, L5_187875 = MyGUI.ControllerManager.getInstancePtr().addItem, MyGUI.ControllerManager.getInstancePtr(), A0_187870
  local L6_187876 = A0_187870, L3_187873
  L4_187874(L5_187875, L6_187876, L3_187873)
  local L7_187877 = L3_187873
end

L0_187835.show_down = L2_187837

function L2_187837(A0_187878, A1_187879)
  local L2_187880
  L2_187880 = A0_187878.bottom
  L2_187880 = L2_187880 - application.size.height
  local L3_187881 = MyGUI.ControllerManager.getInstancePtr().createItem, MyGUI.ControllerManager.getInstancePtr(), "ControllerPosition"
  L3_187881 = L3_187881(MyGUI.ControllerManager.getInstancePtr(), "ControllerPosition")
  L3_187881.position = {
    A0_187878.left,
    application.size.height - A0_187878.height
  }
  L3_187881.time = A1_187879 or L2_187880 / L1_187836
  L3_187881["function"] = "Inertional"
  local L4_187882, L5_187883 = MyGUI.ControllerManager.getInstancePtr().addItem, MyGUI.ControllerManager.getInstancePtr(), A0_187878
  local L6_187884 = A0_187878, L3_187881
  L4_187882(L5_187883, L6_187884, L3_187881)
  local L7_187885 = L3_187881
end

L0_187835.show_up = L2_187837

function L2_187837(A0_187886, A1_187887)
  local L2_187888
  L2_187888 = application
  L2_187888 = L2_187888.size
  L2_187888 = L2_187888.width
  L2_187888 = L2_187888 - A0_187886.left
  local L3_187889 = MyGUI.ControllerManager.getInstancePtr().createItem, MyGUI.ControllerManager.getInstancePtr(), "ControllerPosition"
  L3_187889 = L3_187889(MyGUI.ControllerManager.getInstancePtr(), "ControllerPosition")
  L3_187889.position = A0_187886.position
  L3_187889.time = A1_187887 or L2_187888 / L1_187836
  L3_187889["function"] = "Inertional"
  A0_187886.position = MyGUI.IntPoint(application.size.width, A0_187886.top)
  local L4_187890, L5_187891 = MyGUI.ControllerManager.getInstancePtr().addItem, MyGUI.ControllerManager.getInstancePtr(), A0_187886
  local L6_187892 = A0_187886, L3_187889
  L4_187890(L5_187891, L6_187892, L3_187889)
  local L7_187893 = L3_187889
end

L0_187835.show_drop_right = L2_187837

function L2_187837(A0_187894, A1_187895)
  local L2_187896, L3_187897 = MyGUI.ControllerManager.getInstancePtr().createItem, MyGUI.ControllerManager.getInstancePtr(), "ControllerPosition"
  L2_187896 = L2_187896(L3_187897, "ControllerPosition")
  L3_187897 = application
  L3_187897 = L3_187897.size
  L3_187897 = L3_187897.width
  L3_187897 = L3_187897 - A0_187894.left
  L2_187896.position = {
    application.size.width,
    A0_187894.top
  }
  L2_187896.time = A1_187895 or L3_187897 / L1_187836
  L2_187896["function"] = "Inertional"
  local L4_187898, L5_187899 = MyGUI.ControllerManager.getInstancePtr().addItem, MyGUI.ControllerManager.getInstancePtr(), A0_187894
  local L6_187900 = A0_187894, L2_187896
  L4_187898(L5_187899, L6_187900, L2_187896)
  local L7_187901 = L2_187896
end

L0_187835.hide_right = L2_187837

function L2_187837(A0_187902, A1_187903)
  local L2_187904
  L2_187904 = A0_187902.width
  local L3_187905 = MyGUI.ControllerManager.getInstancePtr().createItem, MyGUI.ControllerManager.getInstancePtr(), "ControllerPosition"
  L3_187905 = L3_187905(MyGUI.ControllerManager.getInstancePtr(), "ControllerPosition")
  L3_187905.position = A0_187902.position
  L3_187905.time = A1_187903 or L2_187904 / L1_187836
  L3_187905["function"] = "Inertional"
  A0_187902.position = MyGUI.IntPoint(-L2_187904, A0_187902.top)
  local L4_187906, L5_187907 = MyGUI.ControllerManager.getInstancePtr().addItem, MyGUI.ControllerManager.getInstancePtr(), A0_187902
  local L6_187908 = A0_187902, L3_187905
  L4_187906(L5_187907, L6_187908, L3_187905)
  local L7_187909 = L3_187905
end

L0_187835.show_drop_left = L2_187837

function L2_187837(A0_187910, A1_187911)
  local L2_187912, L3_187913 = MyGUI.ControllerManager.getInstancePtr().createItem, MyGUI.ControllerManager.getInstancePtr(), "ControllerPosition"
  L2_187912 = L2_187912(L3_187913, "ControllerPosition")
  L3_187913 = A0_187910.width
  L2_187912.position = {
    -L3_187913,
    A0_187910.top
  }
  L2_187912.time = A1_187911 or L3_187913 / L1_187836
  L2_187912["function"] = "Inertional"
  local L4_187914, L5_187915 = MyGUI.ControllerManager.getInstancePtr().addItem, MyGUI.ControllerManager.getInstancePtr(), A0_187910
  local L6_187916 = A0_187910, L2_187912
  L4_187914(L5_187915, L6_187916, L2_187912)
  local L7_187917 = L2_187912
end

L0_187835.hide_left = L2_187837
return L0_187835
