-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S3.Quantum.Information.AlgebraOTOCLongTimeMinimum

theorem wishpool_solution : wishpool_target_prop := by
  intro r n d _ hn hd
  have minimum := D5.S3.Quantum.Information.AlgebraOTOCLongTimeMinimum.result
  unfold D5.S3.Quantum.Information.AlgebraOTOCLongTimeMinimum.claim at minimum
  exact minimum r n d hn hd
