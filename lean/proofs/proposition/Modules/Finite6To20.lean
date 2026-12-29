import FiniteRows

namespace TwoColorWindow
namespace Finite6To20

open PowerSeries

private def data0 : Array (Array ℤ) := (List.toArray [
  (List.toArray [1, 2, 2, 4, 4, 4, 7, 6, 7, 8, 9, 10, 10, 12, 10, 14]),
  (List.toArray [14, 14, 16, 14, 17, 18, 19, 18, 21, 20, 21, 22, 23, 24, 24, 28]),
  (List.toArray [24, 28, 26, 28, 30, 30, 32, 32, 32, 32, 35, 34, 35, 36, 39, 36]),
  (List.toArray [41, 38, 41, 42, 41, 42, 41, 46, 44, 48, 46, 48, 48, 50, 48, 50]),
  (List.toArray [50, 52, 54, 54, 54, 56, 56, 56, 59, 58, 59, 58, 63, 58, 65, 60]),
  (List.toArray [65, 66, 65, 68, 67, 68, 67, 70, 69, 70, 70, 74, 72, 76, 76, 76]),
  (List.toArray [76, 78, 76, 80, 78, 82, 80, 82, 80, 84, 86, 84, 88, 84, 89, 88]),
  (List.toArray [91, 88, 93, 90, 93, 90, 93, 92, 97, 96, 97, 100, 97, 100, 101, 102]),
  (List.toArray [101, 102, 103, 102, 104, 106, 104, 108, 108, 110, 108, 112, 108, 116, 110, 116]),
  (List.toArray [112, 116, 116, 116, 118, 116, 120, 118, 120, 120, 122, 120, 127, 124, 127, 126]),
  (List.toArray [129, 126, 129, 128, 131, 130, 131, 130, 133, 132, 133, 136, 137, 136, 141, 138]),
  (List.toArray [141, 140, 141, 140, 141, 146, 142, 148, 142, 148, 146, 148, 146, 150, 148, 154]),
  (List.toArray [150, 156, 150, 156]),
])

private def data1 : Array (Array ℤ) := (List.toArray [
  (List.toArray [1, 0, 0, 2, -1, 2, 1, 0, 2, 0, 4, -2, 4, 0, 2, 4]),
  (List.toArray [-2, 6, -2, 6, -1, 6, -1, 4, 4, 0, 6, -2, 11, -6, 12, -4]),
  (List.toArray [9, 0, 4, 6, 1, 8, -2, 12, -5, 14, -5, 14, -6, 16, -4, 10]),
  (List.toArray [3, 4, 11, -4, 16, -8, 22, -10, 20, -8, 20, -6, 16, -2, 12, 4]),
  (List.toArray [6, 10, 2, 14, -4, 22, -10, 26, -13, 30, -17, 32, -14, 26, -6, 16]),
  (List.toArray [7, 6, 13, 0, 22, -8, 26, -10, 31, -16, 34, -14, 33, -14, 32, -12]),
  (List.toArray [31, -10, 26, -2, 19, 6, 8, 18, -3, 32, -16, 40, -21, 46, -25, 48]),
  (List.toArray [-26, 48, -22, 42, -17, 36, -7, 26, 4, 14, 16, 6, 21, 0, 31, -8]),
  (List.toArray [34, -12, 44, -22, 50, -26, 56, -30, 58, -32, 60, -30, 54, -20, 42, -6]),
  (List.toArray [26, 12, 10, 26, -4, 40, -14, 48, -24, 60, -32, 64]),
])

private def data2 : Array (Array ℤ) := (List.toArray [
  (List.toArray [1, 0, 0, 0, 0, 2, -1, 2, -2, 2, 1, 0, 2, -4, 7, -4]),
  (List.toArray [6, -6, 5, 0, 1, 4, -6, 10, -11, 16, -14, 16, -12, 12, -6, 2]),
  (List.toArray [7, -8, 16, -20, 28, -26, 30, -30, 33, -24, 23, -16, 11, 4, -9, 22]),
  (List.toArray [-30, 44, -46, 56, -58, 62, -54, 58, -48, 40, -26, 22, -2, -10, 28, -36]),
  (List.toArray [56, -66, 84, -86, 98, -102, 110, -98, 99, -88, 79, -54, 41, -14, -3, 34]),
  (List.toArray [-52, 80, -94, 120, -130, 150, -154, 166, -161, 168, -156, 152, -130, 122, -96, 76]),
  (List.toArray [-39, 20, 18, -48, 92, -114, 152, -180, 217, -224, 250, -262, 274, -260, 267, -250]),
  (List.toArray [238, -204, 185, -146]),
])

private def data3 : Array (Array ℤ) := (List.toArray [
  (List.toArray [1, 0, 0, 0, 0, 0, 0, 2, -1, 2, -2, 2, -2, 2, 1, 0]),
  (List.toArray [2, -4, 7, -8, 9, -8, 12, -10, 7, -4, 2, 4, -7, 16, -20, 24]),
  (List.toArray [-29, 34, -33, 36, -29, 26, -22, 12, 3, -12, 27, -38, 56, -68, 77, -84]),
  (List.toArray [95, -94, 91, -82, 76, -58, 38, -12, -10, 40, -69, 102, -127, 156, -177, 200]),
  (List.toArray [-212, 220, -216, 214, -198, 176, -139, 104, -60, 12, 52, -106, 161, -218, 284, -330]),
])

private def data4 : Array (Array ℤ) := (List.toArray [
  (List.toArray [1, 0, 0, 0, 0, 0, 0, 0, 0, 2, -1, 2, -2, 2, -2, 2]),
  (List.toArray [-2, 2, 1, 0, 2, -4, 7, -8, 9, -12, 15, -12, 14, -14, 13, -8]),
  (List.toArray [4, 0, -6, 16, -21, 30, -38, 48, -53, 58, -63, 64, -58, 58, -49, 36]),
  (List.toArray [-18, 2, 18, -46, 75, -94, 123, -150, 176, -190, 204, -220, 222, -208, 198, -176]),
  (List.toArray [147, -100, 54, -2]),
])

private def data5 : Array (Array ℤ) := (List.toArray [
  (List.toArray [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, -1, 2, -2, 2]),
  (List.toArray [-2, 2, -2, 2, -2, 2, 1, 0, 2, -4, 7, -8, 9, -12, 15, -16]),
  (List.toArray [17, -16, 20, -18, 15, -12, 10, -4, -4, 12, -20, 30, -39, 54, -62, 72]),
  (List.toArray [-83, 92, -97, 100, -98, 96, -90, 78]),
])

private def data6 : Array (Array ℤ) := (List.toArray [
  (List.toArray [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, -1, 2]),
  (List.toArray [-2, 2, -2, 2, -2, 2, -2, 2, -2, 2, 1, 0, 2, -4, 7, -8]),
  (List.toArray [9, -12, 15, -16, 17, -20, 23, -20, 22, -22, 21, -16]),
])

private def data7 : Array (Array ℤ) := (List.toArray [
  (List.toArray [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2]),
  (List.toArray [-1, 2, -2, 2, -2, 2, -2, 2, -2, 2, -2, 2, -2, 2, 1, 0]),
])

private def data8 : Array (Array ℤ) := (List.toArray [
  (List.toArray [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]),
  (List.toArray [0, 2, -1, 2]),
])

private def data9 : Array (Array ℤ) := (List.toArray [
  (List.toArray [1, 0, 0, 0, 0, 0, 0, 0]),
])

private def rows (j n : ℕ) : ℤ :=
  let groups := (List.toArray [(List.toArray [data0, data1, data2, data3, data4, data5, data6, data7, data8, data9])])
  let values := (groups.getD (j/16) (List.toArray [])).getD (j%16) (List.toArray [])
  (values.getD (n/16) (List.toArray [])).getD (n%16) 0

private def caps (j : ℕ) : ℕ := ((List.toArray [195, 155, 115, 79, 67, 55, 43, 31, 19, 7])).getD j 0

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
private theorem verifiedBase_192 : rangeCheck (baseCheck) 192 4 = true := by decide +kernel

private theorem verifiedBase (n : ℕ) (_hl : 0 ≤ n) (_hr : n < 196) :
    (baseCheck) n = true := by
  by_cases h : n < 96
  ·
    by_cases h : n < 48
    ·
      by_cases h : n < 16
      ·
        exact rangeCheck_at verifiedBase_0 (by omega) (by omega)
      ·
        by_cases h : n < 32
        ·
          exact rangeCheck_at verifiedBase_16 (by omega) (by omega)
        ·
          exact rangeCheck_at verifiedBase_32 (by omega) (by omega)
    ·
      by_cases h : n < 64
      ·
        exact rangeCheck_at verifiedBase_48 (by omega) (by omega)
      ·
        by_cases h : n < 80
        ·
          exact rangeCheck_at verifiedBase_64 (by omega) (by omega)
        ·
          exact rangeCheck_at verifiedBase_80 (by omega) (by omega)
  ·
    by_cases h : n < 144
    ·
      by_cases h : n < 112
      ·
        exact rangeCheck_at verifiedBase_96 (by omega) (by omega)
      ·
        by_cases h : n < 128
        ·
          exact rangeCheck_at verifiedBase_112 (by omega) (by omega)
        ·
          exact rangeCheck_at verifiedBase_128 (by omega) (by omega)
    ·
      by_cases h : n < 176
      ·
        by_cases h : n < 160
        ·
          exact rangeCheck_at verifiedBase_144 (by omega) (by omega)
        ·
          exact rangeCheck_at verifiedBase_160 (by omega) (by omega)
      ·
        by_cases h : n < 192
        ·
          exact rangeCheck_at verifiedBase_176 (by omega) (by omega)
        ·
          exact rangeCheck_at verifiedBase_192 (by omega) (by omega)

private theorem verifiedStep0_0 : rangeCheck (stepCheck 0) 0 16 = true := by decide +kernel
private theorem verifiedStep0_16 : rangeCheck (stepCheck 0) 16 16 = true := by decide +kernel
private theorem verifiedStep0_32 : rangeCheck (stepCheck 0) 32 16 = true := by decide +kernel
private theorem verifiedStep0_48 : rangeCheck (stepCheck 0) 48 16 = true := by decide +kernel
private theorem verifiedStep0_64 : rangeCheck (stepCheck 0) 64 16 = true := by decide +kernel
private theorem verifiedStep0_80 : rangeCheck (stepCheck 0) 80 16 = true := by decide +kernel
private theorem verifiedStep0_96 : rangeCheck (stepCheck 0) 96 16 = true := by decide +kernel
private theorem verifiedStep0_112 : rangeCheck (stepCheck 0) 112 16 = true := by decide +kernel
private theorem verifiedStep0_128 : rangeCheck (stepCheck 0) 128 16 = true := by decide +kernel
private theorem verifiedStep0_144 : rangeCheck (stepCheck 0) 144 12 = true := by decide +kernel

private theorem verifiedStep0 (n : ℕ) (_hl : 0 ≤ n) (_hr : n < 156) :
    (stepCheck 0) n = true := by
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

private theorem verifiedStep1_0 : rangeCheck (stepCheck 1) 0 16 = true := by decide +kernel
private theorem verifiedStep1_16 : rangeCheck (stepCheck 1) 16 16 = true := by decide +kernel
private theorem verifiedStep1_32 : rangeCheck (stepCheck 1) 32 16 = true := by decide +kernel
private theorem verifiedStep1_48 : rangeCheck (stepCheck 1) 48 16 = true := by decide +kernel
private theorem verifiedStep1_64 : rangeCheck (stepCheck 1) 64 16 = true := by decide +kernel
private theorem verifiedStep1_80 : rangeCheck (stepCheck 1) 80 16 = true := by decide +kernel
private theorem verifiedStep1_96 : rangeCheck (stepCheck 1) 96 16 = true := by decide +kernel
private theorem verifiedStep1_112 : rangeCheck (stepCheck 1) 112 4 = true := by decide +kernel

private theorem verifiedStep1 (n : ℕ) (_hl : 0 ≤ n) (_hr : n < 116) :
    (stepCheck 1) n = true := by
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
        exact rangeCheck_at verifiedStep1_112 (by omega) (by omega)

private theorem verifiedStep2_0 : rangeCheck (stepCheck 2) 0 16 = true := by decide +kernel
private theorem verifiedStep2_16 : rangeCheck (stepCheck 2) 16 16 = true := by decide +kernel
private theorem verifiedStep2_32 : rangeCheck (stepCheck 2) 32 16 = true := by decide +kernel
private theorem verifiedStep2_48 : rangeCheck (stepCheck 2) 48 16 = true := by decide +kernel
private theorem verifiedStep2_64 : rangeCheck (stepCheck 2) 64 16 = true := by decide +kernel

private theorem verifiedStep2 (n : ℕ) (_hl : 0 ≤ n) (_hr : n < 80) :
    (stepCheck 2) n = true := by
  by_cases h : n < 32
  ·
    by_cases h : n < 16
    ·
      exact rangeCheck_at verifiedStep2_0 (by omega) (by omega)
    ·
      exact rangeCheck_at verifiedStep2_16 (by omega) (by omega)
  ·
    by_cases h : n < 48
    ·
      exact rangeCheck_at verifiedStep2_32 (by omega) (by omega)
    ·
      by_cases h : n < 64
      ·
        exact rangeCheck_at verifiedStep2_48 (by omega) (by omega)
      ·
        exact rangeCheck_at verifiedStep2_64 (by omega) (by omega)

private theorem verifiedStep3_0 : rangeCheck (stepCheck 3) 0 16 = true := by decide +kernel
private theorem verifiedStep3_16 : rangeCheck (stepCheck 3) 16 16 = true := by decide +kernel
private theorem verifiedStep3_32 : rangeCheck (stepCheck 3) 32 16 = true := by decide +kernel
private theorem verifiedStep3_48 : rangeCheck (stepCheck 3) 48 16 = true := by decide +kernel
private theorem verifiedStep3_64 : rangeCheck (stepCheck 3) 64 4 = true := by decide +kernel

private theorem verifiedStep3 (n : ℕ) (_hl : 0 ≤ n) (_hr : n < 68) :
    (stepCheck 3) n = true := by
  by_cases h : n < 32
  ·
    by_cases h : n < 16
    ·
      exact rangeCheck_at verifiedStep3_0 (by omega) (by omega)
    ·
      exact rangeCheck_at verifiedStep3_16 (by omega) (by omega)
  ·
    by_cases h : n < 48
    ·
      exact rangeCheck_at verifiedStep3_32 (by omega) (by omega)
    ·
      by_cases h : n < 64
      ·
        exact rangeCheck_at verifiedStep3_48 (by omega) (by omega)
      ·
        exact rangeCheck_at verifiedStep3_64 (by omega) (by omega)

private theorem verifiedStep4_0 : rangeCheck (stepCheck 4) 0 16 = true := by decide +kernel
private theorem verifiedStep4_16 : rangeCheck (stepCheck 4) 16 16 = true := by decide +kernel
private theorem verifiedStep4_32 : rangeCheck (stepCheck 4) 32 16 = true := by decide +kernel
private theorem verifiedStep4_48 : rangeCheck (stepCheck 4) 48 8 = true := by decide +kernel

private theorem verifiedStep4 (n : ℕ) (_hl : 0 ≤ n) (_hr : n < 56) :
    (stepCheck 4) n = true := by
  by_cases h : n < 32
  ·
    by_cases h : n < 16
    ·
      exact rangeCheck_at verifiedStep4_0 (by omega) (by omega)
    ·
      exact rangeCheck_at verifiedStep4_16 (by omega) (by omega)
  ·
    by_cases h : n < 48
    ·
      exact rangeCheck_at verifiedStep4_32 (by omega) (by omega)
    ·
      exact rangeCheck_at verifiedStep4_48 (by omega) (by omega)

private theorem verifiedStep5_0 : rangeCheck (stepCheck 5) 0 16 = true := by decide +kernel
private theorem verifiedStep5_16 : rangeCheck (stepCheck 5) 16 16 = true := by decide +kernel
private theorem verifiedStep5_32 : rangeCheck (stepCheck 5) 32 12 = true := by decide +kernel

private theorem verifiedStep5 (n : ℕ) (_hl : 0 ≤ n) (_hr : n < 44) :
    (stepCheck 5) n = true := by
  by_cases h : n < 16
  ·
    exact rangeCheck_at verifiedStep5_0 (by omega) (by omega)
  ·
    by_cases h : n < 32
    ·
      exact rangeCheck_at verifiedStep5_16 (by omega) (by omega)
    ·
      exact rangeCheck_at verifiedStep5_32 (by omega) (by omega)

private theorem verifiedStep6_0 : rangeCheck (stepCheck 6) 0 16 = true := by decide +kernel
private theorem verifiedStep6_16 : rangeCheck (stepCheck 6) 16 16 = true := by decide +kernel

private theorem verifiedStep6 (n : ℕ) (_hl : 0 ≤ n) (_hr : n < 32) :
    (stepCheck 6) n = true := by
  by_cases h : n < 16
  ·
    exact rangeCheck_at verifiedStep6_0 (by omega) (by omega)
  ·
    exact rangeCheck_at verifiedStep6_16 (by omega) (by omega)

private theorem verifiedStep7_0 : rangeCheck (stepCheck 7) 0 16 = true := by decide +kernel
private theorem verifiedStep7_16 : rangeCheck (stepCheck 7) 16 4 = true := by decide +kernel

private theorem verifiedStep7 (n : ℕ) (_hl : 0 ≤ n) (_hr : n < 20) :
    (stepCheck 7) n = true := by
  by_cases h : n < 16
  ·
    exact rangeCheck_at verifiedStep7_0 (by omega) (by omega)
  ·
    exact rangeCheck_at verifiedStep7_16 (by omega) (by omega)

private theorem verifiedStep8_0 : rangeCheck (stepCheck 8) 0 8 = true := by decide +kernel

private theorem verifiedStep8 (n : ℕ) (_hl : 0 ≤ n) (_hr : n < 8) :
    (stepCheck 8) n = true := by
  exact rangeCheck_at verifiedStep8_0 (by omega) (by omega)

private def capCheck (j : ℕ) : Bool := decide (caps (j+1) ≤ caps j)

private theorem verifiedCaps_0 : rangeCheck (capCheck) 0 9 = true := by decide +kernel

private theorem verifiedCaps (n : ℕ) (_hl : 0 ≤ n) (_hr : n < 9) :
    (capCheck) n = true := by
  exact rangeCheck_at verifiedCaps_0 (by omega) (by omega)

private theorem caps_mono (j : ℕ) (hj : j < 9) : caps (j+1) ≤ caps j :=
  of_decide_eq_true (verifiedCaps j (Nat.zero_le _) hj)

private theorem verifiedSteps (j : ℕ) (hj : j < 9) (n : ℕ) (hn : n ≤ caps (j+1)) :
    stepCheck j n = true := by
  by_cases h : j < 4
  ·
    by_cases h : j < 2
    ·
      by_cases h : j < 1
      ·
        have he : j = 0 := (by omega); subst j; exact verifiedStep0 n (Nat.zero_le _) (by change n ≤ 155 at hn; omega)
      ·
        have he : j = 1 := (by omega); subst j; exact verifiedStep1 n (Nat.zero_le _) (by change n ≤ 115 at hn; omega)
    ·
      by_cases h : j < 3
      ·
        have he : j = 2 := (by omega); subst j; exact verifiedStep2 n (Nat.zero_le _) (by change n ≤ 79 at hn; omega)
      ·
        have he : j = 3 := (by omega); subst j; exact verifiedStep3 n (Nat.zero_le _) (by change n ≤ 67 at hn; omega)
  ·
    by_cases h : j < 6
    ·
      by_cases h : j < 5
      ·
        have he : j = 4 := (by omega); subst j; exact verifiedStep4 n (Nat.zero_le _) (by change n ≤ 55 at hn; omega)
      ·
        have he : j = 5 := (by omega); subst j; exact verifiedStep5 n (Nat.zero_le _) (by change n ≤ 43 at hn; omega)
    ·
      by_cases h : j < 7
      ·
        have he : j = 6 := (by omega); subst j; exact verifiedStep6 n (Nat.zero_le _) (by change n ≤ 31 at hn; omega)
      ·
        by_cases h : j < 8
        ·
          have he : j = 7 := (by omega); subst j; exact verifiedStep7 n (Nat.zero_le _) (by change n ≤ 19 at hn; omega)
        ·
          have he : j = 8 := (by omega); subst j; exact verifiedStep8 n (Nat.zero_le _) (by change n ≤ 7 at hn; omega)

private theorem rows_eq (j : ℕ) (hj : j ≤ 9) (n : ℕ) (hn : n ≤ caps j) :
    rows j n = coeff n (row j) :=
  coefficientTable_eq rows caps 9
    (fun n hn => of_decide_eq_true (verifiedBase n (Nat.zero_le _) (by change n ≤ 195 at hn; omega)))
    caps_mono (fun j hj n hn => of_decide_eq_true (verifiedSteps j hj n hn)) j hj n hn

private def degree (m : ℕ) : ℕ :=
  let index := m-6
  ((List.toArray [(List.toArray [121, 87, 90, 95, 100, 107, 112, 132, 139, 161, 168, 175, 197, 206, 215])]).getD (index/16) (List.toArray [])).getD (index%16) 0

private def checkWitness (m : ℕ) : Bool :=
  let n := degree m
  decide (∀ j : Fin (activeRows m n), (j:ℕ) ≤ 9 ∧ n-m*(2*(j:ℕ)+1) ≤ caps j) &&
    decide (checkedCoefficient rows m n < 0)

private theorem witnessChecks_6 : rangeCheck (checkWitness) 6 8 = true := by decide +kernel
private theorem witnessChecks_14 : rangeCheck (checkWitness) 14 7 = true := by decide +kernel

private theorem witnessChecks (n : ℕ) (_hl : 6 ≤ n) (_hr : n < 21) :
    (checkWitness) n = true := by
  by_cases h : n < 14
  ·
    exact rangeCheck_at witnessChecks_6 (by omega) (by omega)
  ·
    exact rangeCheck_at witnessChecks_14 (by omega) (by omega)

theorem negative (m : ℕ) (hl : 6 ≤ m) (hu : m ≤ 20) : ∃ n : ℕ, actual m n < 0 := by
  refine ⟨degree m, ?_⟩
  have h := witnessChecks m hl (by omega)
  rw [checkWitness, Bool.and_eq_true] at h
  have hc := of_decide_eq_true h.1
  rw [← checkedCoefficient_eq rows _ _ (by omega)]
  · exact of_decide_eq_true h.2
  · intro j hj
    exact rows_eq j (hc ⟨j,hj⟩).1 _ (hc ⟨j,hj⟩).2


end Finite6To20
end TwoColorWindow
