
resource "azuread_group" "service_accounts" {
  display_name     = "pgg-service_accounts"
  security_enabled = true
}