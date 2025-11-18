<#
.SYNOPSIS
    Create a Conditional Access policy that allows sign-in from specific locations for a security group.

.DESCRIPTION
    Educational/POC script for creating location-based allow policies in Entra ID.
    Demonstrates the New-MgIdentityConditionalAccessPolicy cmdlet with location conditions.
    
    ⚠️ WARNING: This script is for educational and POC purposes only.
    Not production-ready. Use at your own risk.

.AUTHOR
    Per-Torben Sørensen

.EXAMPLE
    Fill in the required variables at the top of the script, then run it.
#>

# Define policy details
$policyName = ""           # Policy name - Sample: "CA02 - 15 - Users - Location - Allow Norway+Mexico"
$groupId = ""              # Security Group ID - Sample: "83b6978d-0e7b-446e-94c8-56dad6bd6ada"
$locationIds = @("", "")   # Location IDs - Sample: @("160f13f0-0e6a-4ae6-8bd3-2b4b42403abe", "1e751ea9-eb21-47ca-9e18-b00871340ce2")

# Create CA policy allowing access from specified locations for the group
$policyParams = @{
    DisplayName = $policyName
    State = "enabledForReportingButNotEnforced"
    Conditions = @{
        Users = @{
            IncludeGroups = @($groupId)
        }
        Applications = @{
            IncludeApplications = @("All")
        }
        Locations = @{
            IncludeLocations = @("All")
            ExcludeLocations = $locationIds
        }
    }
    GrantControls = @{
        Operator = "OR"
        BuiltInControls = @("block")
    }
}

New-MgIdentityConditionalAccessPolicy -BodyParameter $policyParams
