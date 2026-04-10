
## Conditional access policies

These policies are based on the great baseline from Daniel Chronlund
https://danielchronlund.com/2020/11/26/azure-ad-conditional-access-policy-design-baseline-with-automatic-deployment-support/

The CA policies uses the ms-graph provider. The provider is currently in [preview](https://learn.microsoft.com/en-us/graph/templates/terraform/overview-terraform-for-graph). But it seems stable enough for this.

Since the AzureAD terraform provider does not support all the new features in CA policies, this provider is necessary for all the latest features in Entra ID.

A module has been created for the creation of CA policies. There are not much custom logic in that module. It only does some parsing of location and authentication strength IDs.

## Named locations

The named locations uses the old AzureAD provider. Since this has been proven to work and no new features have been added to named locations which this provider lacks.

The AzureAD provider is also much easier to handle than the msgraph provider.

## Authentication strengths

This also uses the old AzureAD provider. Authentication strengths have some annoying logic for updating the resource, where it requires a different URL than creation (https://learn.microsoft.com/en-us/graph/api/authenticationstrengthpolicy-updateallowedcombinations?view=graph-rest-1.0&tabs=http), which makes the managing via the msgraph provider troublesome.

## Authentication context

Authentication context are using the msgraph provider and a module has been created for that.

There is a known limitation of the terraform provider, since we can't use a regular `msgraph_resource`, resource.
See: https://github.com/microsoft/terraform-provider-msgraph/issues/60

This limitation makes it not possible to delete an authentication context, and this has to be done via the portal. This is not a major issue and it can be fixed by adding `local-exec` terraform resource to run a `az cli` command to destroy said resource. But this would require the `az cli` to be installed, which might not always be the case when running in a pipeline.

## Terms of use

Terms of use are using the msgraph provider.

A module has been created for terms of use.


## Current CA policies

| Name                                                                  | State                             |
|-----------------------------------------------------------------------|-----------------------------------|
| GLOBAL - 1010 - BLOCK - Legacy Authentication                         | enabledForReportingButNotEnforced |
| GLOBAL - 1020 - BLOCK - Device Code Auth Flow                         | enabledForReportingButNotEnforced |
| GLOBAL - 1030 - BLOCK - Unsupported Device Platforms                  | enabledForReportingButNotEnforced |
| GLOBAL - 1040 - BLOCK - Countries not Allowed                         | enabledForReportingButNotEnforced |
| GLOBAL - 1050 - BLOCK - High-Risk Countries                           | enabledForReportingButNotEnforced |
| GLOBAL - 1060 - BLOCK - Service Accounts (Trusted Locations Excluded) | enabledForReportingButNotEnforced |
| GLOBAL - 1070 - BLOCK - Explicitly Blocked Cloud Apps                 | enabledForReportingButNotEnforced |
| GLOBAL - 1080 - BLOCK - Guest Access to Sensitive Apps                | enabledForReportingButNotEnforced |
| GLOBAL - 1090 - BLOCK - High-Risk Sign-Ins                            | enabledForReportingButNotEnforced |
| GLOBAL - 1100 - BLOCK - High-Risk Users                               | enabledForReportingButNotEnforced |
| GLOBAL - 2010 - GRANT - Medium-Risk Sign-ins                          | enabledForReportingButNotEnforced |
| GLOBAL - 2020 - GRANT - Medium-Risk Users                             | enabledForReportingButNotEnforced |
| GLOBAL - 2040 - GRANT - Terms of Use (All users)                      | enabledForReportingButNotEnforced |
| GLOBAL - 2050 - GRANT - MFA for All Users                             | enabledForReportingButNotEnforced |
| GLOBAL - 2055 - GRANT - Phishing Resistant MFA for Admins             | enabledForReportingButNotEnforced |
| GLOBAL - 2060 - GRANT - Mobile Apps and Desktop Clients               | enabledForReportingButNotEnforced |
| GLOBAL - 2070 - GRANT - Browsers                                      | enabledForReportingButNotEnforced |
| GLOBAL - 2080 - GRANT - Mobile Device Access Requirements             | enabledForReportingButNotEnforced |
| GLOBAL - 3010 - SESSION - Admin Persistence                           | enabledForReportingButNotEnforced |
| GLOBAL - 3020 - SESSION - BYOD Persistence                            | enabledForReportingButNotEnforced |
| GLOBAL - 3030 - SESSION - Register Security Info Requirements         | enabledForReportingButNotEnforced |
| GLOBAL - 3040 - SESSION - Block File Downloads On Unmanaged Devices   | enabledForReportingButNotEnforced |
| GLOBAL - 3050 - SESSION - Require Token Protection                    | enabledForReportingButNotEnforced |
| GLOBAL - 3060 - SESSION - Require Phishing Resistant MFA on PIM       | enabledForReportingButNotEnforced |


## TODO

- Fix Authentication context deletion
- Add CA policies for PAW usage
- Add a local list with tier-0 roles