$ErrorActionPreference = "Stop"

$readmePath = "./README.md"

# Find all relevant YAML files
$workflowFiles = Get-ChildItem -Path ".github/workflows" -Filter "*.yaml" | Where-Object { $_.Name -notlike "_*" }

foreach ($file in $workflowFiles) {
  $name = [System.IO.Path]::GetFileNameWithoutExtension($file.Name)

  # Generate documentation using actdocs and nest the headings under the workflow heading
  $docs = @(& actdocs generate --omit $file.FullName)
  if ($LASTEXITCODE -ne 0) {
    throw "actdocs failed for $($file.Name)"
  }
  $docs = @($docs | ForEach-Object { $_ -replace "## ", "### " })

  $startMarker = "<!-- actdocs:start:${name} -->"
  $endMarker = "<!-- actdocs:end:${name} -->"

  # Read the entire README content
  $readmeContent = @(Get-Content $readmePath)

  # Find the start and end index of the section to replace
  $startIndex = [Array]::IndexOf($readmeContent, $startMarker)
  $endIndex = [Array]::IndexOf($readmeContent, $endMarker)

  # If the markers are found, replace the content
  if ($startIndex -ge 0 -and $endIndex -gt $startIndex) {
    # Extract the content before and after the section to replace
    $beforeContent = @($readmeContent[0..$startIndex])
    $afterContent = @($readmeContent[$endIndex..($readmeContent.Length - 1)])

    # Create the new content with the replaced section
    $newContent = $beforeContent + $docs + @("") + $afterContent

    # Write the new content back to the README file
    ($newContent -Join "`n") + "`n" | Set-Content $readmePath -Encoding UTF8 -NoNewline
  }
  else {
    Write-Warning "Markers for '${name}' not found in ${readmePath}"
  }
}

exit 0
