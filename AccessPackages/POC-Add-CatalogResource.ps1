<#
.SYNOPSIS
    Add a security group as a resource to an Entra ID access package catalog.

.DESCRIPTION
    Educational/POC script for adding groups to catalogs in Entra Identity Governance.
    Demonstrates the New-MgEntitlementManagementResourceRequest cmdlet.
    
    ⚠️ WARNING: This script is for educational and POC purposes only.
    Not production-ready. Use at your own risk.

.AUTHOR
    Per-Torben Sørensen

.EXAMPLE
    Fill in the required variables at the top of the script, then run it.
#>

# Define IDs
$catalogId = ""     # Catalog ID - Sample: "a1a1a1a1-b2b2-c3c3-d4d4-e5e5e5e5e5e5"
$groupObjectId = "" # Group Object ID - Sample: "a1a1a1a1-2b2b-3c3c-4d4d-5e5e5e5e5e5e"

# Add the group as a resource to the catalog
$params = @{
    requestType = "adminAdd"
    resource = @{
        originId = $groupObjectId
        originSystem = "AadGroup"
    }
    catalog = @{
        id = $catalogId
    }
}

New-MgEntitlementManagementResourceRequest -BodyParameter $params
