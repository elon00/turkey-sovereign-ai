import LeanVerify.Invariants
namespace LeanVerify
theorem turkey_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : turkey_sovereign_aiExecute st n c sig = none := by
  simp [turkey_sovereign_aiExecute, hP]

theorem turkey_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    turkey_sovereign_aiExecute st n c false = none := by
  simp [turkey_sovereign_aiExecute]

theorem turkey_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : turkey_sovereign_aiExecute st n c sig = none := by
  unfold turkey_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
