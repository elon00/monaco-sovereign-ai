import LeanVerify.Transitions
namespace LeanVerify
def monaco_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= monaco_sovereign_aiQuotaCap
end LeanVerify
