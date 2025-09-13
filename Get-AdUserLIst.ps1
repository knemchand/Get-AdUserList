# This script retrieves a list of Active Directory users and exports the details to a CSV file.
# It includes error handling to manage potential issues during execution.
try {
    # Import the Active Directory module
    Import-Module ActiveDirectory -ErrorAction Stop

    # Retrieve all AD users with specific properties
    $users = Get-ADUser -Filter * -Property DisplayName, EmailAddress, Department, Title -ErrorAction Stop

    # Select relevant properties for export
    $userList = $users | Select-Object DisplayName, EmailAddress, Department, Title

    # Export the user list to a CSV file
    $outputPath = "C:\ADUserList.csv"
    $userList | Export-Csv -Path $outputPath -NoTypeInformation -ErrorAction Stop

    Write-Host "User list successfully exported to $outputPath"
} catch {
    Write-Error "An error occurred: $_"
}