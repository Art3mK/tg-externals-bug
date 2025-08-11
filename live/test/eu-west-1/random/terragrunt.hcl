# Include all settings from the root terragrunt.hcl file
include {
  path = find_in_parent_folders()
}

dependency "random" {
  config_path = "../../us-east-1/random/"
}
