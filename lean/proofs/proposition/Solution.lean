-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Words.Forbidden.NaimiCyclicWordReplacement

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  exact NaimiCyclicWordReplacement.result
