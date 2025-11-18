<#
.SYNOPSIS
    Create a Conditional Access exclusion security group for a country.

.DESCRIPTION
    Educational/POC script for creating security groups for CA policy exclusions.
    Demonstrates the New-MgGroup cmdlet for Entra ID group management.
    
    ⚠️ WARNING: This script is for educational and POC purposes only.
    Not production-ready. Use at your own risk.

.AUTHOR
    Per-Torben Sørensen

.EXAMPLE
    Fill in the required variables at the top of the script, then run it.
#>

# Define country name
$countryName = ""  # Display name - Sample: "Norway", "Sweden", "Denmark"

# Create security group for country exclusions
$groupParams = @{
    DisplayName = "CA-Exclusion-$countryName"
    Description = "Conditional Access exclusion group for users in $countryName"
    MailEnabled = $false
    MailNickname = "CA-Exclusion-$($countryName -replace '\s','')"
    SecurityEnabled = $true
}

New-MgGroup -BodyParameter $groupParams
