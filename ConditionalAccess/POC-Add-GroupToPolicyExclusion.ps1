<#
.SYNOPSIS
    Add a security group as an exclusion to an Entra ID Conditional Access policy.

.DESCRIPTION
    Educational/POC script for modifying CA policy exclusions.
    Demonstrates the Update-MgIdentityConditionalAccessPolicy cmdlet.
    
    ⚠️ WARNING: This script is for educational and POC purposes only.
    Not production-ready. Use at your own risk.

.AUTHOR
    Per-Torben Sørensen

.EXAMPLE
    Fill in the required variables at the top of the script, then run it.
#>

# Define IDs
$policyId = ""  # CA Policy ID - Sample: "12345678-1234-1234-1234-123456789012"
$groupId = ""   # Group Object ID - Sample: "87654321-4321-4321-4321-210987654321"

# Get current policy
$policy = Get-MgIdentityConditionalAccessPolicy -ConditionalAccessPolicyId $policyId

# Add group to exclusions
$excludeGroups = @($policy.Conditions.Users.ExcludeGroups)
$excludeGroups += $groupId
$policy.Conditions.Users.ExcludeGroups = $excludeGroups

# Update policy
Update-MgIdentityConditionalAccessPolicy -ConditionalAccessPolicyId $policyId -BodyParameter @{
    conditions = $policy.Conditions
}
