
resource "azuread_named_location" "named_location_allowed_countries" {
  display_name = "Allowed Countries"
  country {
    countries_and_regions = [
      local.countries["Albania"],
      local.countries["Andorra"],
      local.countries["Armenia"],
      local.countries["Austria"],
      local.countries["Azerbaijan"],
      local.countries["Belarus"],
      local.countries["Belgium"],
      local.countries["Bosnia and Herzegovina"],
      local.countries["Bulgaria"],
      local.countries["Croatia"],
      local.countries["Cyprus"],
      local.countries["Czechia"],
      local.countries["Denmark"],
      local.countries["Estonia"],
      local.countries["Finland"],
      local.countries["France"],
      local.countries["Georgia"],
      local.countries["Germany"],
      local.countries["Greece"],
      local.countries["Hungary"],
      local.countries["Iceland"],
      local.countries["Ireland"],
      local.countries["Italy"],
      local.countries["Kazakhstan"],
      local.countries["Kosovo"],
      local.countries["Latvia"],
      local.countries["Liechtenstein"],
      local.countries["Lithuania"],
      local.countries["Luxembourg"],
      local.countries["Malta"],
      local.countries["Moldova (the Republic of)"],
      local.countries["Monaco"],
      local.countries["Montenegro"],
      local.countries["Netherlands (the)"],
      local.countries["Republic of North Macedonia"],
      local.countries["Norway"],
      local.countries["Poland"],
      local.countries["Portugal"],
      local.countries["Romania"],
      local.countries["San Marino"],
      local.countries["Serbia"],
      local.countries["Slovakia"],
      local.countries["Slovenia"],
      local.countries["Spain"],
      local.countries["Sweden"],
      local.countries["Switzerland"],
      local.countries["Turkey"],
      local.countries["United Kingdom of Great Britain and Northern Ireland (the)"],
      local.countries["Holy See (the)"],
    ]
    include_unknown_countries_and_regions = false
  }
}

resource "azuread_named_location" "named_location_blocked_countries" {
  display_name = "Blocked Countries"
  country {
    countries_and_regions = [
      local.countries["Russian Federation (the)"],
      local.countries["China"],
      local.countries["Ukraine"],
      local.countries["Korea (the Democratic People's Republic of)"],
      local.countries["Iran (Islamic Republic of)"]
    ]
    include_unknown_countries_and_regions = false
  }
}

resource "azuread_named_location" "named_location_office_network" {
  display_name = "Office Network"
  ip {
    ip_ranges = local.ip_ranges["office_network"]
    trusted   = true
  }
}

resource "azuread_named_location" "named_location_service_accounts" {
  display_name = "Service Accounts Allowed IPs"
  ip {
    ip_ranges = local.ip_ranges["office_network"]
    trusted   = true
  }
}
