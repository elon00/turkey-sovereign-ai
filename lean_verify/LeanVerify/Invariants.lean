import LeanVerify.Transitions
namespace LeanVerify
def turkey_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= turkey_sovereign_aiQuotaCap
end LeanVerify
