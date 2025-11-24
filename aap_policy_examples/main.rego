package main

import data.aap_policy_examples.jt_naming_validation as naming
import data.aap_policy_examples.project_scm_branch_validation as branch
import data.aap_policy_examples.maintenance_window as maintenance_window

default allowed = false

allowed if {
  trace(sprintf("naming.allowed: %v", [naming.allowed]))
  trace(sprintf("branch.allowed: %v", [branch.allowed]))
  trace(sprintf("maintenance_window.allowed: %v", [maintenance_window.allowed]))
  naming.allowed
  branch.allowed
  maintenance_window.allowed
}

main_validation := result if {
  result := {
      "allowed": allowed,
      "violations": array.concat(naming.violations, array.concat(branch.violations, maintenance_window.violations))
  }
}
