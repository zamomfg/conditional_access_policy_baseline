
module "ca_policy_session_admin_persistence" {
  source = "../modules/conditional_access"

  body = {
    displayName = "GLOBAL - 3010 - SESSION - Admin Persistence"
    state       = local.policy_state["reporting"]
    conditions = {
      platforms          = null
      userRiskLevels     = []
      clientApplications = null

      deviceStates = null
      users = {
        includeGuestsOrExternalUsers = null
        includeGroups                = values(local.admin_groups)
        excludeGroups                = []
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
    grantControls = null
    sessionControls = {
      signInFrequency = {
        frequencyInterval  = "timeBased"
        type               = "hours"
        value              = 9
        isEnabled          = true
        authenticationType = "primaryAndSecondaryAuthentication"
      }
      cloudAppSecurity                = null
      secureSignInSession             = null
      disableResilienceDefaults       = null
      applicationEnforcedRestrictions = null
      persistentBrowser = {
        mode      = "never"
        isEnabled = true
      }
    }
  }
}

module "ca_policy_session_byod_persistence" {
  source = "../modules/conditional_access"

  body = {
    displayName = "GLOBAL - 3020 - SESSION - BYOD Persistence"
    state       = local.policy_state["reporting"]
    conditions = {
      platforms          = null
      userRiskLevels     = []
      clientApplications = null

      deviceStates = null
      users = {
        includeGuestsOrExternalUsers = null
        includeGroups                = []
        excludeGroups                = []
        excludeGuestsOrExternalUsers = {
          externalTenants = {
            membershipKind = "all"
            "@odata.type"  = "#microsoft.graph.conditionalAccessAllExternalTenants"
          }
          guestOrExternalUserTypes = local.all_guests
        }
        includeUsers = [
          "All"
        ]
        excludeUsers = values(local.break_glass_accounts)
        excludeRoles = []
        includeRoles = []
      }
      devices = {
        excludeDevices      = []
        excludeDeviceStates = []
        includeDevices      = []
        includeDeviceStates = []
        deviceFilter = {
          mode = "exclude"
          rule = "device.isCompliant -eq True"
        }
      }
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
    grantControls = null
    sessionControls = {
      signInFrequency = {
        frequencyInterval  = "timeBased"
        type               = "hours"
        value              = 9
        isEnabled          = true
        authenticationType = "primaryAndSecondaryAuthentication"
      }
      cloudAppSecurity                = null
      secureSignInSession             = null
      disableResilienceDefaults       = null
      applicationEnforcedRestrictions = null
      persistentBrowser = {
        mode      = "never"
        isEnabled = true
      }
    }
  }
}

module "ca_policy_session_register_security_info" {
  source = "../modules/conditional_access"

  body = {
    displayName = "GLOBAL - 3030 - SESSION - Register Security Info Requirements"
    state       = local.policy_state["reporting"]
    conditions = {
      platforms          = null
      userRiskLevels     = []
      clientApplications = null

      deviceStates = null
      users = {
        includeGuestsOrExternalUsers = null
        includeGroups                = []
        excludeGroups                = []
        excludeGuestsOrExternalUsers = null
        includeUsers = [
          "All"
        ]
        excludeUsers = values(local.break_glass_accounts)
        excludeRoles = []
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
        includeUserActions = [
          "urn:user:registersecurityinfo"
        ]
        includeApplications                         = []
        includeAuthenticationContextClassReferences = []
      }
      signInRiskLevels = []
    }
    grantControls = null
    sessionControls = {
      signInFrequency = {
        frequencyInterval  = "everyTime"
        type               = null
        value              = null
        isEnabled          = true
        authenticationType = "primaryAndSecondaryAuthentication"
      }
      cloudAppSecurity                = null
      secureSignInSession             = null
      disableResilienceDefaults       = null
      applicationEnforcedRestrictions = null
      persistentBrowser               = null
    }
  }
}

module "ca_policy_session_block_file_download_unmanaged_devices" {
  source = "../modules/conditional_access"

  body = {
    displayName = "GLOBAL - 3040 - SESSION - Block File Downloads On Unmanaged Devices"
    state       = local.policy_state["reporting"]
    conditions = {
      platforms          = null
      userRiskLevels     = []
      clientApplications = null

      deviceStates = null
      users = {
        includeGuestsOrExternalUsers = null
        includeGroups                = []
        excludeGroups                = []
        excludeGuestsOrExternalUsers = null
        includeUsers = [
          "All"
        ]
        excludeUsers = values(local.break_glass_accounts)
        excludeRoles = []
        includeRoles = []
      }
      devices = {
        excludeDevices      = []
        excludeDeviceStates = []
        includeDevices      = []
        includeDeviceStates = []
        deviceFilter = {
          mode = "exclude"
          rule = "device.isCompliant -eq True"
        }
      }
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
          local.applications["Office 365 SharePoint Online"]
        ]
        includeAuthenticationContextClassReferences = []
      }
      signInRiskLevels = []
    }
    grantControls = null
    sessionControls = {
      signInFrequency           = null
      cloudAppSecurity          = null
      secureSignInSession       = null
      disableResilienceDefaults = null
      applicationEnforcedRestrictions = {
        isEnabled = true
      }
      persistentBrowser = null
    }
  }
}

module "ca_policy_session_require_token_protection" {
  source = "../modules/conditional_access"

  body = {
    displayName = "GLOBAL - 3050 - SESSION - Require Token Protection"
    state       = local.policy_state["reporting"]
    conditions = {
      platforms = {
        excludePlatforms = []
        includePlatforms = [
          "iOS",
          "windows",
          "macOS"
        ]
      }
      userRiskLevels     = []
      clientApplications = null

      deviceStates = null
      users = {
        includeGuestsOrExternalUsers = null
        includeGroups                = []
        excludeGroups                = []
        excludeGuestsOrExternalUsers = null
        includeUsers = [
          "All"
        ]
        excludeUsers = values(local.break_glass_accounts)
        excludeRoles = []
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
          local.applications["Office 365 SharePoint Online"],
          local.applications["Office 365 Exchange Online"],
          local.applications["Microsoft Teams Services"]
        ]
        includeAuthenticationContextClassReferences = []
      }
      signInRiskLevels = []
    }
    grantControls = null
    sessionControls = {
      signInFrequency  = null
      cloudAppSecurity = null
      secureSignInSession = {
        isEnabled            = true
        secureAppSessionMode = "notEnforced"
      }
      disableResilienceDefaults       = null
      applicationEnforcedRestrictions = null
      persistentBrowser               = null
    }
  }
}

module "ca_policy_session_require_mfa_for_on_pim" {
  source = "../modules/conditional_access"

  body = {
    displayName = "GLOBAL - 3060 - SESSION - Require Phishing Resistant MFA on PIM"
    state       = local.policy_state["reporting"]
    conditions = {
      platforms          = null
      userRiskLevels     = []
      clientApplications = null

      deviceStates = null
      users = {
        includeGuestsOrExternalUsers = null
        includeGroups                = values(local.admin_groups)
        excludeGroups                = []
        excludeGuestsOrExternalUsers = null
        includeUsers                 = []
        excludeUsers                 = values(local.break_glass_accounts)
        excludeRoles                 = []
        includeRoles                 = []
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
        includeApplications = []
        includeAuthenticationContextClassReferences = [
          module.authentication_context_pim_admin.id
        ]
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
    sessionControls = {
      signInFrequency = {
        frequencyInterval  = "everyTime"
        type               = null
        value              = null
        isEnabled          = true
        authenticationType = "primaryAndSecondaryAuthentication"
      }
      cloudAppSecurity                = null
      secureSignInSession             = null
      disableResilienceDefaults       = null
      applicationEnforcedRestrictions = null
      persistentBrowser               = null
    }
  }
}