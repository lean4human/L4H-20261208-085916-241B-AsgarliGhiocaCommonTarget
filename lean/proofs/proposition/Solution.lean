-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S1.Dynamics.PeriodicOrbits.AsgarliGhiocaCommonTargetRefutation

/-- The fixed degree-twelve characteristic-two example refutes Question 9.9. -/
theorem wishpool_disproof : ¬ wishpool_target_prop :=
  AsgarliGhiocaCommonTargetRefutation.result
