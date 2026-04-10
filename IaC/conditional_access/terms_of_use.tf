

# Note the API do not allow any updates to be done to the files
# So if updates are needed to the files a new resource needs to be created
module "terms_of_use" {
  source = "../modules/terms_of_use"

  display_name = "Terms of Use"

  is_viewing_before_acceptance_required = true
  is_per_device_acceptance_required     = false
  terms_expiration                      = null
  user_reaccept_required_frequency      = null

  files = [
    {
      file_path = "${path.module}/terms_of_use_files/test_terms_of_use.pdf"
      language  = "en"
      isDefault = true
    }
  ]
}