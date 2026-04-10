
module "ca_policy_grant_medium_risk_sign_ins" {
  source = "../modules/conditional_access"

  body = {
    displayName = "GLOBAL - 2010 - GRANT - Medium-Risk Sign-ins"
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
        "medium"
      ]
    }
    grantControls = {
      operator                    = "OR"
      builtInControls             = []
      customAuthenticationFactors = []
      termsOfUse                  = []
      authenticationStrength = {
        id = azuread_authentication_strength_policy.authentication_strength_user.id
      }
    }
    sessionControls = {
      signInFrequency = {
        type               = null
        value              = null
        frequencyInterval  = "everyTime"
        authenticationType = "primaryAndSecondaryAuthentication"
        isEnabled          = true
      }
    }
  }
}

module "ca_policy_block_medium_risk_users" {
  source = "../modules/conditional_access"

  body = {
    displayName = "GLOBAL - 2020 - GRANT - Medium-Risk Users"
    state       = local.policy_state["reporting"]
    conditions = {
      platforms = null
      userRiskLevels = [
        "medium"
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
      operator                    = "OR"
      builtInControls             = []
      customAuthenticationFactors = []
      termsOfUse                  = []
      authenticationStrength = {
        id = azuread_authentication_strength_policy.authentication_strength_user.id
      }
    }
    sessionControls = {
      signInFrequency = {
        type               = null
        value              = null
        frequencyInterval  = "everyTime"
        authenticationType = "primaryAndSecondaryAuthentication"
        isEnabled          = true
      }
    }
  }
}

module "ca_policy_grant_terms_of_use" {
  source = "../modules/conditional_access"

  body = {
    displayName = "GLOBAL - 2040 - GRANT - Terms of Use (All users)"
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
        excludeGroups = local.service_account_groups
        excludeRoles = [
          local.entra_roles["Directory Synchronization Accounts"]
        ]
        includeRoles = []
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
      operator                    = "OR"
      builtInControls             = []
      customAuthenticationFactors = []
      termsOfUse = [
        module.terms_of_use.id
      ]
      authenticationStrength = null
    }
    sessionControls = null
  }
}

module "ca_policy_grant_mfa_for_users" {
  source = "../modules/conditional_access"

  body = {
    displayName = "GLOBAL - 2050 - GRANT - MFA for All Users"
    state       = local.policy_state["reporting"]
    conditions = {
      platforms          = null
      userRiskLevels     = []
      clientApplications = null

      deviceStates = null
      users = {
        includeGuestsOrExternalUsers = null
        includeGroups                = []
        excludeGroups                = local.service_account_groups
        excludeGuestsOrExternalUsers = null
        includeUsers = [
          "All"
        ]
        excludeUsers = values(local.break_glass_accounts)
        excludeRoles = [
          local.entra_roles["Directory Synchronization Accounts"]
        ]
        includeRoles = []
      }
      devices             = null
      locations           = null
      authenticationFlows = null
      clientAppTypes = [
        "all"
      ]
      applications = {
        applicationFilter = null
        excludeApplications = [
          local.applications["Microsoft Intune Company Portal"]
        ]
        includeUserActions = []
        includeApplications = [
          "All"
        ]
        includeAuthenticationContextClassReferences = []
      }
      signInRiskLevels = []
    }
    grantControls = {
      operator                    = "OR"
      builtInControls             = []
      customAuthenticationFactors = []
      termsOfUse                  = []
      authenticationStrength = {
        id = azuread_authentication_strength_policy.authentication_strength_user.id
      }
    }
    sessionControls = null
  }
}

module "ca_policy_grant_mfa_for_admins" {
  source = "../modules/conditional_access"

  body = {
    displayName = "GLOBAL - 2055 - GRANT - Phishing Resistant MFA for Admins"
    state       = local.policy_state["reporting"]
    conditions = {
      platforms          = null
      userRiskLevels     = []
      clientApplications = null

      deviceStates = null
      users = {
        includeGuestsOrExternalUsers = null
        includeGroups                = values(local.admin_groups)
        excludeGroups                = local.excluded_admin_mfa_groups
        excludeGuestsOrExternalUsers = null
        includeUsers                 = []
        excludeUsers                 = values(local.break_glass_accounts)
        excludeRoles                 = []
        includeRoles                 = local.admin_roles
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
      operator                    = "OR"
      builtInControls             = []
      customAuthenticationFactors = []
      termsOfUse                  = []
      authenticationStrength = {
        id = azuread_authentication_strength_policy.authentication_strength_admin.id
      }
    }
    sessionControls = null
  }
}

module "ca_policy_grant_desktop_clients" {
  source = "../modules/conditional_access"

  body = {
    displayName = "GLOBAL - 2060 - GRANT - Mobile Apps and Desktop Clients"
    state       = local.policy_state["reporting"]
    conditions = {
      platforms          = null
      userRiskLevels     = []
      clientApplications = null

      deviceStates = null
      users = {
        includeGuestsOrExternalUsers = null
        includeGroups                = []
        excludeGroups                = local.service_account_groups
        excludeGuestsOrExternalUsers = null
        includeUsers = [
          "All"
        ]
        excludeUsers = values(local.break_glass_accounts)
        excludeRoles = [
          local.entra_roles["Directory Synchronization Accounts"]
        ]
        includeRoles = []
      }
      devices             = null
      locations           = null
      authenticationFlows = null
      clientAppTypes = [
        "mobileAppsAndDesktopClients"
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
        "compliantDevice"
      ]
      customAuthenticationFactors = []
      termsOfUse                  = []
      authenticationStrength      = null
    }
    sessionControls = null
  }
}

module "ca_policy_grant_browsers" {
  source = "../modules/conditional_access"

  body = {
    displayName = "GLOBAL - 2070 - GRANT - Browsers"
    state       = local.policy_state["reporting"]
    conditions = {
      platforms          = null
      userRiskLevels     = []
      clientApplications = null

      deviceStates = null
      users = {
        includeGuestsOrExternalUsers = null
        includeGroups                = []
        excludeGroups                = local.service_account_groups
        excludeGuestsOrExternalUsers = null
        includeUsers = [
          "All"
        ]
        excludeUsers = values(local.break_glass_accounts)
        excludeRoles = [
          local.entra_roles["Directory Synchronization Accounts"]
        ]
        includeRoles = []
      }
      devices             = null
      locations           = null
      authenticationFlows = null
      clientAppTypes = [
        "browser"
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
        "compliantDevice"
      ]
      customAuthenticationFactors = []
      termsOfUse                  = []
      authenticationStrength      = null
    }
    sessionControls = null
  }
}

module "ca_policy_grant_mobile_device_access_requirements" {
  source = "../modules/conditional_access"

  body = {
    displayName = "GLOBAL - 2080 - GRANT - Mobile Device Access Requirements"
    state       = local.policy_state["reporting"]
    conditions = {
      platforms = {
        includePlatforms = [
          "iOS"
        ]
      }
      userRiskLevels     = []
      clientApplications = null
      deviceStates       = null
      users = {
        includeGuestsOrExternalUsers = null
        includeGroups                = []
        excludeGroups                = local.service_account_groups
        excludeGuestsOrExternalUsers = null
        includeUsers = [
          "All"
        ]
        excludeUsers = values(local.break_glass_accounts)
        excludeRoles = [
          local.entra_roles["Directory Synchronization Accounts"]
        ]
        includeRoles = []
      }
      devices             = null
      locations           = null
      authenticationFlows = null
      clientAppTypes = [
        "mobileAppsAndDesktopClients"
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
        "compliantApplication"
      ]
      customAuthenticationFactors = []
      termsOfUse                  = []
      authenticationStrength      = null
    }
    sessionControls = null
  }
}
