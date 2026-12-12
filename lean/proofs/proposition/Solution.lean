-- trureturing-ref: 4aa080f19f334eea08199fcc67c7117cbf6fd7d9
import Target
import D5.S3.ArithUnits.CenteredReducedResidueProgressions

open D5.S3.ArithUnits.CenteredReducedResidueProgressions

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, centeredProgressionLength, centeredResidue,
    centeredLargestPrimeFactor, GreatestPrimeFactor, AdmissibleLength,
    CenteredReducedResidue, SourceCorrection, decodeSourceCorrection, ite_true] using result
