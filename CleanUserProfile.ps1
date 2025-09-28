param(
    [Parameter(Mandatory=$true)]
    [string]$Username
)

# Function to delete the user profile
function Remove-UserProfile {
    param([string]$User)

    $localPath = "C:\Users\$User"
    
    if (Test-Path $localPath) {
        Write-Host "Locating and deleting profile for user: $User"
        
        # Get the user profile WMI object and remove it (handles registry and folder cleanup)
        Get-WmiObject -Class Win32_UserProfile | 
        Where-Object { $_.LocalPath -eq $localPath } | 
        Remove-WmiObject -ErrorAction SilentlyContinue
        
        # Force delete the user folder if remnants remain
        Remove-Item -Path $localPath -Recurse -Force -ErrorAction SilentlyContinue
        
        Write-Host "User profile deleted."
    } else {
        Write-Host "No profile found for user: $User"
    }
}

# Function to wipe free space on the drive (makes deleted data unrecoverable)
function Wipe-FreeSpace {
    param([string]$Drive = "C:\")
    
    Write-Host "Wiping free space on $Drive to prevent forensic recovery. This may take a while..."
    # Use cipher to overwrite free space with 3 passes (0x00, 0xFF, random)
    Start-Process -FilePath "cipher.exe" -ArgumentList "/w:$Drive" -NoNewWindow -Wait
    Write-Host "Free space wipe completed."
}

# Main execution
try {
    Remove-UserProfile -User $Username
    Wipe-FreeSpace -Drive "C:\"
    Write-Host "Cleanup completed successfully. The laptop is now clean of the user's history."
} catch {
    Write-Host "An error occurred: $_"
}