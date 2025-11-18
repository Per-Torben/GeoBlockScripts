<#
.SYNOPSIS
    Create a country-based named location in Entra ID Conditional Access.

.DESCRIPTION
    Educational/POC script for creating named locations based on country codes.
    Demonstrates the New-MgIdentityConditionalAccessNamedLocation cmdlet.
    
    ⚠️ WARNING: This script is for educational and POC purposes only.
    Not production-ready. Use at your own risk.

.AUTHOR
    Per-Torben Sørensen

.EXAMPLE
    Fill in the required variables at the top of the script, then run it.
#>

# Define country details
$countryCode = ""  # Two-letter ISO code - Sample: "NO", "SE", "DK"
$countryName = ""  # Display name - Sample: "Norway", "Sweden", "Denmark"

# Create named location for country
$locationParams = @{
    "@odata.type" = "#microsoft.graph.countryNamedLocation"
    DisplayName = $countryName
    CountriesAndRegions = @($countryCode.ToUpper())
    IncludeUnknownCountriesAndRegions = $false
}

New-MgIdentityConditionalAccessNamedLocation -BodyParameter $locationParams
