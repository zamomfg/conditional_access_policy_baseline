locals {
  file_metadata = [
    for file in var.files : {
      fileName  = basename(file.file_path)
      language  = file.language
      isDefault = file.isDefault
    }
  ]

  # Setting the file to sensitive so it wont take up all the stdout output
  file_data = sensitive([
    for file in var.files : {
      data = filebase64(file.file_path)
    }
  ])

  files = [
    for i, meta in local.file_metadata : merge(meta, {
      fileData = local.file_data[i]
    })
  ]
}

resource "msgraph_resource" "terms_of_use" {
  url = "/identityGovernance/termsOfUse/agreements"

  body = {
    "displayName" : var.display_name,

    "isViewingBeforeAcceptanceRequired" : var.is_viewing_before_acceptance_required,
    "isPerDeviceAcceptanceRequired" : var.is_per_device_acceptance_required,
    "termsExpiration" : var.terms_expiration,
    "userReacceptRequiredFrequency" : var.user_reaccept_required_frequency,

    "files" : local.files
  }

  lifecycle {
    replace_triggered_by = [
      terraform_data.file_destroy_trigger
    ]
  }
}

# Used to trigger a replacement of the resource when changing the files since the API don't allow updates to the files
resource "terraform_data" "file_destroy_trigger" {
  input = local.files
}