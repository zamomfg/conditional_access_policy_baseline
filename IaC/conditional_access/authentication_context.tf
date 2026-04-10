
# There is some limitations for authentication context. Read more about it in the module
# But in summary deletion of these resources dont work and need to be done in the portal

module "authentication_context_pim_admin" {
  source = "../modules/authentication_context"

  id           = "c1"
  display_name = "PIM admin context"
  description  = "Authentication context for administrators to require phising resistant MFA"
  is_available = true
}