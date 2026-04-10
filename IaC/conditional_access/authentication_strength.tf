
resource "azuread_authentication_strength_policy" "authentication_strength_user" {
  display_name = "User MFA"

  allowed_combinations = [
    "fido2",
    "windowsHelloForBusiness",
    "deviceBasedPush",
    "temporaryAccessPassOneTime"
    # "password,microsoftAuthenticatorPush"
  ]
}

resource "azuread_authentication_strength_policy" "authentication_strength_admin" {
  display_name = "Admin Phishing Resistant MFA"
  allowed_combinations = [
    "fido2",
    "windowsHelloForBusiness",
    "temporaryAccessPassOneTime"
  ]
}