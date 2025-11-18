<#
.SYNOPSIS
    Create a self-service assignment policy for an Entra ID access package.

.DESCRIPTION
    Educational/POC script for creating assignment policies with approval workflows.
    Demonstrates the New-MgEntitlementManagementAssignmentPolicy cmdlet.
    
    ⚠️ WARNING: This script is for educational and POC purposes only.
    Not production-ready. Use at your own risk.

.AUTHOR
    Per-Torben Sørensen

.EXAMPLE
    Fill in the required variables at the top of the script, then run it.
#>

# Define IDs
$accessPackageId = ""  # Access Package ID - Sample: "12345678-1234-1234-1234-123456789012"
$approverUserId = ""   # Approver User ID - Sample: "root@domain.com"
$durationInDays = 14   # Duration in days

# Create self-service assignment policy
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
        enableTargetsToSelfUpdateAccess = $false
        allowCustomAssignmentSchedule = $true
    }
    RequestApprovalSettings = @{
        isApprovalRequiredForAdd = $true
        isApprovalRequiredForUpdate = $false
        isRequestorJustificationRequired = $true
        stages = @(
            @{
                durationBeforeAutomaticDenial = "P7D"
                isApproverJustificationRequired = $false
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
        id = $accessPackageId
    }
}

New-MgEntitlementManagementAssignmentPolicy -BodyParameter $policyParams
