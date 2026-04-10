
variable "body" {
  type = object({
    displayName = string
    state       = string
    conditions = object({
      platforms          = any
      userRiskLevels     = list(string)
      clientApplications = any
      deviceStates       = any
      users = object({
        includeGuestsOrExternalUsers = any
        excludeGuestsOrExternalUsers = any
        includeGroups                = list(string)
        excludeGroups                = list(string)
        includeUsers                 = list(string)
        excludeUsers                 = list(string)
        excludeRoles                 = list(string)
        includeRoles                 = list(string)
      })
      devices             = any
      locations           = any
      authenticationFlows = any
      clientAppTypes      = list(string)
      applications = object({
        applicationFilter                           = any
        excludeApplications                         = list(string)
        includeUserActions                          = list(string)
        includeApplications                         = list(string)
        includeAuthenticationContextClassReferences = list(string)
      })
      signInRiskLevels = list(string)
    })
    grantControls = object({
      operator                    = string
      builtInControls             = list(string)
      customAuthenticationFactors = list(string)
      termsOfUse                  = list(string)
      authenticationStrength      = any
    })
    sessionControls = any
  })

  default = null
}