-- trureturing-ref: 63185f022feaf2e0fd83ec4ad53ca657f4ea77f2
import Target
import D5.S3.QuantumBounds.QDeformedCommutatorTracelessRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  exact D5.S3.QuantumBounds.QDeformedCommutatorTracelessRefutation.result h.1
