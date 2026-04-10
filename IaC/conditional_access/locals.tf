
locals {
  break_glass_accounts = {
    <NEED TO ADD BREAK GLASS ACCOUNTS HERE>
  }

  service_account_groups = [
    azuread_group.service_accounts.object_id
  ]

  explicitly_blocked_applications = [
    "None"
  ]

  explicitly_blocked_guest_applications = [
    local.applications["Microsoft Azure Management"],
    local.applications["Microsoft Admin Portals"]
  ]

  all_guests = "internalGuest,b2bCollaborationGuest,b2bCollaborationMember,b2bDirectConnectUser,otherExternalUser,serviceProvider"

  admin_roles = values(local.entra_roles)

  priviliged_admin_roles = [
    local.entra_roles["Global Administrator"],
    local.entra_roles["Privileged Role Administrator"],
    local.entra_roles["Privileged Authentication Administrator"],
    local.entra_roles["Application Administrator"],
    local.entra_roles["Cloud Application Administrator"]
  ]

  admin_groups = {
    "admin" = "2cf1427e-0eac-41fa-bb48-0bfd782c922e"
  }

  // This group(s) is intended to bypass FIDO restrictions when using Powershell or other application that do not support it
  // See article https://medium.com/@kmuitspice/fido2-only-for-admins-sounds-great-until-you-try-it-smb-it-spice-822e00aca3bc regarding how the group should be set up.
  excluded_admin_mfa_groups = []

  ip_ranges = {
    office_network = ["82.183.39.146/32"]
  }
}
