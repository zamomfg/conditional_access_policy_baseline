
# Uses msgraph_resource_action instead of msgraph_resource. Since the msgraph provider cant handle when the API returns a 201 code when creating new resources
# This resource type is intended for "one-time actions". Deletion of these resources do not work :( and need to be done via the portal
resource "msgraph_resource_action" "authentication_context" {
  resource_url = "/identity/conditionalAccess/authenticationContextClassReferences/${var.id}"

  method = "PATCH"

  body = {
    displayName = var.display_name
    description = var.description
    isAvailable = var.is_available
  }
}