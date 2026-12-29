import FiniteRows

namespace TwoColorWindow
namespace Finite201To500

open PowerSeries

private def data0Part0 : Array ℤ := (List.toArray [1, 2, 2, 4, 4, 4, 7, 6, 7, 8, 9, 10, 10, 12, 10, 14])
private def data0Part1 : Array ℤ := (List.toArray [14, 14, 16, 14, 17, 18, 19, 18, 21, 20, 21, 22, 23, 24, 24, 28])
private def data0Part2 : Array ℤ := (List.toArray [24, 28, 26, 28, 30, 30, 32, 32, 32, 32, 35, 34, 35, 36, 39, 36])
private def data0Part3 : Array ℤ := (List.toArray [41, 38, 41, 42, 41, 42, 41, 46, 44, 48, 46, 48, 48, 50, 48, 50])
private def data0Part4 : Array ℤ := (List.toArray [50, 52, 54, 54, 54, 56, 56, 56, 59, 58, 59, 58, 63, 58, 65, 60])
private def data0Part5 : Array ℤ := (List.toArray [65, 66, 65, 68, 67, 68, 67, 70, 69, 70, 70, 74, 72, 76, 76, 76])
private def data0Part6 : Array ℤ := (List.toArray [76, 78, 76, 80, 78, 82, 80, 82, 80, 84, 86, 84, 88, 84, 89, 88])
private def data0Part7 : Array ℤ := (List.toArray [91, 88, 93, 90, 93, 90, 93, 92, 97, 96, 97, 100, 97, 100, 101, 102])
private def data0Part8 : Array ℤ := (List.toArray [101, 102, 103, 102, 104, 106, 104, 108, 108, 110, 108, 112, 108, 116, 110, 116])
private def data0Part9 : Array ℤ := (List.toArray [112, 116, 116, 116, 118, 116, 120, 118, 120, 120, 122, 120, 127, 124, 127, 126])
private def data0Part10 : Array ℤ := (List.toArray [129, 126, 129, 128, 131, 130, 131, 130, 133, 132, 133, 136, 137, 136, 141, 138])
private def data0Part11 : Array ℤ := (List.toArray [141, 140, 141, 140, 141, 146, 142, 148, 142, 148, 146, 148, 146, 150, 148, 154])
private def data0Part12 : Array ℤ := (List.toArray [150, 156, 150, 156, 154, 156, 158, 158, 160, 158, 162, 158, 162, 160, 162, 162])
private def data0Part13 : Array ℤ := (List.toArray [164, 162, 167, 168, 167, 170, 169, 170, 173, 170, 175, 172, 177, 172, 177, 172])
private def data0Part14 : Array ℤ := (List.toArray [177, 176, 181, 178, 181, 178, 181, 184, 183, 184, 185, 186, 185, 190, 187, 190])
private def data0Part15 : Array ℤ := (List.toArray [188, 194, 188, 194, 190, 196, 194, 196, 194, 198, 194, 198, 196, 200, 198, 202])
private def data0Part16 : Array ℤ := (List.toArray [204, 202, 206, 206, 206, 206, 208, 208, 208, 210, 208, 212, 212, 212, 212, 212])
private def data0Part17 : Array ℤ := (List.toArray [213, 214, 215, 214, 223, 216, 223, 218, 223, 222, 225, 222, 225, 222, 229, 222])
private def data0Part18 : Array ℤ := (List.toArray [231, 226, 231, 230, 231, 230, 231, 232, 231, 236, 233, 236, 235, 240, 235, 242])
private def data0Part19 : Array ℤ := (List.toArray [237, 242, 240, 244, 242, 246, 246, 246, 248, 246, 248, 250, 248, 250, 248, 252])
private def data0Part20 : Array ℤ := (List.toArray [248, 256, 250, 256, 252, 258, 256, 258, 260, 258, 262, 264, 262, 264, 262, 266])
private def data0Part21 : Array ℤ := (List.toArray [266, 266, 266, 266, 268, 266, 271, 268, 273, 270, 277, 270, 277, 270, 277, 274])
private def data0Part22 : Array ℤ := (List.toArray [279, 276, 283, 278, 283, 280, 285, 280, 285, 286, 285, 288, 285, 288, 289, 292])
private def data0Part23 : Array ℤ := (List.toArray [289, 292, 291, 292, 293, 294, 293, 294, 293, 294, 297, 298, 300, 304, 300, 304])
private def data0Part24 : Array ℤ := (List.toArray [304, 304, 304, 306, 306, 308, 306, 312, 306, 314, 306, 314, 310, 314, 310, 316])
private def data0Part25 : Array ℤ := (List.toArray [312, 316, 314, 318, 314, 320, 322, 322, 322, 324, 322, 324, 326, 324, 328, 324])
private def data0Part26 : Array ℤ := (List.toArray [332, 326, 332, 326, 335, 330, 335, 332, 337, 332, 337, 334, 337, 338, 339, 338])
private def data0Part27 : Array ℤ := (List.toArray [339, 340, 341, 342, 345, 342, 347, 342, 347, 346, 351, 348, 353, 352, 353, 354])
private def data0Part28 : Array ℤ := (List.toArray [353, 354, 355, 356, 355, 358, 355, 358, 361, 358, 361, 358, 361, 362, 362, 366])
private def data0Part29 : Array ℤ := (List.toArray [362, 368, 366, 368, 368, 370, 368, 378, 370, 378, 370, 380, 370, 380, 372, 380])
private def data0Part30 : Array ℤ := (List.toArray [376, 380, 376, 382, 380, 382, 384, 384, 384, 384, 388, 384, 388, 386, 388, 386])
private def data0Part31 : Array ℤ := (List.toArray [392, 390, 394, 392, 394, 396, 396, 396, 398, 396, 401, 398, 401, 398, 405, 402])
private def data0Part32 : Array ℤ := (List.toArray [405, 404, 407, 406, 407, 408, 407, 408, 409, 408, 411, 408, 413, 408, 417, 408])
private def data0Part33 : Array ℤ := (List.toArray [419, 412, 419, 420, 421, 420, 423, 422, 423, 422, 425, 422, 427, 426, 429, 430])
private def data0Part34 : Array ℤ := (List.toArray [429, 430, 429, 430, 429, 434, 429, 436, 430, 438, 430, 440, 436, 440, 436, 442])
private def data0Part35 : Array ℤ := (List.toArray [436, 446, 440, 446, 444, 446, 444, 448, 446, 448, 448, 452, 448, 454, 450, 454])
private def data0Part36 : Array ℤ := (List.toArray [454, 456, 456, 456, 456, 456, 460, 458, 460, 460, 460, 462, 464, 464, 464, 464])
private def data0Part37 : Array ℤ := (List.toArray [464, 464, 466, 466, 470, 468, 472, 468, 473, 476, 473, 476, 475, 478, 481, 478])
private def data0Part38 : Array ℤ := (List.toArray [481, 480, 483, 480, 483, 480, 483, 480, 491, 480, 493, 482, 493, 482, 493, 484])
private def data0Part39 : Array ℤ := (List.toArray [493, 488, 493, 492, 493, 492, 495, 498, 497, 502, 497, 502, 501, 504, 501, 506])
private def data0Part40 : Array ℤ := (List.toArray [505, 506, 505, 506, 505, 510, 505, 510, 507, 512, 510, 516, 512, 516, 514, 518])
private def data0Part41 : Array ℤ := (List.toArray [514, 518, 516, 520, 516, 522, 516, 522, 518, 522, 526, 526, 526, 528, 526, 528])
private def data0Part42 : Array ℤ := (List.toArray [528, 530, 528, 534, 532, 534, 534, 534, 534, 540, 536, 540, 536, 542, 540, 544])
private def data0Part43 : Array ℤ := (List.toArray [542, 544, 542, 544, 542, 544, 544, 544, 548, 546, 548, 548, 550, 548, 553, 552])
private def data0Part44 : Array ℤ := (List.toArray [555, 552, 561, 552, 563, 554, 563, 558, 563, 560, 565, 562, 565, 562, 571, 562])
private def data0Part45 : Array ℤ := (List.toArray [571, 566, 571, 566, 573, 566, 573, 568, 573, 570, 573, 576, 577, 576, 577, 580])
private def data0Part46 : Array ℤ := (List.toArray [577, 580, 579, 582, 579, 586, 581, 586, 585, 586, 585, 588, 589, 590, 591, 594])
private def data0Part47 : Array ℤ := (List.toArray [591, 594, 591, 594, 594, 598, 596, 600, 598, 600, 600, 600, 600, 602, 604, 602])
private def data0Part48 : Array ℤ := (List.toArray [604, 606, 604, 610, 606, 610, 606, 610, 606, 612, 606, 612, 608, 618, 608, 622])
private def data0Part49 : Array ℤ := (List.toArray [610, 624, 618, 624, 618, 624, 622, 624, 624, 624, 626, 626, 630, 626, 630, 626])
private def data0Part50 : Array ℤ := (List.toArray [630, 630, 632, 630, 634, 632, 634, 634, 638, 634, 638, 634, 639, 636, 641, 636])
private def data0Part51 : Array ℤ := (List.toArray [645, 636, 645, 640, 649, 644, 649, 648, 649, 650, 653, 650, 655, 650, 657, 650])
private def data0Part52 : Array ℤ := (List.toArray [659, 650, 659, 654, 659, 658, 659, 660, 661, 664, 661, 666, 661, 666, 665, 668])
private def data0Part53 : Array ℤ := (List.toArray [669, 668, 669, 668, 669, 670, 669, 670, 675, 670, 677, 670, 677, 678, 679, 678])
private def data0Part54 : Array ℤ := (List.toArray [681, 680, 681, 682, 681, 682, 682, 690, 682, 690, 686, 692, 690, 694, 690, 696])
private def data0Part55 : Array ℤ := (List.toArray [690, 696, 692, 698, 692, 700, 696, 700, 696, 702, 696, 702, 696, 704, 698, 706])
private def data0Part56 : Array ℤ := (List.toArray [698, 710, 700, 710, 704, 710, 706, 712, 708, 712, 716, 712, 716, 714, 716, 716])
private def data0Part57 : Array ℤ := (List.toArray [720, 720, 720, 720, 724, 720, 726, 722, 728, 722, 728, 722, 730, 724, 730, 726])
private def data0Part58 : Array ℤ := (List.toArray [730, 726, 733, 732, 733, 734, 737, 734, 737, 734, 737, 740, 739, 740, 741, 740])
private def data0Part59 : Array ℤ := (List.toArray [741, 740, 745, 742, 747, 744, 747, 748, 751, 748, 751, 750, 757, 750, 759, 750])
private def data0Part60 : Array ℤ := (List.toArray [759, 754, 759, 756, 759, 756, 763, 760, 763, 762, 765, 762, 767, 766, 769, 766])
private def data0Part61 : Array ℤ := (List.toArray [769, 766, 769, 768, 769, 774, 771, 774, 771, 774, 771, 774, 771, 774, 775, 782])
private def data0Part62 : Array ℤ := (List.toArray [776, 786, 780, 786, 784, 788, 784, 788, 786, 792, 786, 794, 786, 796, 786, 796])
private def data0Part63 : Array ℤ := (List.toArray [790, 796, 792, 800, 794, 800, 796, 800, 796, 804, 798, 804, 798, 804, 798, 806])
private def data0Part64 : Array ℤ := (List.toArray [802, 806, 806, 806, 808, 806, 812, 806, 814, 808, 814, 812, 818, 814, 820, 816])
private def data0Part65 : Array ℤ := (List.toArray [820, 820, 820, 820, 822, 824, 822, 824, 822, 824, 824, 830, 824, 830, 826, 830])
private def data0Part66 : Array ℤ := (List.toArray [835, 832, 835, 832, 837, 832, 837, 834, 837, 836, 841, 836, 843, 836, 843, 840])
private def data0Part67 : Array ℤ := (List.toArray [845, 842, 847, 842, 847, 842, 847, 842, 851, 848, 855, 848, 857, 848, 857, 850])
private def data0Part68 : Array ℤ := (List.toArray [857, 852, 859, 856, 863, 858, 863, 862, 867, 862, 867, 864, 867, 868, 869, 868])
private def data0Part69 : Array ℤ := (List.toArray [869, 870, 869, 870, 869, 874, 871, 874, 871, 878, 873, 878, 873, 882, 873, 884])
private def data0Part70 : Array ℤ := (List.toArray [875, 884, 876, 886, 876, 886, 884, 886, 886, 888, 886, 894, 886, 894, 890, 894])
private def data0Part71 : Array ℤ := (List.toArray [894, 896, 898, 896, 900, 896, 900, 900, 900, 902, 900, 906, 900, 908, 900, 908])
private def data0Part72 : Array ℤ := (List.toArray [900, 908, 900, 910, 908, 910, 912, 912, 912, 916, 914, 916, 916, 916, 916, 916])
private def data0Part73 : Array ℤ := (List.toArray [918, 916, 918, 920, 920, 922, 920, 922, 924, 926, 924, 930, 926, 930, 928, 932])
private def data0Part74 : Array ℤ := (List.toArray [928, 932, 936, 932, 938, 932, 939, 936, 939, 936, 943, 936, 943, 938, 945, 942])
private def data0Part75 : Array ℤ := (List.toArray [947, 944, 947, 946, 949, 946, 955, 946, 955, 946, 955, 946, 959, 946, 959, 948])
private def data0Part76 : Array ℤ := (List.toArray [959, 950, 959, 952, 959, 956, 961, 956, 961, 962, 965, 964, 969, 964, 969, 970])
private def data0Part77 : Array ℤ := (List.toArray [969, 972, 971, 974, 971, 976, 971, 978, 973, 978, 975, 980, 975, 984, 979, 984])
private def data0Part78 : Array ℤ := (List.toArray [981, 984, 981, 984, 983, 986, 987, 988, 987, 988, 987, 988, 988, 992, 988, 992])
private def data0Part79 : Array ℤ := (List.toArray [992, 992, 996, 996, 996, 998, 998, 1002, 998, 1002, 998, 1004, 1002, 1004, 1004, 1004])
private def data0Part80 : Array ℤ := (List.toArray [1006, 1012, 1006, 1012, 1006, 1016, 1006, 1016, 1008, 1016, 1012, 1020, 1012, 1020, 1012, 1020])
private def data0Part81 : Array ℤ := (List.toArray [1020, 1022, 1022, 1024, 1022, 1024, 1024, 1028, 1024, 1028, 1024, 1028, 1026, 1030, 1026, 1034])
private def data0Part82 : Array ℤ := (List.toArray [1030, 1034, 1030, 1036, 1034, 1036, 1036, 1036, 1038, 1036, 1038, 1036, 1040, 1036, 1044, 1038])
private def data0Part83 : Array ℤ := (List.toArray [1044, 1042, 1048, 1042, 1051, 1044, 1053, 1046, 1057, 1046, 1061, 1046, 1061, 1054, 1061, 1054])
private def data0Part84 : Array ℤ := (List.toArray [1061, 1056, 1061, 1060, 1063, 1060, 1063, 1060, 1065, 1062, 1067, 1062, 1067, 1066, 1067, 1068])
private def data0Part85 : Array ℤ := (List.toArray [1069, 1070, 1071, 1070, 1071, 1070, 1075, 1070, 1079, 1072, 1079, 1076, 1079, 1076, 1079, 1078])
private def data0Part86 : Array ℤ := (List.toArray [1079, 1078, 1083, 1080, 1085, 1092, 1085, 1092, 1087, 1092, 1091, 1092, 1093, 1094, 1093, 1094])
private def data0Part87 : Array ℤ := (List.toArray [1095, 1096, 1095, 1098, 1099, 1098, 1099, 1102, 1099, 1102, 1099, 1102, 1103, 1102, 1108, 1106])
private def data0Part88 : Array ℤ := (List.toArray [1108, 1106, 1110, 1110, 1110, 1112, 1112, 1116, 1112, 1118, 1112, 1118, 1112, 1118, 1114, 1120])
private def data0Part89 : Array ℤ := (List.toArray [1114, 1122, 1114, 1122, 1118, 1124, 1118, 1130, 1122, 1132, 1124, 1134, 1124, 1136, 1124, 1136])
private def data0Part90 : Array ℤ := (List.toArray [1124, 1140, 1126, 1140, 1130, 1140, 1138, 1140, 1138, 1140, 1140, 1140, 1144, 1142, 1144, 1144])
private def data0Part91 : Array ℤ := (List.toArray [1150, 1144, 1150, 1148, 1150, 1148, 1152, 1148, 1154, 1150, 1154, 1152, 1154, 1154, 1156, 1154])
private def data0Part92 : Array ℤ := (List.toArray [1156, 1154, 1158, 1154, 1162, 1154, 1164, 1158, 1164, 1158, 1165, 1162, 1165, 1166, 1173, 1168])
private def data0Part93 : Array ℤ := (List.toArray [1175, 1168, 1175, 1172, 1175, 1172, 1175, 1174, 1175, 1178, 1179, 1178, 1183, 1182, 1183, 1182])
private def data0Part94 : Array ℤ := (List.toArray [1183, 1182, 1189, 1184, 1189, 1186, 1189, 1186, 1189, 1188, 1191, 1188, 1195, 1188, 1197, 1188])
private def data0Part95 : Array ℤ := (List.toArray [1197, 1192, 1199, 1194, 1199, 1196, 1199, 1200, 1201, 1200, 1203, 1204, 1203, 1206, 1205, 1206])
private def data0Part96 : Array ℤ := (List.toArray [1209, 1206, 1209, 1206, 1213, 1210, 1213, 1212, 1213, 1212, 1217, 1212, 1217, 1214, 1221, 1222])
private def data0Part97 : Array ℤ := (List.toArray [1221, 1222, 1223, 1224, 1223, 1226, 1223, 1226, 1224, 1230, 1224, 1236, 1226, 1236, 1226, 1238])
private def data0Part98 : Array ℤ := (List.toArray [1230, 1240, 1230, 1240, 1230, 1240, 1230, 1242, 1238, 1244, 1238, 1246, 1238, 1246, 1240, 1246])
private def data0Part99 : Array ℤ := (List.toArray [1242, 1250, 1242, 1250, 1244, 1250, 1246, 1250, 1246, 1252, 1246, 1254, 1250, 1256, 1250, 1258])
private def data0Part100 : Array ℤ := (List.toArray [1254, 1258, 1262, 1260, 1262, 1262, 1268, 1262, 1268, 1266, 1268, 1270, 1270, 1270, 1270, 1270])
private def data0Part101 : Array ℤ := (List.toArray [1270, 1272, 1272, 1272, 1274, 1276, 1274, 1276, 1278, 1276, 1282, 1276, 1282, 1276, 1284, 1282])
private def data0Part102 : Array ℤ := (List.toArray [1286, 1282, 1286, 1282, 1286, 1282, 1288, 1282, 1289, 1290, 1291, 1290, 1293, 1292, 1293, 1292])
private def data0Part103 : Array ℤ := (List.toArray [1293, 1294, 1293, 1298, 1293, 1302, 1297, 1302, 1305, 1302, 1305, 1304, 1309, 1304, 1313, 1306])
private def data0Part104 : Array ℤ := (List.toArray [1313, 1308, 1313, 1308, 1315, 1308, 1315, 1308, 1317, 1308, 1321, 1310, 1325, 1312, 1327, 1312])
private def data0Part105 : Array ℤ := (List.toArray [1327, 1318, 1327, 1320, 1329, 1320, 1329, 1324, 1329, 1328, 1331, 1328, 1331, 1332, 1331, 1334])
private def data0Part106 : Array ℤ := (List.toArray [1331, 1334, 1333, 1334, 1333, 1338, 1333, 1340, 1337, 1340, 1337, 1342, 1339, 1342, 1341, 1348])
private def data0Part107 : Array ℤ := (List.toArray [1343, 1348, 1345, 1348, 1349, 1350, 1349, 1352, 1349, 1356, 1350, 1360, 1350, 1360, 1354, 1360])
private def data0Part108 : Array ℤ := (List.toArray [1354, 1362, 1356, 1368, 1362, 1368, 1362, 1368, 1362, 1370, 1366, 1372, 1368, 1372, 1368, 1372])
private def data0Part109 : Array ℤ := (List.toArray [1370, 1372, 1370, 1376, 1370, 1378, 1372, 1378, 1372, 1380, 1372, 1380, 1378, 1380, 1382, 1380])
private def data0Part110 : Array ℤ := (List.toArray [1382, 1384, 1382, 1384, 1384, 1384, 1388, 1386, 1388, 1386, 1392, 1394, 1392, 1398, 1392, 1398])
private def data0Part111 : Array ℤ := (List.toArray [1396, 1400, 1396, 1400, 1398, 1400, 1400, 1400, 1404, 1404, 1408, 1404, 1408, 1408, 1408, 1412])
private def data0Part112 : Array ℤ := (List.toArray [1408, 1414, 1410, 1414, 1410, 1414, 1412, 1414, 1412, 1414, 1414, 1416, 1414, 1416, 1423, 1418])
private def data0Part113 : Array ℤ := (List.toArray [1423, 1420, 1427, 1420, 1427, 1422, 1427, 1426, 1431, 1426, 1431, 1426, 1433, 1426, 1437, 1426])
private def data0Part114 : Array ℤ := (List.toArray [1439, 1428, 1439, 1430, 1439, 1430, 1441, 1436, 1441, 1438, 1441, 1438, 1449, 1440, 1449, 1440])
private def data0Part115 : Array ℤ := (List.toArray [1453, 1440, 1455, 1444, 1455, 1446, 1455, 1448, 1457, 1452, 1457, 1456, 1457, 1456, 1459, 1460])
private def data0Part116 : Array ℤ := (List.toArray [1459, 1460, 1461, 1460, 1461, 1464, 1461, 1468, 1463, 1470, 1467, 1470, 1467, 1472, 1469, 1472])
private def data0Part117 : Array ℤ := (List.toArray [1471, 1472, 1473, 1476, 1473, 1476, 1473, 1478, 1473, 1478, 1475, 1478, 1477, 1480, 1477, 1482])
private def data0Part118 : Array ℤ := (List.toArray [1477, 1482, 1479, 1490, 1482, 1492, 1484, 1492, 1492, 1494, 1492, 1494, 1492, 1500, 1492, 1500])
private def data0Part119 : Array ℤ := (List.toArray [1492, 1502, 1500, 1502, 1504, 1502, 1504, 1502, 1506, 1502, 1506, 1502, 1506, 1504, 1508, 1506])
private def data0Part120 : Array ℤ := (List.toArray [1510, 1514, 1510, 1516, 1510, 1516, 1510, 1520, 1512, 1522, 1512, 1522, 1512, 1522, 1512, 1524])
private def data0Part121 : Array ℤ := (List.toArray [1516, 1524, 1518, 1526, 1518, 1530, 1522, 1530, 1522, 1530, 1526, 1532, 1528, 1532, 1532, 1532])
private def data0Part122 : Array ℤ := (List.toArray [1532, 1536, 1534, 1536, 1540, 1538, 1540, 1542, 1542, 1542, 1542, 1544, 1544, 1544, 1548, 1544])
private def data0Part123 : Array ℤ := (List.toArray [1550, 1546, 1550, 1546, 1550, 1548, 1554, 1550, 1554, 1550, 1558, 1550, 1561, 1556, 1563, 1558])
private def data0Part124 : Array ℤ := (List.toArray [1565, 1558, 1565, 1560, 1565, 1564, 1565, 1564, 1569, 1564, 1569, 1564, 1573, 1564, 1575, 1564])
private def data0Part125 : Array ℤ := (List.toArray [1575, 1568, 1577, 1568, 1579, 1572, 1579, 1572, 1583, 1572, 1583, 1576, 1583, 1578, 1583, 1578])
private def data0Part126 : Array ℤ := (List.toArray [1587, 1580, 1587, 1584, 1589, 1584, 1591, 1586, 1591, 1588, 1595, 1592, 1595, 1594, 1595, 1604])
private def data0Part127 : Array ℤ := (List.toArray [1595, 1604, 1595, 1604, 1599, 1608, 1599, 1608, 1601, 1608, 1601, 1608, 1609, 1610, 1613, 1610])
private def data0Part128 : Array ℤ := (List.toArray [1613, 1610, 1613, 1610, 1615, 1610, 1615, 1612, 1615, 1612, 1617, 1614, 1617, 1622, 1621, 1622])
private def data0Part129 : Array ℤ := (List.toArray [1621, 1622, 1621, 1624, 1623, 1624, 1626, 1628, 1626, 1630, 1628, 1630, 1628, 1630, 1628, 1632])
private def data0Part130 : Array ℤ := (List.toArray [1632, 1638, 1634, 1642, 1634, 1642, 1638, 1642, 1640, 1646, 1642, 1646, 1644, 1646, 1646, 1652])
private def data0Part131 : Array ℤ := (List.toArray [1646, 1654, 1646, 1654, 1646, 1660, 1646, 1660, 1646, 1660, 1652, 1662, 1654, 1662, 1654, 1662])
private def data0Part132 : Array ℤ := (List.toArray [1654, 1662, 1654, 1664, 1658, 1666, 1662, 1668, 1662, 1672, 1666, 1672, 1670, 1674, 1670, 1674])
private def data0Part133 : Array ℤ := (List.toArray [1672, 1674, 1674, 1674, 1674, 1674, 1676, 1678, 1680, 1678, 1680, 1678, 1680, 1678, 1680, 1680])
private def data0Part134 : Array ℤ := (List.toArray [1682, 1682, 1690, 1682, 1694, 1684, 1694, 1688, 1696, 1688, 1696, 1692, 1696, 1694, 1700, 1694])
private def data0Part135 : Array ℤ := (List.toArray [1702, 1694, 1703, 1698, 1703, 1698, 1707, 1700, 1707, 1702, 1709, 1706, 1711, 1708, 1711, 1708])
private def data0Part136 : Array ℤ := (List.toArray [1715, 1708, 1717, 1708, 1717, 1714, 1717, 1714, 1719, 1716, 1719, 1720, 1721, 1720, 1723, 1724])
private def data0Part137 : Array ℤ := (List.toArray [1723, 1724, 1723, 1724, 1723, 1724, 1725, 1724, 1729, 1724, 1729, 1724, 1729, 1726, 1735, 1728])
private def data0Part138 : Array ℤ := (List.toArray [1737, 1730, 1737, 1738, 1739, 1738, 1743, 1740, 1747, 1742, 1747, 1742, 1747, 1746, 1747, 1748])
private def data0Part139 : Array ℤ := (List.toArray [1747, 1748, 1755, 1748, 1755, 1752, 1755, 1752, 1757, 1754, 1757, 1756, 1761, 1756, 1761, 1762])
private def data0Part140 : Array ℤ := (List.toArray [1761, 1762, 1763, 1764, 1763, 1764, 1763, 1768, 1765, 1768, 1767, 1772, 1767, 1774, 1767, 1774])
private def data0Part141 : Array ℤ := (List.toArray [1770, 1776, 1770, 1776, 1772, 1776, 1774, 1776, 1774, 1784, 1778, 1784])
private def data0 : Array (Array (Array ℤ)) := (List.toArray [
  (List.toArray [data0Part0, data0Part1, data0Part2, data0Part3, data0Part4, data0Part5, data0Part6, data0Part7, data0Part8, data0Part9, data0Part10, data0Part11, data0Part12, data0Part13, data0Part14, data0Part15]),
  (List.toArray [data0Part16, data0Part17, data0Part18, data0Part19, data0Part20, data0Part21, data0Part22, data0Part23, data0Part24, data0Part25, data0Part26, data0Part27, data0Part28, data0Part29, data0Part30, data0Part31]),
  (List.toArray [data0Part32, data0Part33, data0Part34, data0Part35, data0Part36, data0Part37, data0Part38, data0Part39, data0Part40, data0Part41, data0Part42, data0Part43, data0Part44, data0Part45, data0Part46, data0Part47]),
  (List.toArray [data0Part48, data0Part49, data0Part50, data0Part51, data0Part52, data0Part53, data0Part54, data0Part55, data0Part56, data0Part57, data0Part58, data0Part59, data0Part60, data0Part61, data0Part62, data0Part63]),
  (List.toArray [data0Part64, data0Part65, data0Part66, data0Part67, data0Part68, data0Part69, data0Part70, data0Part71, data0Part72, data0Part73, data0Part74, data0Part75, data0Part76, data0Part77, data0Part78, data0Part79]),
  (List.toArray [data0Part80, data0Part81, data0Part82, data0Part83, data0Part84, data0Part85, data0Part86, data0Part87, data0Part88, data0Part89, data0Part90, data0Part91, data0Part92, data0Part93, data0Part94, data0Part95]),
  (List.toArray [data0Part96, data0Part97, data0Part98, data0Part99, data0Part100, data0Part101, data0Part102, data0Part103, data0Part104, data0Part105, data0Part106, data0Part107, data0Part108, data0Part109, data0Part110, data0Part111]),
  (List.toArray [data0Part112, data0Part113, data0Part114, data0Part115, data0Part116, data0Part117, data0Part118, data0Part119, data0Part120, data0Part121, data0Part122, data0Part123, data0Part124, data0Part125, data0Part126, data0Part127]),
  (List.toArray [data0Part128, data0Part129, data0Part130, data0Part131, data0Part132, data0Part133, data0Part134, data0Part135, data0Part136, data0Part137, data0Part138, data0Part139, data0Part140, data0Part141])
])

private def data1Part0 : Array ℤ := (List.toArray [1, 0, 0, 2, -1, 2, 1, 0, 2, 0, 4, -2, 4, 0, 2, 4])
private def data1Part1 : Array ℤ := (List.toArray [-2, 6, -2, 6, -1, 6, -1, 4, 4, 0, 6, -2, 11, -6, 12, -4])
private def data1Part2 : Array ℤ := (List.toArray [9, 0, 4, 6, 1, 8, -2, 12, -5, 14, -5, 14, -6, 16, -4, 10])
private def data1Part3 : Array ℤ := (List.toArray [3, 4, 11, -4, 16, -8, 22, -10, 20, -8, 20, -6, 16, -2, 12, 4])
private def data1Part4 : Array ℤ := (List.toArray [6, 10, 2, 14, -4, 22, -10, 26, -13, 30, -17, 32, -14, 26, -6, 16])
private def data1Part5 : Array ℤ := (List.toArray [7, 6, 13, 0, 22, -8, 26, -10, 31, -16, 34, -14, 33, -14, 32, -12])
private def data1Part6 : Array ℤ := (List.toArray [31, -10, 26, -2, 19, 6, 8, 18, -3, 32, -16, 40, -21, 46, -25, 48])
private def data1Part7 : Array ℤ := (List.toArray [-26, 48, -22, 42, -17, 36, -7, 26, 4, 14, 16, 6, 21, 0, 31, -8])
private def data1Part8 : Array ℤ := (List.toArray [34, -12, 44, -22, 50, -26, 56, -30, 58, -32, 60, -30, 54, -20, 42, -6])
private def data1Part9 : Array ℤ := (List.toArray [26, 12, 10, 26, -4, 40, -14, 48, -24, 60, -32, 64, -33, 66, -35, 66])
private def data1Part10 : Array ℤ := (List.toArray [-32, 62, -28, 58, -21, 50, -15, 44, -4, 32, 4, 28, 13, 14, 27, 2])
private def data1Part11 : Array ℤ := (List.toArray [42, -16, 58, -30, 75, -44, 82, -48, 87, -50, 86, -50, 87, -46, 80, -38])
private def data1Part12 : Array ℤ := (List.toArray [71, -24, 52, -4, 35, 14, 16, 32, 1, 46, -12, 56, -19, 64, -28, 72])
private def data1Part13 : Array ℤ := (List.toArray [-33, 76, -35, 80, -42, 88, -48, 94, -53, 96, -51, 94, -48, 86, -36, 74])
private def data1Part14 : Array ℤ := (List.toArray [-23, 60, -5, 40, 14, 20, 38, 0, 53, -18, 77, -38, 90, -50, 106, -64])
private def data1Part15 : Array ℤ := (List.toArray [114, -68, 118, -70, 116, -64, 112, -62, 106, -50, 94, -40, 82, -22, 64, -6])
private def data1Part16 : Array ℤ := (List.toArray [50, 8, 38, 20, 24, 34, 14, 44, 0, 60, -14, 76, -32, 92, -46, 108])
private def data1Part17 : Array ℤ := (List.toArray [-63, 124, -77, 138, -84, 138, -84, 140, -81, 134, -77, 130, -68, 118, -54, 100])
private def data1Part18 : Array ℤ := (List.toArray [-29, 74, -5, 50, 22, 22, 48, -2, 73, -24, 91, -42, 112, -58, 120, -64])
private def data1Part19 : Array ℤ := (List.toArray [129, -70, 130, -70, 133, -70, 130, -70, 135, -74, 136, -74, 137, -74, 134, -68])
private def data1Part20 : Array ℤ := (List.toArray [127, -56, 110, -38, 93, -16, 68, 6, 51, 24, 32, 44, 11, 66, -12, 92])
private def data1Part21 : Array ℤ := (List.toArray [-37, 114, -60, 140, -83, 158, -99, 176, -114, 186, -120, 190, -121, 186, -113, 180])
private def data1Part22 : Array ℤ := (List.toArray [-106, 168, -88, 150, -71, 130, -45, 102, -18, 78, 6, 54, 27, 36, 49, 14])
private def data1Part23 : Array ℤ := (List.toArray [64, 2, 82, -18, 97, -30, 113, -48, 126, -58, 144, -78, 158, -86, 168, -98])
private def data1Part24 : Array ℤ := (List.toArray [178, -106, 188, -116, 196, -122, 202, -124, 198, -116, 188, -102, 172, -86, 154, -62])
private def data1Part25 : Array ℤ := (List.toArray [128, -38, 104, -8, 70, 26, 42, 54, 8, 90, -24, 122, -58, 154, -84, 178])
private def data1Part26 : Array ℤ := (List.toArray [-106, 196, -120, 208, -127, 212, -131, 216, -130, 210, -124, 206, -117, 198, -111, 192])
private def data1Part27 : Array ℤ := (List.toArray [-102, 184, -96, 178, -85, 164, -71, 148, -50, 128, -30, 104, -1, 78, 21, 54])
private def data1Part28 : Array ℤ := (List.toArray [48, 30, 70, 6, 95, -14, 111, -32, 136, -58, 158, -82, 189, -110, 210, -130])
private def data1Part29 : Array ℤ := (List.toArray [233, -148, 246, -164, 267, -180, 276, -184, 279, -184, 272, -170, 255, -150, 230, -120])
private def data1Part30 : Array ℤ := (List.toArray [201, -92, 168, -52, 131, -20, 98, 18, 61, 50, 32, 80, 3, 106, -22, 132])
private def data1Part31 : Array ℤ := (List.toArray [-43, 150, -62, 170, -79, 188, -100, 208, -115, 222, -129, 234, -138, 242, -142, 244])
private def data1Part32 : Array ℤ := (List.toArray [-145, 248, -145, 246, -146, 250, -148, 250, -149, 252, -147, 246, -140, 238, -124, 214])
private def data1Part33 : Array ℤ := (List.toArray [-97, 188, -67, 158, -40, 130, -6, 96, 23, 66, 61, 26, 98, -10, 140, -52])
private def data1Part34 : Array ℤ := (List.toArray [175, -86, 215, -126, 248, -154, 278, -182, 298, -196, 312, -206, 318, -212, 324, -212])
private def data1Part35 : Array ℤ := (List.toArray [318, -202, 308, -190, 294, -176, 280, -158, 260, -140, 244, -118, 216, -90, 190, -60])
private def data1Part36 : Array ℤ := (List.toArray [158, -30, 130, 0, 98, 30, 74, 54, 46, 82, 22, 108, -6, 134, -30, 160])
private def data1Part37 : Array ℤ := (List.toArray [-58, 186, -80, 210, -104, 230, -120, 246, -135, 264, -157, 286, -176, 308, -198, 324])
private def data1Part38 : Array ℤ := (List.toArray [-211, 342, -229, 352, -236, 364, -248, 368, -241, 358, -229, 338, -200, 306, -166, 266])
private def data1Part39 : Array ℤ := (List.toArray [-119, 220, -75, 174, -26, 126, 22, 80, 67, 38, 105, 2, 144, -36, 176, -64])
private def data1Part40 : Array ℤ := (List.toArray [209, -100, 239, -126, 270, -156, 290, -172, 313, -194, 326, -202, 339, -216, 346, -218])
private def data1Part41 : Array ℤ := (List.toArray [351, -224, 352, -220, 349, -216, 338, -200, 325, -188, 314, -176, 301, -162, 286, -146])
private def data1Part42 : Array ℤ := (List.toArray [271, -130, 252, -106, 229, -86, 208, -62, 185, -36, 154, -4, 123, 32, 84, 70])
private def data1Part43 : Array ℤ := (List.toArray [47, 110, 4, 152, -37, 196, -82, 238, -119, 276, -160, 316, -195, 350, -229, 384])
private def data1Part44 : Array ℤ := (List.toArray [-260, 412, -282, 428, -293, 436, -297, 438, -298, 438, -294, 432, -289, 426, -273, 402])
private def data1Part45 : Array ℤ := (List.toArray [-250, 382, -224, 348, -189, 314, -149, 268, -104, 226, -58, 180, -15, 136, 33, 92])
private def data1Part46 : Array ℤ := (List.toArray [70, 54, 114, 14, 145, -14, 177, -44, 202, -70, 232, -96, 255, -122, 285, -146])
private def data1Part47 : Array ℤ := (List.toArray [302, -166, 326, -184, 340, -200, 358, -212, 366, -224, 382, -236, 390, -246, 406, -262])
private def data1Part48 : Array ℤ := (List.toArray [418, -272, 430, -280, 432, -282, 436, -282, 430, -274, 422, -262, 406, -240, 378, -204])
private def data1Part49 : Array ℤ := (List.toArray [336, -156, 288, -108, 234, -48, 178, 4, 122, 64, 68, 114, 16, 166, -30, 208])
private def data1Part50 : Array ℤ := (List.toArray [-74, 256, -118, 294, -156, 336, -196, 372, -230, 406, -262, 434, -287, 460, -311, 478])
private def data1Part51 : Array ℤ := (List.toArray [-322, 486, -328, 490, -325, 484, -321, 482, -316, 476, -310, 468, -297, 452, -279, 430])
private def data1Part52 : Array ℤ := (List.toArray [-250, 396, -214, 360, -175, 320, -137, 284, -98, 246, -66, 218, -37, 190, -11, 166])
private def data1Part53 : Array ℤ := (List.toArray [16, 136, 44, 110, 73, 80, 99, 56, 132, 16, 170, -22, 217, -68, 255, -108])
private def data1Part54 : Array ℤ := (List.toArray [306, -158, 346, -198, 395, -246, 434, -278, 467, -310, 494, -332, 519, -358, 538, -370])
private def data1Part55 : Array ℤ := (List.toArray [551, -384, 560, -386, 561, -386, 558, -380, 551, -370, 536, -352, 517, -328, 488, -296])
private def data1Part56 : Array ℤ := (List.toArray [453, -252, 402, -200, 351, -144, 290, -82, 229, -18, 168, 36, 115, 94, 58, 146])
private def data1Part57 : Array ℤ := (List.toArray [9, 200, -48, 252, -93, 298, -140, 340, -175, 374, -210, 404, -231, 424, -254, 444])
private def data1Part58 : Array ℤ := (List.toArray [-267, 456, -279, 468, -290, 480, -300, 486, -305, 492, -309, 498, -318, 506, -322, 510])
private def data1Part59 : Array ℤ := (List.toArray [-329, 516, -327, 512, -326, 510, -318, 504, -315, 496, -301, 486, -290, 464, -260, 436])
private def data1Part60 : Array ℤ := (List.toArray [-231, 400, -191, 364, -156, 322, -106, 276, -65, 230, -11, 178, 38, 126, 96, 68])
private def data1Part61 : Array ℤ := (List.toArray [151, 10, 215, -52, 272, -106, 328, -162, 379, -210, 429, -260, 474, -302, 522, -346])
private def data1Part62 : Array ℤ := (List.toArray [554, -372, 586, -404, 610, -424, 634, -448, 652, -460, 664, -470, 666, -464, 658, -454])
private def data1Part63 : Array ℤ := (List.toArray [644, -436, 626, -414, 598, -384, 570, -354, 534, -312, 492, -270, 444, -216, 390, -160])
private def data1Part64 : Array ℤ := (List.toArray [330, -98, 272, -42, 214, 16, 164, 60, 120, 104, 82, 140, 46, 174, 18, 200])
private def data1Part65 : Array ℤ := (List.toArray [-10, 230, -38, 256, -64, 286, -96, 316, -126, 350, -160, 386, -202, 432, -246, 476])
private def data1Part66 : Array ℤ := (List.toArray [-287, 514, -325, 552, -358, 580, -386, 610, -413, 634, -435, 654, -450, 664, -458, 674])
private def data1Part67 : Array ℤ := (List.toArray [-465, 676, -465, 676, -462, 668, -452, 658, -435, 638, -415, 614, -382, 576, -344, 536])
private def data1Part68 : Array ℤ := (List.toArray [-297, 486, -247, 436, -190, 374, -130, 318, -67, 246, 3, 182, 72, 108, 142, 42])
private def data1Part69 : Array ℤ := (List.toArray [213, -32, 281, -96, 350, -164, 410, -222, 473, -280, 521, -328, 574, -372, 604, -400])
private def data1Part70 : Array ℤ := (List.toArray [637, -426, 650, -436, 663, -442, 664, -448, 675, -452, 672, -448, 667, -436, 652, -424])
private def data1Part71 : Array ℤ := (List.toArray [643, -410, 628, -402, 625, -396, 618, -392, 615, -384, 604, -372, 589, -350, 562, -322])
private def data1Part72 : Array ℤ := (List.toArray [531, -284, 488, -238, 445, -196, 402, -152, 359, -106, 310, -58, 265, -12, 216, 36])
private def data1Part73 : Array ℤ := (List.toArray [173, 78, 128, 126, 83, 170, 34, 222, -11, 266, -64, 326, -119, 378, -178, 444])
private def data1Part74 : Array ℤ := (List.toArray [-241, 504, -300, 562, -353, 610, -399, 658, -446, 700, -482, 734, -515, 764, -539, 788])
private def data1Part75 : Array ℤ := (List.toArray [-564, 810, -582, 830, -603, 846, -609, 848, -612, 846, -600, 830, -581, 802, -543, 762])
private def data1Part76 : Array ℤ := (List.toArray [-502, 714, -446, 658, -391, 600, -327, 534, -262, 472, -196, 402, -125, 330, -49, 256])
private def data1Part77 : Array ℤ := (List.toArray [20, 188, 92, 118, 155, 58, 217, 0, 268, -50, 322, -100, 363, -136, 403, -176])
private def data1Part78 : Array ℤ := (List.toArray [436, -206, 470, -240, 499, -266, 531, -300, 558, -324, 588, -356, 614, -376, 636, -400])
private def data1Part79 : Array ℤ := (List.toArray [658, -420, 684, -448])
private def data1 : Array (Array (Array ℤ)) := (List.toArray [
  (List.toArray [data1Part0, data1Part1, data1Part2, data1Part3, data1Part4, data1Part5, data1Part6, data1Part7, data1Part8, data1Part9, data1Part10, data1Part11, data1Part12, data1Part13, data1Part14, data1Part15]),
  (List.toArray [data1Part16, data1Part17, data1Part18, data1Part19, data1Part20, data1Part21, data1Part22, data1Part23, data1Part24, data1Part25, data1Part26, data1Part27, data1Part28, data1Part29, data1Part30, data1Part31]),
  (List.toArray [data1Part32, data1Part33, data1Part34, data1Part35, data1Part36, data1Part37, data1Part38, data1Part39, data1Part40, data1Part41, data1Part42, data1Part43, data1Part44, data1Part45, data1Part46, data1Part47]),
  (List.toArray [data1Part48, data1Part49, data1Part50, data1Part51, data1Part52, data1Part53, data1Part54, data1Part55, data1Part56, data1Part57, data1Part58, data1Part59, data1Part60, data1Part61, data1Part62, data1Part63]),
  (List.toArray [data1Part64, data1Part65, data1Part66, data1Part67, data1Part68, data1Part69, data1Part70, data1Part71, data1Part72, data1Part73, data1Part74, data1Part75, data1Part76, data1Part77, data1Part78, data1Part79])
])

private def data2Part0 : Array ℤ := (List.toArray [1, 0, 0, 0, 0, 2, -1, 2, -2, 2, 1, 0, 2, -4, 7, -4])
private def data2Part1 : Array ℤ := (List.toArray [6, -6, 5, 0, 1, 4, -6, 10, -11, 16, -14, 16, -12, 12, -6, 2])
private def data2Part2 : Array ℤ := (List.toArray [7, -8, 16, -20, 28, -26, 30, -30, 33, -24, 23, -16, 11, 4, -9, 22])
private def data2Part3 : Array ℤ := (List.toArray [-30, 44, -46, 56, -58, 62, -54, 58, -48, 40, -26, 22, -2, -10, 28, -36])
private def data2Part4 : Array ℤ := (List.toArray [56, -66, 84, -86, 98, -102, 110, -98, 99, -88, 79, -54, 41, -14, -3, 34])
private def data2Part5 : Array ℤ := (List.toArray [-52, 80, -94, 120, -130, 150, -154, 166, -161, 168, -156, 152, -130, 122, -96, 76])
private def data2Part6 : Array ℤ := (List.toArray [-39, 20, 18, -48, 92, -114, 152, -180, 217, -224, 250, -262, 274, -260, 267, -250])
private def data2Part7 : Array ℤ := (List.toArray [238, -204, 185, -146, 117, -64, 32, 18, -55, 110, -142, 192, -222, 268, -291, 330])
private def data2Part8 : Array ℤ := (List.toArray [-346, 374, -377, 398, -390, 390, -367, 362, -322, 292, -241, 206, -138, 86, -13, -38])
private def data2Part9 : Array ℤ := (List.toArray [114, -172, 247, -290, 356, -402, 459, -480, 522, -540, 569, -558, 567, -552, 548, -504])
private def data2Part10 : Array ℤ := (List.toArray [481, -434, 400, -328, 280, -208, 151, -62, 0, 88, -155, 250, -315, 404, -468, 554])
private def data2Part11 : Array ℤ := (List.toArray [-603, 674, -716, 770, -782, 820, -820, 826, -797, 792, -742, 704, -632, 582, -490, 414])
private def data2Part12 : Array ℤ := (List.toArray [-305, 226, -110, 12, 110, -192, 312, -406, 515, -584, 686, -756, 842, -882, 952, -992])
private def data2Part13 : Array ℤ := (List.toArray [1043, -1044, 1081, -1080, 1087, -1050, 1041, -988, 952, -866, 804, -706, 624, -492, 392, -256])
private def data2Part14 : Array ℤ := (List.toArray [141, 16, -137, 290, -413, 570, -685, 830, -934, 1062, -1148, 1260, -1318, 1398, -1434, 1490])
private def data2Part15 : Array ℤ := (List.toArray [-1490, 1510, -1482, 1478, -1418, 1376, -1288, 1228, -1114, 1020, -882, 778, -626, 498, -328, 202])
private def data2Part16 : Array ℤ := (List.toArray [-32, -112, 292, -422, 594, -736, 910, -1028, 1184, -1308, 1458, -1542, 1664, -1750, 1850, -1882])
private def data2Part17 : Array ℤ := (List.toArray [1951, -1972, 2005, -1968, 1965, -1912, 1869, -1758, 1686, -1558, 1442, -1268, 1130, -936, 768, -544])
private def data2Part18 : Array ℤ := (List.toArray [361, -134, -61, 304, -493, 722, -911, 1134, -1298, 1500, -1648, 1824, -1940, 2088, -2176])
private def data2 : Array (Array (Array ℤ)) := (List.toArray [
  (List.toArray [data2Part0, data2Part1, data2Part2, data2Part3, data2Part4, data2Part5, data2Part6, data2Part7, data2Part8, data2Part9, data2Part10, data2Part11, data2Part12, data2Part13, data2Part14, data2Part15]),
  (List.toArray [data2Part16, data2Part17, data2Part18])
])

private def rows (j n : ℕ) : ℤ :=
  let groups := (List.toArray [(List.toArray [data0, data1, data2])])
  let values := (groups.getD (j/16) (List.toArray [])).getD (j%16) (List.toArray [])
  let block := (values.getD (n/256) (List.toArray [])).getD ((n/16)%16) (List.toArray [])
  block.getD (n%16) 0

private def caps (j : ℕ) : ℕ := ((List.toArray [2267, 1267, 302])).getD j 0

private def baseCheck (n : ℕ) : Bool := decide (rows 0 n = binaryBase n)
private def stepCheck (j n : ℕ) : Bool := decide (rows (j+1) n = rowTransition rows j n)

private theorem verifiedBase_0 : rangeCheck (baseCheck) 0 16 = true := by decide +kernel
private theorem verifiedBase_16 : rangeCheck (baseCheck) 16 16 = true := by decide +kernel
private theorem verifiedBase_32 : rangeCheck (baseCheck) 32 16 = true := by decide +kernel
private theorem verifiedBase_48 : rangeCheck (baseCheck) 48 16 = true := by decide +kernel
private theorem verifiedBase_64 : rangeCheck (baseCheck) 64 16 = true := by decide +kernel
private theorem verifiedBase_80 : rangeCheck (baseCheck) 80 16 = true := by decide +kernel
private theorem verifiedBase_96 : rangeCheck (baseCheck) 96 16 = true := by decide +kernel
private theorem verifiedBase_112 : rangeCheck (baseCheck) 112 16 = true := by decide +kernel
private theorem verifiedBase_128 : rangeCheck (baseCheck) 128 16 = true := by decide +kernel
private theorem verifiedBase_144 : rangeCheck (baseCheck) 144 16 = true := by decide +kernel
private theorem verifiedBase_160 : rangeCheck (baseCheck) 160 16 = true := by decide +kernel
private theorem verifiedBase_176 : rangeCheck (baseCheck) 176 16 = true := by decide +kernel
private theorem verifiedBase_192 : rangeCheck (baseCheck) 192 16 = true := by decide +kernel
private theorem verifiedBase_208 : rangeCheck (baseCheck) 208 16 = true := by decide +kernel
private theorem verifiedBase_224 : rangeCheck (baseCheck) 224 16 = true := by decide +kernel
private theorem verifiedBase_240 : rangeCheck (baseCheck) 240 16 = true := by decide +kernel
private theorem verifiedBase_256 : rangeCheck (baseCheck) 256 16 = true := by decide +kernel
private theorem verifiedBase_272 : rangeCheck (baseCheck) 272 16 = true := by decide +kernel
private theorem verifiedBase_288 : rangeCheck (baseCheck) 288 16 = true := by decide +kernel
private theorem verifiedBase_304 : rangeCheck (baseCheck) 304 16 = true := by decide +kernel
private theorem verifiedBase_320 : rangeCheck (baseCheck) 320 16 = true := by decide +kernel
private theorem verifiedBase_336 : rangeCheck (baseCheck) 336 16 = true := by decide +kernel
private theorem verifiedBase_352 : rangeCheck (baseCheck) 352 16 = true := by decide +kernel
private theorem verifiedBase_368 : rangeCheck (baseCheck) 368 16 = true := by decide +kernel
private theorem verifiedBase_384 : rangeCheck (baseCheck) 384 16 = true := by decide +kernel
private theorem verifiedBase_400 : rangeCheck (baseCheck) 400 16 = true := by decide +kernel
private theorem verifiedBase_416 : rangeCheck (baseCheck) 416 16 = true := by decide +kernel
private theorem verifiedBase_432 : rangeCheck (baseCheck) 432 16 = true := by decide +kernel
private theorem verifiedBase_448 : rangeCheck (baseCheck) 448 16 = true := by decide +kernel
private theorem verifiedBase_464 : rangeCheck (baseCheck) 464 16 = true := by decide +kernel
private theorem verifiedBase_480 : rangeCheck (baseCheck) 480 16 = true := by decide +kernel
private theorem verifiedBase_496 : rangeCheck (baseCheck) 496 16 = true := by decide +kernel
private theorem verifiedBase_512 : rangeCheck (baseCheck) 512 16 = true := by decide +kernel
private theorem verifiedBase_528 : rangeCheck (baseCheck) 528 16 = true := by decide +kernel
private theorem verifiedBase_544 : rangeCheck (baseCheck) 544 16 = true := by decide +kernel
private theorem verifiedBase_560 : rangeCheck (baseCheck) 560 16 = true := by decide +kernel
private theorem verifiedBase_576 : rangeCheck (baseCheck) 576 16 = true := by decide +kernel
private theorem verifiedBase_592 : rangeCheck (baseCheck) 592 16 = true := by decide +kernel
private theorem verifiedBase_608 : rangeCheck (baseCheck) 608 16 = true := by decide +kernel
private theorem verifiedBase_624 : rangeCheck (baseCheck) 624 16 = true := by decide +kernel
private theorem verifiedBase_640 : rangeCheck (baseCheck) 640 16 = true := by decide +kernel
private theorem verifiedBase_656 : rangeCheck (baseCheck) 656 16 = true := by decide +kernel
private theorem verifiedBase_672 : rangeCheck (baseCheck) 672 16 = true := by decide +kernel
private theorem verifiedBase_688 : rangeCheck (baseCheck) 688 16 = true := by decide +kernel
private theorem verifiedBase_704 : rangeCheck (baseCheck) 704 16 = true := by decide +kernel
private theorem verifiedBase_720 : rangeCheck (baseCheck) 720 16 = true := by decide +kernel
private theorem verifiedBase_736 : rangeCheck (baseCheck) 736 16 = true := by decide +kernel
private theorem verifiedBase_752 : rangeCheck (baseCheck) 752 16 = true := by decide +kernel
private theorem verifiedBase_768 : rangeCheck (baseCheck) 768 16 = true := by decide +kernel
private theorem verifiedBase_784 : rangeCheck (baseCheck) 784 16 = true := by decide +kernel
private theorem verifiedBase_800 : rangeCheck (baseCheck) 800 16 = true := by decide +kernel
private theorem verifiedBase_816 : rangeCheck (baseCheck) 816 16 = true := by decide +kernel
private theorem verifiedBase_832 : rangeCheck (baseCheck) 832 16 = true := by decide +kernel
private theorem verifiedBase_848 : rangeCheck (baseCheck) 848 16 = true := by decide +kernel
private theorem verifiedBase_864 : rangeCheck (baseCheck) 864 16 = true := by decide +kernel
private theorem verifiedBase_880 : rangeCheck (baseCheck) 880 16 = true := by decide +kernel
private theorem verifiedBase_896 : rangeCheck (baseCheck) 896 16 = true := by decide +kernel
private theorem verifiedBase_912 : rangeCheck (baseCheck) 912 16 = true := by decide +kernel
private theorem verifiedBase_928 : rangeCheck (baseCheck) 928 16 = true := by decide +kernel
private theorem verifiedBase_944 : rangeCheck (baseCheck) 944 16 = true := by decide +kernel
private theorem verifiedBase_960 : rangeCheck (baseCheck) 960 16 = true := by decide +kernel
private theorem verifiedBase_976 : rangeCheck (baseCheck) 976 16 = true := by decide +kernel
private theorem verifiedBase_992 : rangeCheck (baseCheck) 992 16 = true := by decide +kernel
private theorem verifiedBase_1008 : rangeCheck (baseCheck) 1008 16 = true := by decide +kernel
private theorem verifiedBase_1024 : rangeCheck (baseCheck) 1024 16 = true := by decide +kernel
private theorem verifiedBase_1040 : rangeCheck (baseCheck) 1040 16 = true := by decide +kernel
private theorem verifiedBase_1056 : rangeCheck (baseCheck) 1056 16 = true := by decide +kernel
private theorem verifiedBase_1072 : rangeCheck (baseCheck) 1072 16 = true := by decide +kernel
private theorem verifiedBase_1088 : rangeCheck (baseCheck) 1088 16 = true := by decide +kernel
private theorem verifiedBase_1104 : rangeCheck (baseCheck) 1104 16 = true := by decide +kernel
private theorem verifiedBase_1120 : rangeCheck (baseCheck) 1120 16 = true := by decide +kernel
private theorem verifiedBase_1136 : rangeCheck (baseCheck) 1136 16 = true := by decide +kernel
private theorem verifiedBase_1152 : rangeCheck (baseCheck) 1152 16 = true := by decide +kernel
private theorem verifiedBase_1168 : rangeCheck (baseCheck) 1168 16 = true := by decide +kernel
private theorem verifiedBase_1184 : rangeCheck (baseCheck) 1184 16 = true := by decide +kernel
private theorem verifiedBase_1200 : rangeCheck (baseCheck) 1200 16 = true := by decide +kernel
private theorem verifiedBase_1216 : rangeCheck (baseCheck) 1216 16 = true := by decide +kernel
private theorem verifiedBase_1232 : rangeCheck (baseCheck) 1232 16 = true := by decide +kernel
private theorem verifiedBase_1248 : rangeCheck (baseCheck) 1248 16 = true := by decide +kernel
private theorem verifiedBase_1264 : rangeCheck (baseCheck) 1264 16 = true := by decide +kernel
private theorem verifiedBase_1280 : rangeCheck (baseCheck) 1280 16 = true := by decide +kernel
private theorem verifiedBase_1296 : rangeCheck (baseCheck) 1296 16 = true := by decide +kernel
private theorem verifiedBase_1312 : rangeCheck (baseCheck) 1312 16 = true := by decide +kernel
private theorem verifiedBase_1328 : rangeCheck (baseCheck) 1328 16 = true := by decide +kernel
private theorem verifiedBase_1344 : rangeCheck (baseCheck) 1344 16 = true := by decide +kernel
private theorem verifiedBase_1360 : rangeCheck (baseCheck) 1360 16 = true := by decide +kernel
private theorem verifiedBase_1376 : rangeCheck (baseCheck) 1376 16 = true := by decide +kernel
private theorem verifiedBase_1392 : rangeCheck (baseCheck) 1392 16 = true := by decide +kernel
private theorem verifiedBase_1408 : rangeCheck (baseCheck) 1408 16 = true := by decide +kernel
private theorem verifiedBase_1424 : rangeCheck (baseCheck) 1424 16 = true := by decide +kernel
private theorem verifiedBase_1440 : rangeCheck (baseCheck) 1440 16 = true := by decide +kernel
private theorem verifiedBase_1456 : rangeCheck (baseCheck) 1456 16 = true := by decide +kernel
private theorem verifiedBase_1472 : rangeCheck (baseCheck) 1472 16 = true := by decide +kernel
private theorem verifiedBase_1488 : rangeCheck (baseCheck) 1488 16 = true := by decide +kernel
private theorem verifiedBase_1504 : rangeCheck (baseCheck) 1504 16 = true := by decide +kernel
private theorem verifiedBase_1520 : rangeCheck (baseCheck) 1520 16 = true := by decide +kernel
private theorem verifiedBase_1536 : rangeCheck (baseCheck) 1536 16 = true := by decide +kernel
private theorem verifiedBase_1552 : rangeCheck (baseCheck) 1552 16 = true := by decide +kernel
private theorem verifiedBase_1568 : rangeCheck (baseCheck) 1568 16 = true := by decide +kernel
private theorem verifiedBase_1584 : rangeCheck (baseCheck) 1584 16 = true := by decide +kernel
private theorem verifiedBase_1600 : rangeCheck (baseCheck) 1600 16 = true := by decide +kernel
private theorem verifiedBase_1616 : rangeCheck (baseCheck) 1616 16 = true := by decide +kernel
private theorem verifiedBase_1632 : rangeCheck (baseCheck) 1632 16 = true := by decide +kernel
private theorem verifiedBase_1648 : rangeCheck (baseCheck) 1648 16 = true := by decide +kernel
private theorem verifiedBase_1664 : rangeCheck (baseCheck) 1664 16 = true := by decide +kernel
private theorem verifiedBase_1680 : rangeCheck (baseCheck) 1680 16 = true := by decide +kernel
private theorem verifiedBase_1696 : rangeCheck (baseCheck) 1696 16 = true := by decide +kernel
private theorem verifiedBase_1712 : rangeCheck (baseCheck) 1712 16 = true := by decide +kernel
private theorem verifiedBase_1728 : rangeCheck (baseCheck) 1728 16 = true := by decide +kernel
private theorem verifiedBase_1744 : rangeCheck (baseCheck) 1744 16 = true := by decide +kernel
private theorem verifiedBase_1760 : rangeCheck (baseCheck) 1760 16 = true := by decide +kernel
private theorem verifiedBase_1776 : rangeCheck (baseCheck) 1776 16 = true := by decide +kernel
private theorem verifiedBase_1792 : rangeCheck (baseCheck) 1792 16 = true := by decide +kernel
private theorem verifiedBase_1808 : rangeCheck (baseCheck) 1808 16 = true := by decide +kernel
private theorem verifiedBase_1824 : rangeCheck (baseCheck) 1824 16 = true := by decide +kernel
private theorem verifiedBase_1840 : rangeCheck (baseCheck) 1840 16 = true := by decide +kernel
private theorem verifiedBase_1856 : rangeCheck (baseCheck) 1856 16 = true := by decide +kernel
private theorem verifiedBase_1872 : rangeCheck (baseCheck) 1872 16 = true := by decide +kernel
private theorem verifiedBase_1888 : rangeCheck (baseCheck) 1888 16 = true := by decide +kernel
private theorem verifiedBase_1904 : rangeCheck (baseCheck) 1904 16 = true := by decide +kernel
private theorem verifiedBase_1920 : rangeCheck (baseCheck) 1920 16 = true := by decide +kernel
private theorem verifiedBase_1936 : rangeCheck (baseCheck) 1936 16 = true := by decide +kernel
private theorem verifiedBase_1952 : rangeCheck (baseCheck) 1952 16 = true := by decide +kernel
private theorem verifiedBase_1968 : rangeCheck (baseCheck) 1968 16 = true := by decide +kernel
private theorem verifiedBase_1984 : rangeCheck (baseCheck) 1984 16 = true := by decide +kernel
private theorem verifiedBase_2000 : rangeCheck (baseCheck) 2000 16 = true := by decide +kernel
private theorem verifiedBase_2016 : rangeCheck (baseCheck) 2016 16 = true := by decide +kernel
private theorem verifiedBase_2032 : rangeCheck (baseCheck) 2032 16 = true := by decide +kernel
private theorem verifiedBase_2048 : rangeCheck (baseCheck) 2048 16 = true := by decide +kernel
private theorem verifiedBase_2064 : rangeCheck (baseCheck) 2064 16 = true := by decide +kernel
private theorem verifiedBase_2080 : rangeCheck (baseCheck) 2080 16 = true := by decide +kernel
private theorem verifiedBase_2096 : rangeCheck (baseCheck) 2096 16 = true := by decide +kernel
private theorem verifiedBase_2112 : rangeCheck (baseCheck) 2112 16 = true := by decide +kernel
private theorem verifiedBase_2128 : rangeCheck (baseCheck) 2128 16 = true := by decide +kernel
private theorem verifiedBase_2144 : rangeCheck (baseCheck) 2144 16 = true := by decide +kernel
private theorem verifiedBase_2160 : rangeCheck (baseCheck) 2160 16 = true := by decide +kernel
private theorem verifiedBase_2176 : rangeCheck (baseCheck) 2176 16 = true := by decide +kernel
private theorem verifiedBase_2192 : rangeCheck (baseCheck) 2192 16 = true := by decide +kernel
private theorem verifiedBase_2208 : rangeCheck (baseCheck) 2208 16 = true := by decide +kernel
private theorem verifiedBase_2224 : rangeCheck (baseCheck) 2224 16 = true := by decide +kernel
private theorem verifiedBase_2240 : rangeCheck (baseCheck) 2240 16 = true := by decide +kernel
private theorem verifiedBase_2256 : rangeCheck (baseCheck) 2256 12 = true := by decide +kernel

private theorem verifiedBase (n : ℕ) (_hl : 0 ≤ n) (_hr : n < 2268) :
    (baseCheck) n = true := by
  by_cases h : n < 1136
  ·
    by_cases h : n < 560
    ·
      by_cases h : n < 272
      ·
        by_cases h : n < 128
        ·
          by_cases h : n < 64
          ·
            by_cases h : n < 32
            ·
              by_cases h : n < 16
              ·
                exact rangeCheck_at verifiedBase_0 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_16 (by omega) (by omega)
            ·
              by_cases h : n < 48
              ·
                exact rangeCheck_at verifiedBase_32 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_48 (by omega) (by omega)
          ·
            by_cases h : n < 96
            ·
              by_cases h : n < 80
              ·
                exact rangeCheck_at verifiedBase_64 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_80 (by omega) (by omega)
            ·
              by_cases h : n < 112
              ·
                exact rangeCheck_at verifiedBase_96 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_112 (by omega) (by omega)
        ·
          by_cases h : n < 192
          ·
            by_cases h : n < 160
            ·
              by_cases h : n < 144
              ·
                exact rangeCheck_at verifiedBase_128 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_144 (by omega) (by omega)
            ·
              by_cases h : n < 176
              ·
                exact rangeCheck_at verifiedBase_160 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_176 (by omega) (by omega)
          ·
            by_cases h : n < 224
            ·
              by_cases h : n < 208
              ·
                exact rangeCheck_at verifiedBase_192 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_208 (by omega) (by omega)
            ·
              by_cases h : n < 240
              ·
                exact rangeCheck_at verifiedBase_224 (by omega) (by omega)
              ·
                by_cases h : n < 256
                ·
                  exact rangeCheck_at verifiedBase_240 (by omega) (by omega)
                ·
                  exact rangeCheck_at verifiedBase_256 (by omega) (by omega)
      ·
        by_cases h : n < 416
        ·
          by_cases h : n < 336
          ·
            by_cases h : n < 304
            ·
              by_cases h : n < 288
              ·
                exact rangeCheck_at verifiedBase_272 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_288 (by omega) (by omega)
            ·
              by_cases h : n < 320
              ·
                exact rangeCheck_at verifiedBase_304 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_320 (by omega) (by omega)
          ·
            by_cases h : n < 368
            ·
              by_cases h : n < 352
              ·
                exact rangeCheck_at verifiedBase_336 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_352 (by omega) (by omega)
            ·
              by_cases h : n < 384
              ·
                exact rangeCheck_at verifiedBase_368 (by omega) (by omega)
              ·
                by_cases h : n < 400
                ·
                  exact rangeCheck_at verifiedBase_384 (by omega) (by omega)
                ·
                  exact rangeCheck_at verifiedBase_400 (by omega) (by omega)
        ·
          by_cases h : n < 480
          ·
            by_cases h : n < 448
            ·
              by_cases h : n < 432
              ·
                exact rangeCheck_at verifiedBase_416 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_432 (by omega) (by omega)
            ·
              by_cases h : n < 464
              ·
                exact rangeCheck_at verifiedBase_448 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_464 (by omega) (by omega)
          ·
            by_cases h : n < 512
            ·
              by_cases h : n < 496
              ·
                exact rangeCheck_at verifiedBase_480 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_496 (by omega) (by omega)
            ·
              by_cases h : n < 528
              ·
                exact rangeCheck_at verifiedBase_512 (by omega) (by omega)
              ·
                by_cases h : n < 544
                ·
                  exact rangeCheck_at verifiedBase_528 (by omega) (by omega)
                ·
                  exact rangeCheck_at verifiedBase_544 (by omega) (by omega)
    ·
      by_cases h : n < 848
      ·
        by_cases h : n < 704
        ·
          by_cases h : n < 624
          ·
            by_cases h : n < 592
            ·
              by_cases h : n < 576
              ·
                exact rangeCheck_at verifiedBase_560 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_576 (by omega) (by omega)
            ·
              by_cases h : n < 608
              ·
                exact rangeCheck_at verifiedBase_592 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_608 (by omega) (by omega)
          ·
            by_cases h : n < 656
            ·
              by_cases h : n < 640
              ·
                exact rangeCheck_at verifiedBase_624 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_640 (by omega) (by omega)
            ·
              by_cases h : n < 672
              ·
                exact rangeCheck_at verifiedBase_656 (by omega) (by omega)
              ·
                by_cases h : n < 688
                ·
                  exact rangeCheck_at verifiedBase_672 (by omega) (by omega)
                ·
                  exact rangeCheck_at verifiedBase_688 (by omega) (by omega)
        ·
          by_cases h : n < 768
          ·
            by_cases h : n < 736
            ·
              by_cases h : n < 720
              ·
                exact rangeCheck_at verifiedBase_704 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_720 (by omega) (by omega)
            ·
              by_cases h : n < 752
              ·
                exact rangeCheck_at verifiedBase_736 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_752 (by omega) (by omega)
          ·
            by_cases h : n < 800
            ·
              by_cases h : n < 784
              ·
                exact rangeCheck_at verifiedBase_768 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_784 (by omega) (by omega)
            ·
              by_cases h : n < 816
              ·
                exact rangeCheck_at verifiedBase_800 (by omega) (by omega)
              ·
                by_cases h : n < 832
                ·
                  exact rangeCheck_at verifiedBase_816 (by omega) (by omega)
                ·
                  exact rangeCheck_at verifiedBase_832 (by omega) (by omega)
      ·
        by_cases h : n < 992
        ·
          by_cases h : n < 912
          ·
            by_cases h : n < 880
            ·
              by_cases h : n < 864
              ·
                exact rangeCheck_at verifiedBase_848 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_864 (by omega) (by omega)
            ·
              by_cases h : n < 896
              ·
                exact rangeCheck_at verifiedBase_880 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_896 (by omega) (by omega)
          ·
            by_cases h : n < 944
            ·
              by_cases h : n < 928
              ·
                exact rangeCheck_at verifiedBase_912 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_928 (by omega) (by omega)
            ·
              by_cases h : n < 960
              ·
                exact rangeCheck_at verifiedBase_944 (by omega) (by omega)
              ·
                by_cases h : n < 976
                ·
                  exact rangeCheck_at verifiedBase_960 (by omega) (by omega)
                ·
                  exact rangeCheck_at verifiedBase_976 (by omega) (by omega)
        ·
          by_cases h : n < 1056
          ·
            by_cases h : n < 1024
            ·
              by_cases h : n < 1008
              ·
                exact rangeCheck_at verifiedBase_992 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_1008 (by omega) (by omega)
            ·
              by_cases h : n < 1040
              ·
                exact rangeCheck_at verifiedBase_1024 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_1040 (by omega) (by omega)
          ·
            by_cases h : n < 1088
            ·
              by_cases h : n < 1072
              ·
                exact rangeCheck_at verifiedBase_1056 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_1072 (by omega) (by omega)
            ·
              by_cases h : n < 1104
              ·
                exact rangeCheck_at verifiedBase_1088 (by omega) (by omega)
              ·
                by_cases h : n < 1120
                ·
                  exact rangeCheck_at verifiedBase_1104 (by omega) (by omega)
                ·
                  exact rangeCheck_at verifiedBase_1120 (by omega) (by omega)
  ·
    by_cases h : n < 1696
    ·
      by_cases h : n < 1408
      ·
        by_cases h : n < 1264
        ·
          by_cases h : n < 1200
          ·
            by_cases h : n < 1168
            ·
              by_cases h : n < 1152
              ·
                exact rangeCheck_at verifiedBase_1136 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_1152 (by omega) (by omega)
            ·
              by_cases h : n < 1184
              ·
                exact rangeCheck_at verifiedBase_1168 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_1184 (by omega) (by omega)
          ·
            by_cases h : n < 1232
            ·
              by_cases h : n < 1216
              ·
                exact rangeCheck_at verifiedBase_1200 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_1216 (by omega) (by omega)
            ·
              by_cases h : n < 1248
              ·
                exact rangeCheck_at verifiedBase_1232 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_1248 (by omega) (by omega)
        ·
          by_cases h : n < 1328
          ·
            by_cases h : n < 1296
            ·
              by_cases h : n < 1280
              ·
                exact rangeCheck_at verifiedBase_1264 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_1280 (by omega) (by omega)
            ·
              by_cases h : n < 1312
              ·
                exact rangeCheck_at verifiedBase_1296 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_1312 (by omega) (by omega)
          ·
            by_cases h : n < 1360
            ·
              by_cases h : n < 1344
              ·
                exact rangeCheck_at verifiedBase_1328 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_1344 (by omega) (by omega)
            ·
              by_cases h : n < 1376
              ·
                exact rangeCheck_at verifiedBase_1360 (by omega) (by omega)
              ·
                by_cases h : n < 1392
                ·
                  exact rangeCheck_at verifiedBase_1376 (by omega) (by omega)
                ·
                  exact rangeCheck_at verifiedBase_1392 (by omega) (by omega)
      ·
        by_cases h : n < 1552
        ·
          by_cases h : n < 1472
          ·
            by_cases h : n < 1440
            ·
              by_cases h : n < 1424
              ·
                exact rangeCheck_at verifiedBase_1408 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_1424 (by omega) (by omega)
            ·
              by_cases h : n < 1456
              ·
                exact rangeCheck_at verifiedBase_1440 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_1456 (by omega) (by omega)
          ·
            by_cases h : n < 1504
            ·
              by_cases h : n < 1488
              ·
                exact rangeCheck_at verifiedBase_1472 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_1488 (by omega) (by omega)
            ·
              by_cases h : n < 1520
              ·
                exact rangeCheck_at verifiedBase_1504 (by omega) (by omega)
              ·
                by_cases h : n < 1536
                ·
                  exact rangeCheck_at verifiedBase_1520 (by omega) (by omega)
                ·
                  exact rangeCheck_at verifiedBase_1536 (by omega) (by omega)
        ·
          by_cases h : n < 1616
          ·
            by_cases h : n < 1584
            ·
              by_cases h : n < 1568
              ·
                exact rangeCheck_at verifiedBase_1552 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_1568 (by omega) (by omega)
            ·
              by_cases h : n < 1600
              ·
                exact rangeCheck_at verifiedBase_1584 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_1600 (by omega) (by omega)
          ·
            by_cases h : n < 1648
            ·
              by_cases h : n < 1632
              ·
                exact rangeCheck_at verifiedBase_1616 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_1632 (by omega) (by omega)
            ·
              by_cases h : n < 1664
              ·
                exact rangeCheck_at verifiedBase_1648 (by omega) (by omega)
              ·
                by_cases h : n < 1680
                ·
                  exact rangeCheck_at verifiedBase_1664 (by omega) (by omega)
                ·
                  exact rangeCheck_at verifiedBase_1680 (by omega) (by omega)
    ·
      by_cases h : n < 1984
      ·
        by_cases h : n < 1840
        ·
          by_cases h : n < 1760
          ·
            by_cases h : n < 1728
            ·
              by_cases h : n < 1712
              ·
                exact rangeCheck_at verifiedBase_1696 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_1712 (by omega) (by omega)
            ·
              by_cases h : n < 1744
              ·
                exact rangeCheck_at verifiedBase_1728 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_1744 (by omega) (by omega)
          ·
            by_cases h : n < 1792
            ·
              by_cases h : n < 1776
              ·
                exact rangeCheck_at verifiedBase_1760 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_1776 (by omega) (by omega)
            ·
              by_cases h : n < 1808
              ·
                exact rangeCheck_at verifiedBase_1792 (by omega) (by omega)
              ·
                by_cases h : n < 1824
                ·
                  exact rangeCheck_at verifiedBase_1808 (by omega) (by omega)
                ·
                  exact rangeCheck_at verifiedBase_1824 (by omega) (by omega)
        ·
          by_cases h : n < 1904
          ·
            by_cases h : n < 1872
            ·
              by_cases h : n < 1856
              ·
                exact rangeCheck_at verifiedBase_1840 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_1856 (by omega) (by omega)
            ·
              by_cases h : n < 1888
              ·
                exact rangeCheck_at verifiedBase_1872 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_1888 (by omega) (by omega)
          ·
            by_cases h : n < 1936
            ·
              by_cases h : n < 1920
              ·
                exact rangeCheck_at verifiedBase_1904 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_1920 (by omega) (by omega)
            ·
              by_cases h : n < 1952
              ·
                exact rangeCheck_at verifiedBase_1936 (by omega) (by omega)
              ·
                by_cases h : n < 1968
                ·
                  exact rangeCheck_at verifiedBase_1952 (by omega) (by omega)
                ·
                  exact rangeCheck_at verifiedBase_1968 (by omega) (by omega)
      ·
        by_cases h : n < 2128
        ·
          by_cases h : n < 2048
          ·
            by_cases h : n < 2016
            ·
              by_cases h : n < 2000
              ·
                exact rangeCheck_at verifiedBase_1984 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_2000 (by omega) (by omega)
            ·
              by_cases h : n < 2032
              ·
                exact rangeCheck_at verifiedBase_2016 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_2032 (by omega) (by omega)
          ·
            by_cases h : n < 2080
            ·
              by_cases h : n < 2064
              ·
                exact rangeCheck_at verifiedBase_2048 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_2064 (by omega) (by omega)
            ·
              by_cases h : n < 2096
              ·
                exact rangeCheck_at verifiedBase_2080 (by omega) (by omega)
              ·
                by_cases h : n < 2112
                ·
                  exact rangeCheck_at verifiedBase_2096 (by omega) (by omega)
                ·
                  exact rangeCheck_at verifiedBase_2112 (by omega) (by omega)
        ·
          by_cases h : n < 2192
          ·
            by_cases h : n < 2160
            ·
              by_cases h : n < 2144
              ·
                exact rangeCheck_at verifiedBase_2128 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_2144 (by omega) (by omega)
            ·
              by_cases h : n < 2176
              ·
                exact rangeCheck_at verifiedBase_2160 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_2176 (by omega) (by omega)
          ·
            by_cases h : n < 2224
            ·
              by_cases h : n < 2208
              ·
                exact rangeCheck_at verifiedBase_2192 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedBase_2208 (by omega) (by omega)
            ·
              by_cases h : n < 2240
              ·
                exact rangeCheck_at verifiedBase_2224 (by omega) (by omega)
              ·
                by_cases h : n < 2256
                ·
                  exact rangeCheck_at verifiedBase_2240 (by omega) (by omega)
                ·
                  exact rangeCheck_at verifiedBase_2256 (by omega) (by omega)

private theorem verifiedStep0_0 : rangeCheck (stepCheck 0) 0 16 = true := by decide +kernel
private theorem verifiedStep0_16 : rangeCheck (stepCheck 0) 16 16 = true := by decide +kernel
private theorem verifiedStep0_32 : rangeCheck (stepCheck 0) 32 16 = true := by decide +kernel
private theorem verifiedStep0_48 : rangeCheck (stepCheck 0) 48 16 = true := by decide +kernel
private theorem verifiedStep0_64 : rangeCheck (stepCheck 0) 64 16 = true := by decide +kernel
private theorem verifiedStep0_80 : rangeCheck (stepCheck 0) 80 16 = true := by decide +kernel
private theorem verifiedStep0_96 : rangeCheck (stepCheck 0) 96 16 = true := by decide +kernel
private theorem verifiedStep0_112 : rangeCheck (stepCheck 0) 112 16 = true := by decide +kernel
private theorem verifiedStep0_128 : rangeCheck (stepCheck 0) 128 16 = true := by decide +kernel
private theorem verifiedStep0_144 : rangeCheck (stepCheck 0) 144 16 = true := by decide +kernel
private theorem verifiedStep0_160 : rangeCheck (stepCheck 0) 160 16 = true := by decide +kernel
private theorem verifiedStep0_176 : rangeCheck (stepCheck 0) 176 16 = true := by decide +kernel
private theorem verifiedStep0_192 : rangeCheck (stepCheck 0) 192 16 = true := by decide +kernel
private theorem verifiedStep0_208 : rangeCheck (stepCheck 0) 208 16 = true := by decide +kernel
private theorem verifiedStep0_224 : rangeCheck (stepCheck 0) 224 16 = true := by decide +kernel
private theorem verifiedStep0_240 : rangeCheck (stepCheck 0) 240 16 = true := by decide +kernel
private theorem verifiedStep0_256 : rangeCheck (stepCheck 0) 256 16 = true := by decide +kernel
private theorem verifiedStep0_272 : rangeCheck (stepCheck 0) 272 16 = true := by decide +kernel
private theorem verifiedStep0_288 : rangeCheck (stepCheck 0) 288 16 = true := by decide +kernel
private theorem verifiedStep0_304 : rangeCheck (stepCheck 0) 304 16 = true := by decide +kernel
private theorem verifiedStep0_320 : rangeCheck (stepCheck 0) 320 16 = true := by decide +kernel
private theorem verifiedStep0_336 : rangeCheck (stepCheck 0) 336 16 = true := by decide +kernel
private theorem verifiedStep0_352 : rangeCheck (stepCheck 0) 352 16 = true := by decide +kernel
private theorem verifiedStep0_368 : rangeCheck (stepCheck 0) 368 16 = true := by decide +kernel
private theorem verifiedStep0_384 : rangeCheck (stepCheck 0) 384 16 = true := by decide +kernel
private theorem verifiedStep0_400 : rangeCheck (stepCheck 0) 400 16 = true := by decide +kernel
private theorem verifiedStep0_416 : rangeCheck (stepCheck 0) 416 16 = true := by decide +kernel
private theorem verifiedStep0_432 : rangeCheck (stepCheck 0) 432 16 = true := by decide +kernel
private theorem verifiedStep0_448 : rangeCheck (stepCheck 0) 448 16 = true := by decide +kernel
private theorem verifiedStep0_464 : rangeCheck (stepCheck 0) 464 16 = true := by decide +kernel
private theorem verifiedStep0_480 : rangeCheck (stepCheck 0) 480 16 = true := by decide +kernel
private theorem verifiedStep0_496 : rangeCheck (stepCheck 0) 496 16 = true := by decide +kernel
private theorem verifiedStep0_512 : rangeCheck (stepCheck 0) 512 16 = true := by decide +kernel
private theorem verifiedStep0_528 : rangeCheck (stepCheck 0) 528 16 = true := by decide +kernel
private theorem verifiedStep0_544 : rangeCheck (stepCheck 0) 544 16 = true := by decide +kernel
private theorem verifiedStep0_560 : rangeCheck (stepCheck 0) 560 16 = true := by decide +kernel
private theorem verifiedStep0_576 : rangeCheck (stepCheck 0) 576 16 = true := by decide +kernel
private theorem verifiedStep0_592 : rangeCheck (stepCheck 0) 592 16 = true := by decide +kernel
private theorem verifiedStep0_608 : rangeCheck (stepCheck 0) 608 16 = true := by decide +kernel
private theorem verifiedStep0_624 : rangeCheck (stepCheck 0) 624 16 = true := by decide +kernel
private theorem verifiedStep0_640 : rangeCheck (stepCheck 0) 640 16 = true := by decide +kernel
private theorem verifiedStep0_656 : rangeCheck (stepCheck 0) 656 16 = true := by decide +kernel
private theorem verifiedStep0_672 : rangeCheck (stepCheck 0) 672 16 = true := by decide +kernel
private theorem verifiedStep0_688 : rangeCheck (stepCheck 0) 688 16 = true := by decide +kernel
private theorem verifiedStep0_704 : rangeCheck (stepCheck 0) 704 16 = true := by decide +kernel
private theorem verifiedStep0_720 : rangeCheck (stepCheck 0) 720 16 = true := by decide +kernel
private theorem verifiedStep0_736 : rangeCheck (stepCheck 0) 736 16 = true := by decide +kernel
private theorem verifiedStep0_752 : rangeCheck (stepCheck 0) 752 16 = true := by decide +kernel
private theorem verifiedStep0_768 : rangeCheck (stepCheck 0) 768 16 = true := by decide +kernel
private theorem verifiedStep0_784 : rangeCheck (stepCheck 0) 784 16 = true := by decide +kernel
private theorem verifiedStep0_800 : rangeCheck (stepCheck 0) 800 16 = true := by decide +kernel
private theorem verifiedStep0_816 : rangeCheck (stepCheck 0) 816 16 = true := by decide +kernel
private theorem verifiedStep0_832 : rangeCheck (stepCheck 0) 832 16 = true := by decide +kernel
private theorem verifiedStep0_848 : rangeCheck (stepCheck 0) 848 16 = true := by decide +kernel
private theorem verifiedStep0_864 : rangeCheck (stepCheck 0) 864 16 = true := by decide +kernel
private theorem verifiedStep0_880 : rangeCheck (stepCheck 0) 880 16 = true := by decide +kernel
private theorem verifiedStep0_896 : rangeCheck (stepCheck 0) 896 16 = true := by decide +kernel
private theorem verifiedStep0_912 : rangeCheck (stepCheck 0) 912 16 = true := by decide +kernel
private theorem verifiedStep0_928 : rangeCheck (stepCheck 0) 928 16 = true := by decide +kernel
private theorem verifiedStep0_944 : rangeCheck (stepCheck 0) 944 16 = true := by decide +kernel
private theorem verifiedStep0_960 : rangeCheck (stepCheck 0) 960 16 = true := by decide +kernel
private theorem verifiedStep0_976 : rangeCheck (stepCheck 0) 976 16 = true := by decide +kernel
private theorem verifiedStep0_992 : rangeCheck (stepCheck 0) 992 16 = true := by decide +kernel
private theorem verifiedStep0_1008 : rangeCheck (stepCheck 0) 1008 16 = true := by decide +kernel
private theorem verifiedStep0_1024 : rangeCheck (stepCheck 0) 1024 16 = true := by decide +kernel
private theorem verifiedStep0_1040 : rangeCheck (stepCheck 0) 1040 16 = true := by decide +kernel
private theorem verifiedStep0_1056 : rangeCheck (stepCheck 0) 1056 16 = true := by decide +kernel
private theorem verifiedStep0_1072 : rangeCheck (stepCheck 0) 1072 16 = true := by decide +kernel
private theorem verifiedStep0_1088 : rangeCheck (stepCheck 0) 1088 16 = true := by decide +kernel
private theorem verifiedStep0_1104 : rangeCheck (stepCheck 0) 1104 16 = true := by decide +kernel
private theorem verifiedStep0_1120 : rangeCheck (stepCheck 0) 1120 16 = true := by decide +kernel
private theorem verifiedStep0_1136 : rangeCheck (stepCheck 0) 1136 16 = true := by decide +kernel
private theorem verifiedStep0_1152 : rangeCheck (stepCheck 0) 1152 16 = true := by decide +kernel
private theorem verifiedStep0_1168 : rangeCheck (stepCheck 0) 1168 16 = true := by decide +kernel
private theorem verifiedStep0_1184 : rangeCheck (stepCheck 0) 1184 16 = true := by decide +kernel
private theorem verifiedStep0_1200 : rangeCheck (stepCheck 0) 1200 16 = true := by decide +kernel
private theorem verifiedStep0_1216 : rangeCheck (stepCheck 0) 1216 16 = true := by decide +kernel
private theorem verifiedStep0_1232 : rangeCheck (stepCheck 0) 1232 16 = true := by decide +kernel
private theorem verifiedStep0_1248 : rangeCheck (stepCheck 0) 1248 16 = true := by decide +kernel
private theorem verifiedStep0_1264 : rangeCheck (stepCheck 0) 1264 4 = true := by decide +kernel

private theorem verifiedStep0 (n : ℕ) (_hl : 0 ≤ n) (_hr : n < 1268) :
    (stepCheck 0) n = true := by
  by_cases h : n < 640
  ·
    by_cases h : n < 320
    ·
      by_cases h : n < 160
      ·
        by_cases h : n < 80
        ·
          by_cases h : n < 32
          ·
            by_cases h : n < 16
            ·
              exact rangeCheck_at verifiedStep0_0 (by omega) (by omega)
            ·
              exact rangeCheck_at verifiedStep0_16 (by omega) (by omega)
          ·
            by_cases h : n < 48
            ·
              exact rangeCheck_at verifiedStep0_32 (by omega) (by omega)
            ·
              by_cases h : n < 64
              ·
                exact rangeCheck_at verifiedStep0_48 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedStep0_64 (by omega) (by omega)
        ·
          by_cases h : n < 112
          ·
            by_cases h : n < 96
            ·
              exact rangeCheck_at verifiedStep0_80 (by omega) (by omega)
            ·
              exact rangeCheck_at verifiedStep0_96 (by omega) (by omega)
          ·
            by_cases h : n < 128
            ·
              exact rangeCheck_at verifiedStep0_112 (by omega) (by omega)
            ·
              by_cases h : n < 144
              ·
                exact rangeCheck_at verifiedStep0_128 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedStep0_144 (by omega) (by omega)
      ·
        by_cases h : n < 240
        ·
          by_cases h : n < 192
          ·
            by_cases h : n < 176
            ·
              exact rangeCheck_at verifiedStep0_160 (by omega) (by omega)
            ·
              exact rangeCheck_at verifiedStep0_176 (by omega) (by omega)
          ·
            by_cases h : n < 208
            ·
              exact rangeCheck_at verifiedStep0_192 (by omega) (by omega)
            ·
              by_cases h : n < 224
              ·
                exact rangeCheck_at verifiedStep0_208 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedStep0_224 (by omega) (by omega)
        ·
          by_cases h : n < 272
          ·
            by_cases h : n < 256
            ·
              exact rangeCheck_at verifiedStep0_240 (by omega) (by omega)
            ·
              exact rangeCheck_at verifiedStep0_256 (by omega) (by omega)
          ·
            by_cases h : n < 288
            ·
              exact rangeCheck_at verifiedStep0_272 (by omega) (by omega)
            ·
              by_cases h : n < 304
              ·
                exact rangeCheck_at verifiedStep0_288 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedStep0_304 (by omega) (by omega)
    ·
      by_cases h : n < 480
      ·
        by_cases h : n < 400
        ·
          by_cases h : n < 352
          ·
            by_cases h : n < 336
            ·
              exact rangeCheck_at verifiedStep0_320 (by omega) (by omega)
            ·
              exact rangeCheck_at verifiedStep0_336 (by omega) (by omega)
          ·
            by_cases h : n < 368
            ·
              exact rangeCheck_at verifiedStep0_352 (by omega) (by omega)
            ·
              by_cases h : n < 384
              ·
                exact rangeCheck_at verifiedStep0_368 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedStep0_384 (by omega) (by omega)
        ·
          by_cases h : n < 432
          ·
            by_cases h : n < 416
            ·
              exact rangeCheck_at verifiedStep0_400 (by omega) (by omega)
            ·
              exact rangeCheck_at verifiedStep0_416 (by omega) (by omega)
          ·
            by_cases h : n < 448
            ·
              exact rangeCheck_at verifiedStep0_432 (by omega) (by omega)
            ·
              by_cases h : n < 464
              ·
                exact rangeCheck_at verifiedStep0_448 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedStep0_464 (by omega) (by omega)
      ·
        by_cases h : n < 560
        ·
          by_cases h : n < 512
          ·
            by_cases h : n < 496
            ·
              exact rangeCheck_at verifiedStep0_480 (by omega) (by omega)
            ·
              exact rangeCheck_at verifiedStep0_496 (by omega) (by omega)
          ·
            by_cases h : n < 528
            ·
              exact rangeCheck_at verifiedStep0_512 (by omega) (by omega)
            ·
              by_cases h : n < 544
              ·
                exact rangeCheck_at verifiedStep0_528 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedStep0_544 (by omega) (by omega)
        ·
          by_cases h : n < 592
          ·
            by_cases h : n < 576
            ·
              exact rangeCheck_at verifiedStep0_560 (by omega) (by omega)
            ·
              exact rangeCheck_at verifiedStep0_576 (by omega) (by omega)
          ·
            by_cases h : n < 608
            ·
              exact rangeCheck_at verifiedStep0_592 (by omega) (by omega)
            ·
              by_cases h : n < 624
              ·
                exact rangeCheck_at verifiedStep0_608 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedStep0_624 (by omega) (by omega)
  ·
    by_cases h : n < 960
    ·
      by_cases h : n < 800
      ·
        by_cases h : n < 720
        ·
          by_cases h : n < 672
          ·
            by_cases h : n < 656
            ·
              exact rangeCheck_at verifiedStep0_640 (by omega) (by omega)
            ·
              exact rangeCheck_at verifiedStep0_656 (by omega) (by omega)
          ·
            by_cases h : n < 688
            ·
              exact rangeCheck_at verifiedStep0_672 (by omega) (by omega)
            ·
              by_cases h : n < 704
              ·
                exact rangeCheck_at verifiedStep0_688 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedStep0_704 (by omega) (by omega)
        ·
          by_cases h : n < 752
          ·
            by_cases h : n < 736
            ·
              exact rangeCheck_at verifiedStep0_720 (by omega) (by omega)
            ·
              exact rangeCheck_at verifiedStep0_736 (by omega) (by omega)
          ·
            by_cases h : n < 768
            ·
              exact rangeCheck_at verifiedStep0_752 (by omega) (by omega)
            ·
              by_cases h : n < 784
              ·
                exact rangeCheck_at verifiedStep0_768 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedStep0_784 (by omega) (by omega)
      ·
        by_cases h : n < 880
        ·
          by_cases h : n < 832
          ·
            by_cases h : n < 816
            ·
              exact rangeCheck_at verifiedStep0_800 (by omega) (by omega)
            ·
              exact rangeCheck_at verifiedStep0_816 (by omega) (by omega)
          ·
            by_cases h : n < 848
            ·
              exact rangeCheck_at verifiedStep0_832 (by omega) (by omega)
            ·
              by_cases h : n < 864
              ·
                exact rangeCheck_at verifiedStep0_848 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedStep0_864 (by omega) (by omega)
        ·
          by_cases h : n < 912
          ·
            by_cases h : n < 896
            ·
              exact rangeCheck_at verifiedStep0_880 (by omega) (by omega)
            ·
              exact rangeCheck_at verifiedStep0_896 (by omega) (by omega)
          ·
            by_cases h : n < 928
            ·
              exact rangeCheck_at verifiedStep0_912 (by omega) (by omega)
            ·
              by_cases h : n < 944
              ·
                exact rangeCheck_at verifiedStep0_928 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedStep0_944 (by omega) (by omega)
    ·
      by_cases h : n < 1120
      ·
        by_cases h : n < 1040
        ·
          by_cases h : n < 992
          ·
            by_cases h : n < 976
            ·
              exact rangeCheck_at verifiedStep0_960 (by omega) (by omega)
            ·
              exact rangeCheck_at verifiedStep0_976 (by omega) (by omega)
          ·
            by_cases h : n < 1008
            ·
              exact rangeCheck_at verifiedStep0_992 (by omega) (by omega)
            ·
              by_cases h : n < 1024
              ·
                exact rangeCheck_at verifiedStep0_1008 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedStep0_1024 (by omega) (by omega)
        ·
          by_cases h : n < 1072
          ·
            by_cases h : n < 1056
            ·
              exact rangeCheck_at verifiedStep0_1040 (by omega) (by omega)
            ·
              exact rangeCheck_at verifiedStep0_1056 (by omega) (by omega)
          ·
            by_cases h : n < 1088
            ·
              exact rangeCheck_at verifiedStep0_1072 (by omega) (by omega)
            ·
              by_cases h : n < 1104
              ·
                exact rangeCheck_at verifiedStep0_1088 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedStep0_1104 (by omega) (by omega)
      ·
        by_cases h : n < 1200
        ·
          by_cases h : n < 1152
          ·
            by_cases h : n < 1136
            ·
              exact rangeCheck_at verifiedStep0_1120 (by omega) (by omega)
            ·
              exact rangeCheck_at verifiedStep0_1136 (by omega) (by omega)
          ·
            by_cases h : n < 1168
            ·
              exact rangeCheck_at verifiedStep0_1152 (by omega) (by omega)
            ·
              by_cases h : n < 1184
              ·
                exact rangeCheck_at verifiedStep0_1168 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedStep0_1184 (by omega) (by omega)
        ·
          by_cases h : n < 1232
          ·
            by_cases h : n < 1216
            ·
              exact rangeCheck_at verifiedStep0_1200 (by omega) (by omega)
            ·
              exact rangeCheck_at verifiedStep0_1216 (by omega) (by omega)
          ·
            by_cases h : n < 1248
            ·
              exact rangeCheck_at verifiedStep0_1232 (by omega) (by omega)
            ·
              by_cases h : n < 1264
              ·
                exact rangeCheck_at verifiedStep0_1248 (by omega) (by omega)
              ·
                exact rangeCheck_at verifiedStep0_1264 (by omega) (by omega)

private theorem verifiedStep1_0 : rangeCheck (stepCheck 1) 0 16 = true := by decide +kernel
private theorem verifiedStep1_16 : rangeCheck (stepCheck 1) 16 16 = true := by decide +kernel
private theorem verifiedStep1_32 : rangeCheck (stepCheck 1) 32 16 = true := by decide +kernel
private theorem verifiedStep1_48 : rangeCheck (stepCheck 1) 48 16 = true := by decide +kernel
private theorem verifiedStep1_64 : rangeCheck (stepCheck 1) 64 16 = true := by decide +kernel
private theorem verifiedStep1_80 : rangeCheck (stepCheck 1) 80 16 = true := by decide +kernel
private theorem verifiedStep1_96 : rangeCheck (stepCheck 1) 96 16 = true := by decide +kernel
private theorem verifiedStep1_112 : rangeCheck (stepCheck 1) 112 16 = true := by decide +kernel
private theorem verifiedStep1_128 : rangeCheck (stepCheck 1) 128 16 = true := by decide +kernel
private theorem verifiedStep1_144 : rangeCheck (stepCheck 1) 144 16 = true := by decide +kernel
private theorem verifiedStep1_160 : rangeCheck (stepCheck 1) 160 16 = true := by decide +kernel
private theorem verifiedStep1_176 : rangeCheck (stepCheck 1) 176 16 = true := by decide +kernel
private theorem verifiedStep1_192 : rangeCheck (stepCheck 1) 192 16 = true := by decide +kernel
private theorem verifiedStep1_208 : rangeCheck (stepCheck 1) 208 16 = true := by decide +kernel
private theorem verifiedStep1_224 : rangeCheck (stepCheck 1) 224 16 = true := by decide +kernel
private theorem verifiedStep1_240 : rangeCheck (stepCheck 1) 240 16 = true := by decide +kernel
private theorem verifiedStep1_256 : rangeCheck (stepCheck 1) 256 16 = true := by decide +kernel
private theorem verifiedStep1_272 : rangeCheck (stepCheck 1) 272 16 = true := by decide +kernel
private theorem verifiedStep1_288 : rangeCheck (stepCheck 1) 288 15 = true := by decide +kernel

private theorem verifiedStep1 (n : ℕ) (_hl : 0 ≤ n) (_hr : n < 303) :
    (stepCheck 1) n = true := by
  by_cases h : n < 144
  ·
    by_cases h : n < 64
    ·
      by_cases h : n < 32
      ·
        by_cases h : n < 16
        ·
          exact rangeCheck_at verifiedStep1_0 (by omega) (by omega)
        ·
          exact rangeCheck_at verifiedStep1_16 (by omega) (by omega)
      ·
        by_cases h : n < 48
        ·
          exact rangeCheck_at verifiedStep1_32 (by omega) (by omega)
        ·
          exact rangeCheck_at verifiedStep1_48 (by omega) (by omega)
    ·
      by_cases h : n < 96
      ·
        by_cases h : n < 80
        ·
          exact rangeCheck_at verifiedStep1_64 (by omega) (by omega)
        ·
          exact rangeCheck_at verifiedStep1_80 (by omega) (by omega)
      ·
        by_cases h : n < 112
        ·
          exact rangeCheck_at verifiedStep1_96 (by omega) (by omega)
        ·
          by_cases h : n < 128
          ·
            exact rangeCheck_at verifiedStep1_112 (by omega) (by omega)
          ·
            exact rangeCheck_at verifiedStep1_128 (by omega) (by omega)
  ·
    by_cases h : n < 224
    ·
      by_cases h : n < 176
      ·
        by_cases h : n < 160
        ·
          exact rangeCheck_at verifiedStep1_144 (by omega) (by omega)
        ·
          exact rangeCheck_at verifiedStep1_160 (by omega) (by omega)
      ·
        by_cases h : n < 192
        ·
          exact rangeCheck_at verifiedStep1_176 (by omega) (by omega)
        ·
          by_cases h : n < 208
          ·
            exact rangeCheck_at verifiedStep1_192 (by omega) (by omega)
          ·
            exact rangeCheck_at verifiedStep1_208 (by omega) (by omega)
    ·
      by_cases h : n < 256
      ·
        by_cases h : n < 240
        ·
          exact rangeCheck_at verifiedStep1_224 (by omega) (by omega)
        ·
          exact rangeCheck_at verifiedStep1_240 (by omega) (by omega)
      ·
        by_cases h : n < 272
        ·
          exact rangeCheck_at verifiedStep1_256 (by omega) (by omega)
        ·
          by_cases h : n < 288
          ·
            exact rangeCheck_at verifiedStep1_272 (by omega) (by omega)
          ·
            exact rangeCheck_at verifiedStep1_288 (by omega) (by omega)

private def capCheck (j : ℕ) : Bool := decide (caps (j+1) ≤ caps j)

private theorem verifiedCaps_0 : rangeCheck (capCheck) 0 2 = true := by decide +kernel

private theorem verifiedCaps (n : ℕ) (_hl : 0 ≤ n) (_hr : n < 2) :
    (capCheck) n = true := by
  exact rangeCheck_at verifiedCaps_0 (by omega) (by omega)

private theorem caps_mono (j : ℕ) (hj : j < 2) : caps (j+1) ≤ caps j :=
  of_decide_eq_true (verifiedCaps j (Nat.zero_le _) hj)

private theorem verifiedSteps (j : ℕ) (hj : j < 2) (n : ℕ) (hn : n ≤ caps (j+1)) :
    stepCheck j n = true := by
  by_cases h : j < 1
  ·
    have he : j = 0 := (by omega); subst j; exact verifiedStep0 n (Nat.zero_le _) (by change n ≤ 1267 at hn; omega)
  ·
    have he : j = 1 := (by omega); subst j; exact verifiedStep1 n (Nat.zero_le _) (by change n ≤ 302 at hn; omega)

private theorem rows_eq (j : ℕ) (hj : j ≤ 2) (n : ℕ) (hn : n ≤ caps j) :
    rows j n = coeff n (row j) :=
  coefficientTable_eq rows caps 2
    (fun n hn => of_decide_eq_true (verifiedBase n (Nat.zero_le _) (by change n ≤ 2267 at hn; omega)))
    caps_mono (fun j hj n hn => of_decide_eq_true (verifiedSteps j hj n hn)) j hj n hn

private def degree (m : ℕ) : ℕ :=
  let index := m-201
  ((List.toArray [(List.toArray [1160, 1165, 1197, 1200, 1205, 1210, 1215, 1218, 1223, 1228, 1233, 1238, 1243, 1248, 1253, 1258]), (List.toArray [1261, 1266, 1271, 1276, 1283, 1288, 1295, 1323, 1328, 1333, 1338, 1343, 1348, 1353, 1358, 1363]), (List.toArray [1368, 1373, 1380, 1385, 1390, 1395, 1402, 1407, 1435, 1440, 1445, 1450, 1457, 1462, 1467, 1472]), (List.toArray [1477, 1484, 1489, 1494, 1499, 1506, 1511, 1516, 1521, 1472, 1477, 1480, 1485, 1490, 1493, 1498]), (List.toArray [1503, 1508, 1513, 1518, 1523, 1528, 1535, 1567, 1570, 1575, 1580, 1585, 1590, 1595, 1600, 1605]), (List.toArray [1610, 1615, 1620, 1625, 1630, 1635, 1640, 1645, 1650, 1657, 1687, 1692, 1697, 1702, 1707, 1712]), (List.toArray [1717, 1722, 1727, 1732, 1737, 1744, 1749, 1754, 1759, 1764, 1771, 1776, 1781, 1786, 1793, 1798]), (List.toArray [1828, 1833, 1838, 1843, 1767, 1772, 1860, 1865, 1870, 1877, 1882, 1887, 1892, 1843, 1846, 1849]), (List.toArray [1854, 1859, 1862, 1867, 1872, 1877, 1880, 1885, 1890, 1895, 1900, 1905, 1910, 1915, 1922, 1927]), (List.toArray [1959, 1964, 1969, 1974, 1979, 1984, 1989, 1994, 1999, 2004, 2009, 2014, 2019, 2024, 2029, 2034]), (List.toArray [2039, 2044, 2049, 2054, 2061, 2066, 2073, 2103, 2108, 2113, 2118, 2123, 2128, 2133, 2138, 2145]), (List.toArray [2150, 2155, 2160, 2165, 2172, 2177, 2182, 2189, 2194, 2199, 2204, 2209, 2158, 2161, 2166, 2169]), (List.toArray [2174, 2179, 2182, 2187, 2192, 2197, 2202, 2207, 2212, 2219, 2253, 2258, 2263, 2268, 2271, 2276]), (List.toArray [2281, 2286, 2291, 2296, 2299, 2304, 2309, 2314, 2319, 2324, 2329, 2334, 2339, 2344, 2349, 2354]), (List.toArray [2359, 2366, 2371, 2378, 2410, 2415, 2420, 2425, 2430, 2435, 2440, 2445, 2450, 2455, 2460, 2465]), (List.toArray [2470, 2475, 2480, 2487, 2492, 2497, 2502, 2509, 2514, 2519, 2526, 2531, 2538, 2566, 2571, 2576]), (List.toArray [2581, 2586, 2591, 2596, 2601, 2606, 2613, 2618, 2623, 2630, 2635, 2640, 2645, 2652, 2597, 2600]), (List.toArray [2603, 2608, 2613, 2618, 2621, 2626, 2631, 2636, 2641, 2646, 2649, 2654, 2659, 2664, 2669, 2674]), (List.toArray [2679, 2686, 2691, 2698, 2732, 2737, 2742, 2747, 2752, 2757, 2762, 2767])]).getD (index/16) (List.toArray [])).getD (index%16) 0

private def checkWitness (m : ℕ) : Bool :=
  let n := degree m
  decide (∀ j : Fin (activeRows m n), (j:ℕ) ≤ 2 ∧ n-m*(2*(j:ℕ)+1) ≤ caps j) &&
    decide (checkedCoefficient rows m n < 0)

private theorem witnessChecks_201 : rangeCheck (checkWitness) 201 8 = true := by decide +kernel
private theorem witnessChecks_209 : rangeCheck (checkWitness) 209 8 = true := by decide +kernel
private theorem witnessChecks_217 : rangeCheck (checkWitness) 217 8 = true := by decide +kernel
private theorem witnessChecks_225 : rangeCheck (checkWitness) 225 8 = true := by decide +kernel
private theorem witnessChecks_233 : rangeCheck (checkWitness) 233 8 = true := by decide +kernel
private theorem witnessChecks_241 : rangeCheck (checkWitness) 241 8 = true := by decide +kernel
private theorem witnessChecks_249 : rangeCheck (checkWitness) 249 8 = true := by decide +kernel
private theorem witnessChecks_257 : rangeCheck (checkWitness) 257 8 = true := by decide +kernel
private theorem witnessChecks_265 : rangeCheck (checkWitness) 265 8 = true := by decide +kernel
private theorem witnessChecks_273 : rangeCheck (checkWitness) 273 8 = true := by decide +kernel
private theorem witnessChecks_281 : rangeCheck (checkWitness) 281 8 = true := by decide +kernel
private theorem witnessChecks_289 : rangeCheck (checkWitness) 289 8 = true := by decide +kernel
private theorem witnessChecks_297 : rangeCheck (checkWitness) 297 8 = true := by decide +kernel
private theorem witnessChecks_305 : rangeCheck (checkWitness) 305 8 = true := by decide +kernel
private theorem witnessChecks_313 : rangeCheck (checkWitness) 313 8 = true := by decide +kernel
private theorem witnessChecks_321 : rangeCheck (checkWitness) 321 8 = true := by decide +kernel
private theorem witnessChecks_329 : rangeCheck (checkWitness) 329 8 = true := by decide +kernel
private theorem witnessChecks_337 : rangeCheck (checkWitness) 337 8 = true := by decide +kernel
private theorem witnessChecks_345 : rangeCheck (checkWitness) 345 8 = true := by decide +kernel
private theorem witnessChecks_353 : rangeCheck (checkWitness) 353 8 = true := by decide +kernel
private theorem witnessChecks_361 : rangeCheck (checkWitness) 361 8 = true := by decide +kernel
private theorem witnessChecks_369 : rangeCheck (checkWitness) 369 8 = true := by decide +kernel
private theorem witnessChecks_377 : rangeCheck (checkWitness) 377 8 = true := by decide +kernel
private theorem witnessChecks_385 : rangeCheck (checkWitness) 385 8 = true := by decide +kernel
private theorem witnessChecks_393 : rangeCheck (checkWitness) 393 8 = true := by decide +kernel
private theorem witnessChecks_401 : rangeCheck (checkWitness) 401 8 = true := by decide +kernel
private theorem witnessChecks_409 : rangeCheck (checkWitness) 409 8 = true := by decide +kernel
private theorem witnessChecks_417 : rangeCheck (checkWitness) 417 8 = true := by decide +kernel
private theorem witnessChecks_425 : rangeCheck (checkWitness) 425 8 = true := by decide +kernel
private theorem witnessChecks_433 : rangeCheck (checkWitness) 433 8 = true := by decide +kernel
private theorem witnessChecks_441 : rangeCheck (checkWitness) 441 8 = true := by decide +kernel
private theorem witnessChecks_449 : rangeCheck (checkWitness) 449 8 = true := by decide +kernel
private theorem witnessChecks_457 : rangeCheck (checkWitness) 457 8 = true := by decide +kernel
private theorem witnessChecks_465 : rangeCheck (checkWitness) 465 8 = true := by decide +kernel
private theorem witnessChecks_473 : rangeCheck (checkWitness) 473 8 = true := by decide +kernel
private theorem witnessChecks_481 : rangeCheck (checkWitness) 481 8 = true := by decide +kernel
private theorem witnessChecks_489 : rangeCheck (checkWitness) 489 8 = true := by decide +kernel
private theorem witnessChecks_497 : rangeCheck (checkWitness) 497 4 = true := by decide +kernel

private theorem witnessChecks (n : ℕ) (_hl : 201 ≤ n) (_hr : n < 501) :
    (checkWitness) n = true := by
  by_cases h : n < 353
  ·
    by_cases h : n < 273
    ·
      by_cases h : n < 233
      ·
        by_cases h : n < 217
        ·
          by_cases h : n < 209
          ·
            exact rangeCheck_at witnessChecks_201 (by omega) (by omega)
          ·
            exact rangeCheck_at witnessChecks_209 (by omega) (by omega)
        ·
          by_cases h : n < 225
          ·
            exact rangeCheck_at witnessChecks_217 (by omega) (by omega)
          ·
            exact rangeCheck_at witnessChecks_225 (by omega) (by omega)
      ·
        by_cases h : n < 249
        ·
          by_cases h : n < 241
          ·
            exact rangeCheck_at witnessChecks_233 (by omega) (by omega)
          ·
            exact rangeCheck_at witnessChecks_241 (by omega) (by omega)
        ·
          by_cases h : n < 257
          ·
            exact rangeCheck_at witnessChecks_249 (by omega) (by omega)
          ·
            by_cases h : n < 265
            ·
              exact rangeCheck_at witnessChecks_257 (by omega) (by omega)
            ·
              exact rangeCheck_at witnessChecks_265 (by omega) (by omega)
    ·
      by_cases h : n < 313
      ·
        by_cases h : n < 289
        ·
          by_cases h : n < 281
          ·
            exact rangeCheck_at witnessChecks_273 (by omega) (by omega)
          ·
            exact rangeCheck_at witnessChecks_281 (by omega) (by omega)
        ·
          by_cases h : n < 297
          ·
            exact rangeCheck_at witnessChecks_289 (by omega) (by omega)
          ·
            by_cases h : n < 305
            ·
              exact rangeCheck_at witnessChecks_297 (by omega) (by omega)
            ·
              exact rangeCheck_at witnessChecks_305 (by omega) (by omega)
      ·
        by_cases h : n < 329
        ·
          by_cases h : n < 321
          ·
            exact rangeCheck_at witnessChecks_313 (by omega) (by omega)
          ·
            exact rangeCheck_at witnessChecks_321 (by omega) (by omega)
        ·
          by_cases h : n < 337
          ·
            exact rangeCheck_at witnessChecks_329 (by omega) (by omega)
          ·
            by_cases h : n < 345
            ·
              exact rangeCheck_at witnessChecks_337 (by omega) (by omega)
            ·
              exact rangeCheck_at witnessChecks_345 (by omega) (by omega)
  ·
    by_cases h : n < 425
    ·
      by_cases h : n < 385
      ·
        by_cases h : n < 369
        ·
          by_cases h : n < 361
          ·
            exact rangeCheck_at witnessChecks_353 (by omega) (by omega)
          ·
            exact rangeCheck_at witnessChecks_361 (by omega) (by omega)
        ·
          by_cases h : n < 377
          ·
            exact rangeCheck_at witnessChecks_369 (by omega) (by omega)
          ·
            exact rangeCheck_at witnessChecks_377 (by omega) (by omega)
      ·
        by_cases h : n < 401
        ·
          by_cases h : n < 393
          ·
            exact rangeCheck_at witnessChecks_385 (by omega) (by omega)
          ·
            exact rangeCheck_at witnessChecks_393 (by omega) (by omega)
        ·
          by_cases h : n < 409
          ·
            exact rangeCheck_at witnessChecks_401 (by omega) (by omega)
          ·
            by_cases h : n < 417
            ·
              exact rangeCheck_at witnessChecks_409 (by omega) (by omega)
            ·
              exact rangeCheck_at witnessChecks_417 (by omega) (by omega)
    ·
      by_cases h : n < 465
      ·
        by_cases h : n < 441
        ·
          by_cases h : n < 433
          ·
            exact rangeCheck_at witnessChecks_425 (by omega) (by omega)
          ·
            exact rangeCheck_at witnessChecks_433 (by omega) (by omega)
        ·
          by_cases h : n < 449
          ·
            exact rangeCheck_at witnessChecks_441 (by omega) (by omega)
          ·
            by_cases h : n < 457
            ·
              exact rangeCheck_at witnessChecks_449 (by omega) (by omega)
            ·
              exact rangeCheck_at witnessChecks_457 (by omega) (by omega)
      ·
        by_cases h : n < 481
        ·
          by_cases h : n < 473
          ·
            exact rangeCheck_at witnessChecks_465 (by omega) (by omega)
          ·
            exact rangeCheck_at witnessChecks_473 (by omega) (by omega)
        ·
          by_cases h : n < 489
          ·
            exact rangeCheck_at witnessChecks_481 (by omega) (by omega)
          ·
            by_cases h : n < 497
            ·
              exact rangeCheck_at witnessChecks_489 (by omega) (by omega)
            ·
              exact rangeCheck_at witnessChecks_497 (by omega) (by omega)

theorem negative (m : ℕ) (hl : 201 ≤ m) (hu : m ≤ 500) : ∃ n : ℕ, actual m n < 0 := by
  refine ⟨degree m, ?_⟩
  have h := witnessChecks m hl (by omega)
  rw [checkWitness, Bool.and_eq_true] at h
  have hc := of_decide_eq_true h.1
  rw [← checkedCoefficient_eq rows _ _ (by omega)]
  · exact of_decide_eq_true h.2
  · intro j hj
    exact rows_eq j (hc ⟨j,hj⟩).1 _ (hc ⟨j,hj⟩).2


end Finite201To500
end TwoColorWindow
