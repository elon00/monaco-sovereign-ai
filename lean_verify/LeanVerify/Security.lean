import LeanVerify.Invariants
namespace LeanVerify
theorem monaco_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : monaco_sovereign_aiExecute st n c sig = none := by
  simp [monaco_sovereign_aiExecute, hP]

theorem monaco_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    monaco_sovereign_aiExecute st n c false = none := by
  simp [monaco_sovereign_aiExecute]

theorem monaco_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : monaco_sovereign_aiExecute st n c sig = none := by
  unfold monaco_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
