
module "ca_policy_block_legacy_authentication" {
  source = "../modules/conditional_access"

  body = {
    displayName = "GLOBAL - 1010 - BLOCK - Legacy Authentication"
    state       = local.policy_state["reporting"]
    conditions = {
      platforms          = null
      userRiskLevels     = []
      clientApplications = null

      deviceStates = null
      users = {
        includeGuestsOrExternalUsers = null
        includeGroups                = []
        excludeGuestsOrExternalUsers = null
        includeUsers = [
          "All"
        ]
        excludeUsers  = values(local.break_glass_accounts)
        excludeGroups = []
        excludeRoles  = []
        includeRoles  = []
      }
      devices             = null
      locations           = null
      authenticationFlows = null
      clientAppTypes = [
        "exchangeActiveSync",
        "other"
      ]
      applications = {
        applicationFilter   = null
        excludeApplications = []
        includeUserActions  = []
        includeApplications = [
          "All"
        ]
        includeAuthenticationContextClassReferences = []
      }
      signInRiskLevels = []
    }
    grantControls = {
      operator = "OR"
      builtInControls = [
        "block"
      ]
      customAuthenticationFactors = []
      termsOfUse                  = []
      authenticationStrength      = null
    }
    sessionControls = null
  }
}

module "ca_policy_block_device_flow" {
  source = "../modules/conditional_access"

  body = {
    displayName = "GLOBAL - 1020 - BLOCK - Device Code Auth Flow"
    state       = local.policy_state["reporting"]
    conditions = {
      platforms          = null
      userRiskLevels     = []
      clientApplications = null

      deviceStates = null
      users = {
        includeGuestsOrExternalUsers = null
        includeGroups                = []
        excludeGuestsOrExternalUsers = null
        includeUsers = [
          "All"
        ]
        excludeUsers  = values(local.break_glass_accounts)
        excludeGroups = []
        excludeRoles  = []
        includeRoles  = []
      }
      devices   = null
      locations = null
      authenticationFlows = {
        transferMethods = "deviceCodeFlow,authenticationTransfer"
      }
      clientAppTypes = [
        "all"
      ]
      applications = {
        applicationFilter   = null
        excludeApplications = []
        includeUserActions  = []
        includeApplications = [
          "All"
        ]
        includeAuthenticationContextClassReferences = []
      }
      signInRiskLevels = []
    }
    grantControls = {
      operator = "OR"
      builtInControls = [
        "block"
      ]
      customAuthenticationFactors = []
      termsOfUse                  = []
      authenticationStrength      = null
    }
    sessionControls = null
  }
}

module "ca_policy_block_unsupported_platforms" {
  source = "../modules/conditional_access"

  body = {
    displayName = "GLOBAL - 1030 - BLOCK - Unsupported Device Platforms"
    state       = local.policy_state["reporting"]
    conditions = {
      platforms = {
        includePlatforms = [
          "all"
        ]
        excludePlatforms = [
          "android",
          "iOS",
          "windows",
          "macOS",
        ]
      }
      userRiskLevels     = []
      clientApplications = null

      deviceStates = null
      users = {
        includeGuestsOrExternalUsers = null
        includeGroups                = []
        excludeGuestsOrExternalUsers = null
        includeUsers = [
          "All"
        ]
        excludeUsers  = values(local.break_glass_accounts)
        excludeGroups = []
        excludeRoles  = []
        includeRoles  = []
      }
      devices             = null
      locations           = null
      authenticationFlows = null
      clientAppTypes = [
        "all"
      ]
      applications = {
        applicationFilter   = null
        excludeApplications = []
        includeUserActions  = []
        includeApplications = [
          "All"
        ]
        includeAuthenticationContextClassReferences = []
      }
      signInRiskLevels = []
    }
    grantControls = {
      operator = "OR"
      builtInControls = [
        "block"
      ]
      customAuthenticationFactors = []
      termsOfUse                  = []
      authenticationStrength      = null
    }
    sessionControls = null
  }
}

module "ca_policy_block_allowed_countries" {
  source = "../modules/conditional_access"

  body = {
    displayName = "GLOBAL - 1040 - BLOCK - Countries not Allowed"
    state       = local.policy_state["reporting"]
    conditions = {
      platforms          = null
      userRiskLevels     = []
      clientApplications = null

      locations = {
        excludeLocations = [
          azuread_named_location.named_location_allowed_countries.id
        ]
        includeLocations = [
          "All"
        ]
      }
      authenticationFlows = null
      deviceStates        = null
      users = {
        includeGuestsOrExternalUsers = null
        includeGroups                = []
        excludeGuestsOrExternalUsers = null
        includeUsers = [
          "All"
        ]
        excludeUsers  = values(local.break_glass_accounts)
        excludeGroups = []
        excludeRoles  = []
        includeRoles  = []
      }
      devices = null
      clientAppTypes = [
        "all"
      ]
      applications = {
        applicationFilter   = null
        excludeApplications = []
        includeUserActions  = []
        includeApplications = [
          "All"
        ]
        includeAuthenticationContextClassReferences = []
      }
      signInRiskLevels = []
    }
    grantControls = {
      operator = "OR"
      builtInControls = [
        "block"
      ]
      customAuthenticationFactors = []
      termsOfUse                  = []
      authenticationStrength      = null
    }
    sessionControls = null
  }

  depends_on = [azuread_named_location.named_location_allowed_countries]
}

module "ca_policy_block_high_risk_countries" {
  source = "../modules/conditional_access"

  body = {
    displayName = "GLOBAL - 1050 - BLOCK - High-Risk Countries"
    state       = local.policy_state["reporting"]
    conditions = {
      platforms          = null
      userRiskLevels     = []
      clientApplications = null

      locations = {
        excludeLocations = []
        includeLocations = [
          azuread_named_location.named_location_blocked_countries.id
        ]
      }
      authenticationFlows = null
      deviceStates        = null
      users = {
        includeGuestsOrExternalUsers = null
        includeGroups                = []
        excludeGuestsOrExternalUsers = null
        includeUsers = [
          "All"
        ]
        excludeUsers  = values(local.break_glass_accounts)
        excludeGroups = []
        excludeRoles  = []
        includeRoles  = []
      }
      devices = null
      clientAppTypes = [
        "all"
      ]
      applications = {
        applicationFilter   = null
        excludeApplications = []
        includeUserActions  = []
        includeApplications = [
          "All"
        ]
        includeAuthenticationContextClassReferences = []
      }
      signInRiskLevels = []
    }
    grantControls = {
      operator = "OR"
      builtInControls = [
        "block"
      ]
      customAuthenticationFactors = []
      termsOfUse                  = []
      authenticationStrength      = null
    }
    sessionControls = null
  }
}

module "ca_policy_block_serivce_accounts" {
  source = "../modules/conditional_access"

  body = {
    displayName = "GLOBAL - 1060 - BLOCK - Service Accounts (Trusted Locations Excluded)"
    state       = local.policy_state["reporting"]
    conditions = {
      platforms          = null
      userRiskLevels     = []
      clientApplications = null
      locations = {
        excludeLocations = [
          azuread_named_location.named_location_service_accounts.id
        ]
        includeLocations = [
          "All"
        ]
      }
      authenticationFlows = null
      deviceStates        = null
      users = {
        includeGuestsOrExternalUsers = null
        excludeGuestsOrExternalUsers = null
        includeUsers                 = []
        excludeUsers                 = values(local.break_glass_accounts)
        includeGroups                = local.service_account_groups
        excludeGroups                = []
        includeRoles                 = []
        excludeRoles                 = []
      }
      devices = null
      clientAppTypes = [
        "all"
      ]
      applications = {
        applicationFilter   = null
        excludeApplications = []
        includeUserActions  = []
        includeApplications = [
          "All"
        ]
        includeAuthenticationContextClassReferences = []
      }
      signInRiskLevels = []
    }
    grantControls = {
      operator = "OR"
      builtInControls = [
        "block"
      ]
      customAuthenticationFactors = []
      termsOfUse                  = []
      authenticationStrength      = null
    }
    sessionControls = null
  }
}

module "ca_policy_block_blocked_applications" {
  source = "../modules/conditional_access"

  body = {
    displayName = "GLOBAL - 1070 - BLOCK - Explicitly Blocked Cloud Apps"
    state       = local.policy_state["reporting"]
    conditions = {
      platforms          = null
      userRiskLevels     = []
      clientApplications = null
      locations = {
        excludeLocations = []
        includeLocations = [
          "All"
        ]
      }
      authenticationFlows = null
      deviceStates        = null
      users = {
        includeGuestsOrExternalUsers = null
        excludeGuestsOrExternalUsers = null
        includeUsers = [
          "All"
        ]
        excludeUsers  = values(local.break_glass_accounts)
        includeGroups = []
        excludeGroups = []
        includeRoles  = []
        excludeRoles  = []
      }
      devices = null
      clientAppTypes = [
        "all"
      ]
      applications = {
        applicationFilter                           = null
        excludeApplications                         = []
        includeUserActions                          = []
        includeApplications                         = local.explicitly_blocked_applications
        includeAuthenticationContextClassReferences = []
      }
      signInRiskLevels = []
    }
    grantControls = {
      operator = "OR"
      builtInControls = [
        "block"
      ]
      customAuthenticationFactors = []
      termsOfUse                  = []
      authenticationStrength      = null
    }
    sessionControls = null
  }
}

module "ca_policy_block_blocked_guest_applications" {
  source = "../modules/conditional_access"

  body = {
    displayName = "GLOBAL - 1080 - BLOCK - Guest Access to Sensitive Apps"
    state       = local.policy_state["reporting"]
    conditions = {
      platforms          = null
      userRiskLevels     = []
      clientApplications = null
      locations = {
        excludeLocations = []
        includeLocations = [
          "All"
        ]
      }
      authenticationFlows = null
      deviceStates        = null
      users = {
        includeGuestsOrExternalUsers = {
          externalTenants = {
            membershipKind = "all"
            "@odata.type"  = "#microsoft.graph.conditionalAccessAllExternalTenants"
          }
          guestOrExternalUserTypes = local.all_guests
        }
        authenticationFlows          = null
        excludeGuestsOrExternalUsers = null
        includeUsers                 = []
        excludeUsers                 = values(local.break_glass_accounts)
        includeGroups                = []
        excludeGroups                = []
        includeRoles                 = []
        excludeRoles                 = []
      }
      devices = null
      clientAppTypes = [
        "all"
      ]
      applications = {
        applicationFilter                           = null
        includeApplications                         = local.explicitly_blocked_guest_applications
        excludeApplications                         = []
        includeUserActions                          = []
        includeAuthenticationContextClassReferences = []
      }
      signInRiskLevels = []
    }
    grantControls = {
      operator = "OR"
      builtInControls = [
        "block"
      ]
      customAuthenticationFactors = []
      termsOfUse                  = []
      authenticationStrength      = null
    }
    sessionControls = null
  }
}

module "ca_policy_block_high_risk_sign_ins" {
  source = "../modules/conditional_access"

  body = {
    displayName = "GLOBAL - 1090 - BLOCK - High-Risk Sign-Ins"
    state       = local.policy_state["reporting"]
    conditions = {
      platforms          = null
      userRiskLevels     = []
      clientApplications = null

      deviceStates = null
      users = {
        includeGuestsOrExternalUsers = null
        includeGroups                = []
        excludeGuestsOrExternalUsers = null
        includeUsers = [
          "All"
        ]
        excludeUsers  = values(local.break_glass_accounts)
        excludeGroups = []
        excludeRoles  = []
        includeRoles  = []
      }
      devices             = null
      locations           = null
      authenticationFlows = null
      clientAppTypes = [
        "all"
      ]
      applications = {
        applicationFilter   = null
        excludeApplications = []
        includeUserActions  = []
        includeApplications = [
          "All"
        ]
        includeAuthenticationContextClassReferences = []
      }
      signInRiskLevels = [
        "high"
      ]
    }
    grantControls = {
      operator = "OR"
      builtInControls = [
        "block"
      ]
      customAuthenticationFactors = []
      termsOfUse                  = []
      authenticationStrength      = null
    }
    sessionControls = null
  }
}

module "ca_policy_block_high_risk_users" {
  source = "../modules/conditional_access"

  body = {
    displayName = "GLOBAL - 1100 - BLOCK - High-Risk Users"
    state       = local.policy_state["reporting"]
    conditions = {
      platforms = null
      userRiskLevels = [
        "high"
      ]
      clientApplications = null

      deviceStates = null
      users = {
        includeGuestsOrExternalUsers = null
        includeGroups                = []
        excludeGuestsOrExternalUsers = null
        includeUsers = [
          "All"
        ]
        excludeUsers  = values(local.break_glass_accounts)
        excludeGroups = []
        excludeRoles  = []
        includeRoles  = []
      }
      devices             = null
      locations           = null
      authenticationFlows = null
      clientAppTypes = [
        "all"
      ]
      applications = {
        applicationFilter   = null
        excludeApplications = []
        includeUserActions  = []
        includeApplications = [
          "All"
        ]
        includeAuthenticationContextClassReferences = []
      }
      signInRiskLevels = []
    }
    grantControls = {
      operator = "OR"
      builtInControls = [
        "block"
      ]
      customAuthenticationFactors = []
      termsOfUse                  = []
      authenticationStrength      = null
    }
    sessionControls = null
  }
}
