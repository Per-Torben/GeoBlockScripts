<#
.SYNOPSIS
    End-to-end setup of country exception for Entra ID Conditional Access.

.DESCRIPTION
    Educational/POC script that orchestrates the complete workflow:
    1. Create country-based named location
    2. Create exclusion security group
    3. Add group to CA policy exclusions
    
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
$policyId = ""     # CA Policy ID - Sample: "12345678-1234-1234-1234-123456789012"

# Step 1: Create named location
$locationParams = @{
    "@odata.type" = "#microsoft.graph.countryNamedLocation"
    DisplayName = $countryName
    CountriesAndRegions = @($countryCode.ToUpper())
    IncludeUnknownCountriesAndRegions = $false
}
$location = New-MgIdentityConditionalAccessNamedLocation -BodyParameter $locationParams

# Step 2: Create security group
$groupParams = @{
    DisplayName = "CA-Exclusion-$countryName"
    Description = "Conditional Access exclusion group for users in $countryName"
    MailEnabled = $false
    MailNickname = "CA-Exclusion-$($countryName -replace '\s','')"
    SecurityEnabled = $true
}
$group = New-MgGroup -BodyParameter $groupParams

# Step 3: Add group to policy exclusion
$policy = Get-MgIdentityConditionalAccessPolicy -ConditionalAccessPolicyId $policyId
$excludeGroups = @($policy.Conditions.Users.ExcludeGroups)
$excludeGroups += $group.Id
$policy.Conditions.Users.ExcludeGroups = $excludeGroups

Update-MgIdentityConditionalAccessPolicy -ConditionalAccessPolicyId $policyId -BodyParameter @{
    conditions = $policy.Conditions
}
