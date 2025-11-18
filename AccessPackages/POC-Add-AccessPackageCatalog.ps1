<#
.SYNOPSIS
    Create an access package catalog in Entra ID Identity Governance.

.DESCRIPTION
    Educational/POC script for creating catalogs for access packages.
    Demonstrates the New-MgEntitlementManagementCatalog cmdlet.
    
    ⚠️ WARNING: This script is for educational and POC purposes only.
    Not production-ready. Use at your own risk.

.AUTHOR
    Per-Torben Sørensen

.EXAMPLE
    Fill in the required variables at the top of the script, then run it.
#>

# Define country name
$countryName = ""  # Display name - Sample: "Norway", "Sweden", "Denmark"

# Create access package catalog
$catalogParams = @{
    DisplayName = "Location Access - $countryName"
    Description = "Access packages for $countryName location access"
    IsExternallyVisible = $false
    State = "published"
}

New-MgEntitlementManagementCatalog -BodyParameter $catalogParams
