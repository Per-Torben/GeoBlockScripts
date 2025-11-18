<#
.SYNOPSIS
    End-to-end setup of access package for location-based access in Entra ID.

.DESCRIPTION
    Educational/POC script that orchestrates the complete workflow:
    1. Create access package catalog
    2. Add security group as catalog resource
    3. Create access package
    4. Create self-service assignment policy with approval
    
    ⚠️ WARNING: This script is for educational and POC purposes only.
    Not production-ready. Use at your own risk.

.AUTHOR
    Per-Torben Sørensen

.EXAMPLE
    Fill in the required variables at the top of the script, then run it.
#>

# Define parameters
$countryName = ""      # Display name - Sample: "Norway", "Sweden", "Denmark"
$groupObjectId = ""    # Group Object ID - Sample: "a1a1a1a1-2b2b-3c3c-4d4d-5e5e5e5e5e5e"
$approverUserId = ""   # Approver User ID - Sample: "root@domain.com"
$durationInDays = 14   # Duration in days

# Step 1: Create catalog
$catalogParams = @{
    DisplayName = "Location Access - $countryName"
    Description = "Access packages for $countryName location access"
    IsExternallyVisible = $false
    State = "published"
}
$catalog = New-MgEntitlementManagementCatalog -BodyParameter $catalogParams

# Step 2: Add group to catalog
$resourceRequest = @{
    requestType = "adminAdd"
    resource = @{
        originId = $groupObjectId
        originSystem = "AadGroup"
    }
    catalog = @{
        id = $catalog.Id
    }
}
New-MgEntitlementManagementResourceRequest -BodyParameter $resourceRequest

# Step 3: Create access package
$packageParams = @{
    DisplayName = "Location Access - $countryName"
    Description = "Self-service access to CA-Exclusion-$countryName security group"
    Catalog = @{ id = $catalog.Id }
    IsHidden = $false
}
$accessPackage = New-MgEntitlementManagementAccessPackage -BodyParameter $packageParams

# Step 4: Create assignment policy
$policyParams = @{
    DisplayName = "Self-Service Request Policy"
    Description = "Users can request access with approval required"
    AllowedTargetScope = "allMemberUsers"
    Expiration = @{
        type = "afterDuration"
        duration = "P$($durationInDays)D"
    }
    RequestorSettings = @{
        enableTargetsToSelfAddAccess = $true
        enableTargetsToSelfRemoveAccess = $true
        allowCustomAssignmentSchedule = $true
    }
    RequestApprovalSettings = @{
        isApprovalRequiredForAdd = $true
        isRequestorJustificationRequired = $true
        stages = @(
            @{
                durationBeforeAutomaticDenial = "P7D"
                primaryApprovers = @(
                    @{
                        "@odata.type" = "#microsoft.graph.singleUser"
                        userId = $approverUserId
                    }
                )
            }
        )
    }
    AccessPackage = @{
        id = $accessPackage.id
    }
}
New-MgEntitlementManagementAssignmentPolicy -BodyParameter $policyParams
