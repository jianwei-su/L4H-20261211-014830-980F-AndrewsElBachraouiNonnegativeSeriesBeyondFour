import Finite5To5

namespace TwoColorWindow
namespace Finite6To20

open PowerSeries

private noncomputable def data0 : Array ((ℕ × ℕ)) := (List.toArray [
  (5, 0xe5314a4a0e6390841082),
  (6, 0xe30c2eb2aa2a92692272071c),
  (7, 0x913a446891a0408101e3c70d1c30),
  (7, 0xc983260c173058b94aa52a94a652),
  (8, 0x7882747e747674767070706c6c6c6864),
  (8, 0x98989890948c8c8a8c86888688828482),
  (8, 0xb0b2a8b0a8aca8a0a4a0a49ca0989c98),
  (8, 0xcccac8c2c8c2c0c2b8bab4bab4bab0b6),
  (8, 0xe8dce8d8e0d8dcd8d8d0d4d0ccceccca),
  (8, 0xfcfef8fef0f4f0f0ecf0e8ece8e8e8e0),
  (9, 0x8a46a21128842a110a8241a090680409f902),
  (9, 0x9a4a2592494492511c94472491a8c46a311a),
  (9, 0x9c4b2712c),
])

private noncomputable def data1 : Array ((ℕ × ℕ)) := (List.toArray [
  (4, 0x8408380402414002),
  (5, 0x3e1761b0084058160d83),
  (6, 0x50780b709709603402308012),
  (6, 0x2180e02e83e84ec3e01d6206),
  (7, 0x402da1b8085e19684d6073810a0c),
  (7, 0x2f00dc23710fbe26d07ac006860e),
  (7, 0xc0c6e29a07e005484062606d09be),
  (7, 0x1ef802a1880e086836421a8af033),
  (7, 0x17513ec77e1ff477c19e45760bc4),
  (8, 0x803f782f601b500734141834),
])

private noncomputable def data2 : Array ((ℕ × ℕ)) := (List.toArray [
  (4, 0x7e74024341400002),
  (6, 0x10b61781b81550b20200a2cc),
  (7, 0x58444163eb97c276f19b84e8078e),
  (7, 0x8ee098358ce85fe9afe73e16ec3b),
  (8, 0x44051b526b9eafc6c3dccbc4aba88370),
  (9, 0x4c2fde903984dea141a64ce5903782ed4067),
  (10, 0x7ce1681e2482df46fdb259d3038cb817c240a04d),
  (9, 0x91dcb2fdc),
])

private noncomputable def data3 : Array ((ℕ × ℕ)) := (List.toArray [
  (3, 0xa38e1800002),
  (6, 0xc2780d2041ce4d83d23ce1c4),
  (8, 0xa79a87704b361706182b343948414439),
  (9, 0xc858670fd66224a0130b930e69851ad976be),
  (10, 0xa4e386cd4234c6806077341155818b6b1af6e1a7),
])

private noncomputable def data4 : Array ((ℕ × ℕ)) := (List.toArray [
  (3, 0x8e3860000002),
  (5, 0x7eb7cbfaf27b8e400883),
  (8, 0x48617473807d7469604b3c29200b0008),
  (9, 0xafe333fbcdbe62f76095bd976962d8900823),
  (9, 0x19b18f26),
])

private noncomputable def data5 : Array ((ℕ × ℕ)) := (List.toArray [
  (3, 0x8e1800000002),
  (5, 0xffaf27b8e40088320c83),
  (8, 0x907b6c4d3c2718070714171e23281f22),
  (8, 0x9cb3c0c3c8c1b8a5),
])

private noncomputable def data6 : Array ((ℕ × ℕ)) := (List.toArray [
  (3, 0x860000000002),
  (4, 0xfe74024343434343),
  (6, 0x7eaaec9ee9e27de5d2),
])

private noncomputable def data7 : Array ((ℕ × ℕ)) := (List.toArray [
  (3, 0x800000000002),
  (3, 0xa38e38e38e1),
])

private noncomputable def data8 : Array ((ℕ × ℕ)) := (List.toArray [
  (2, 0x2),
  (3, 0x860),
])

private noncomputable def data9 : Array ((ℕ × ℕ)) := (List.toArray [
  (2, 0x2),
])

private noncomputable def coefficient (block : ℕ × ℕ) (offset : ℕ) : ℤ :=
  let value := (block.2 >>> (block.1 * offset)) % (1 <<< block.1)
  if value % 2 = 0 then Int.ofNat (value / 2) else -(Int.ofNat ((value + 1) / 2))

private noncomputable def rows (j n : ℕ) : ℤ :=
  let groups := (List.toArray [(List.toArray [data0, data1, data2, data3, data4, data5, data6, data7, data8, data9])])
  let values := (groups.getD (j/16) (List.toArray [])).getD (j%16) (List.toArray [])
  coefficient (values.getD (n/16) (0, 0)) (n%16)

private noncomputable def caps (j : ℕ) : ℕ := ((List.toArray [195, 155, 115, 79, 67, 55, 43, 31, 19, 7])).getD j 0

private noncomputable def baseCheck (n : ℕ) : Bool := decide (rows 0 n = binaryBase n)
private noncomputable def stepCheck (j n : ℕ) : Bool := decide (rows (j+1) n = rowTransition rows j n)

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

private noncomputable def capCheck (j : ℕ) : Bool := decide (caps (j+1) ≤ caps j)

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

private noncomputable def degree (m : ℕ) : ℕ :=
  let index := m-6
  ((List.toArray [(List.toArray [121, 87, 90, 95, 100, 107, 112, 132, 139, 161, 168, 175, 197, 206, 215])]).getD (index/16) (List.toArray [])).getD (index%16) 0

private noncomputable def checkWitness (m : ℕ) : Bool :=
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



theorem through (m : ℕ) (hl : 5 ≤ m) (hu : m ≤ 20) : ∃ n : ℕ, actual m n < 0 := by
  by_cases h : m ≤ 5
  · exact Finite5To5.negative m hl h
  · exact negative m (by omega) hu

end Finite6To20
end TwoColorWindow
