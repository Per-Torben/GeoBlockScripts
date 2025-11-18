<#
.SYNOPSIS
    Create an access package in an Entra ID catalog.

.DESCRIPTION
    Educational/POC script for creating access packages in Identity Governance.
    Demonstrates the New-MgEntitlementManagementAccessPackage cmdlet.
    
    ⚠️ WARNING: This script is for educational and POC purposes only.
    Not production-ready. Use at your own risk.

.AUTHOR
    Per-Torben Sørensen

.EXAMPLE
    Fill in the required variables at the top of the script, then run it.
#>

# Define IDs
$catalogId = ""    # Catalog ID - Sample: "a1a1a1a1-b2b2-c3c3-d4d4-e5e5e5e5e5e5"
$countryName = ""  # Display name - Sample: "Norway", "Sweden", "Denmark"

# Create access package
$packageParams = @{
    DisplayName = "Location Access - $countryName"
    Description = "Self-service access to CA-Exclusion-$countryName security group"
    Catalog = @{ id = $catalogId }
    IsHidden = $false
}

New-MgEntitlementManagementAccessPackage -BodyParameter $packageParams
