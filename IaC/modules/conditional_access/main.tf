

# Since the repo uses a combo of AzureAD resources for Network locations and Authentication strengths.
# This code will normalize resource id to only the GUID part of the id to match the requirements for the msgraph_resource conditional access resource.
locals {
  normalized_body = var.body == null ? null : merge(var.body, {
    conditions = merge(var.body.conditions, {
      locations = try(var.body.conditions.locations, null) == null ? null : merge(var.body.conditions.locations, {
        includeLocations = try(var.body.conditions.locations.includeLocations, null) == null ? null : [
          for location in var.body.conditions.locations.includeLocations : element(reverse(split("/", tostring(location))), 0)
        ]
        excludeLocations = try(var.body.conditions.locations.excludeLocations, null) == null ? null : [
          for location in var.body.conditions.locations.excludeLocations : element(reverse(split("/", tostring(location))), 0)
        ]
      })
    })

    grantControls = try(var.body.grantControls, null) == null ? null : merge(var.body.grantControls, {
      authenticationStrength = try(var.body.grantControls.authenticationStrength, null) == null ? null : merge(var.body.grantControls.authenticationStrength, {
        id = try(var.body.grantControls.authenticationStrength.id, null) == null ? null : element(reverse(split("/", tostring(var.body.grantControls.authenticationStrength.id))), 0)
      })
    })
  })
}

resource "msgraph_resource" "ca_policy" {
  url  = "/identity/conditionalAccess/policies"
  body = local.normalized_body

  retry = {
    error_message_regex = [
      "1023: Could not find the definition of"
    ]
  }
}