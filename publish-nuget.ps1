$directory = "build"
$nugetApiKey = $env:API_KEY
$nugetSource = "https://nuget.pkg.github.com/airsphere-gmbh/index.json"

dotnet pack SimpleIdServer.IdServer.Host.slnx -o $directory

Write-Host $nugetApiKey

if (Test-Path -Path $directory) {
    $packages = Get-ChildItem -Path $directory -Filter *.nupkg

    if ($packages.Count -gt 0) {
        foreach ($package in $packages) {
            Write-Host "Publication of package: $($package.FullName)"
            dotnet nuget push $package.FullName -k $nugetApiKey -s $nugetSource
        }
		
        Write-Host "All packages have been published successfully."
    }
    else {
        Write-Host "No NuGet package found in the specified directory."
    }
} else {
    Write-Host "The specified directory does not exist."
}