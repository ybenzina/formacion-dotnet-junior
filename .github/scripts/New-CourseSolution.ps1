<#
.SYNOPSIS
    Creates a temporary solution with every .csproj in the branch, for CI.

.DESCRIPTION
    Course exercises live in subfolders (curso/SemanaN/EjercicioM/...), each with its
    own project or solution. The CI needs a single solution at the repository root so
    that SonarScanner for .NET can collect every project between "begin" and "end".

    This script finds every .csproj (ignoring bin, obj, TestResults and .git), creates
    a .slnx (the default solution format since the .NET 10 SDK, the same one the
    CourtConnect challenge builds and analyzes with SonarQube Cloud) and adds the
    projects. Nobody has to maintain a solution by hand: a new exercise is picked up
    as soon as its .csproj is pushed.

    The generated file is ignored by Git (see .gitignore). A solution the student
    keeps in the branch is left untouched and is not used by the CI.

.PARAMETER Root
    Repository root. Defaults to the current folder.

.PARAMETER Name
    Name of the generated solution, without extension. Defaults to CiBuild.

.EXAMPLE
    ./.github/scripts/New-CourseSolution.ps1
    dotnet build CiBuild.slnx
#>
[CmdletBinding()]
param(
    [string]$Root = '.',
    [string]$Name = 'CiBuild'
)

$ErrorActionPreference = 'Stop'

$rootPath = (Resolve-Path -LiteralPath $Root).Path
$solutionPath = Join-Path $rootPath "$Name.slnx"
$excluded = '[\\/](bin|obj|TestResults|\.git|node_modules)[\\/]'

$projects = @(
    Get-ChildItem -LiteralPath $rootPath -Recurse -Filter '*.csproj' -File -Force |
        Where-Object { $_.FullName -notmatch $excluded } |
        Sort-Object FullName
)

# Tells the following workflow steps how many projects there are ("projects" output).
function Set-ProjectsOutput([int]$count) {
    if ($env:GITHUB_OUTPUT) {
        "projects=$count" | Out-File -FilePath $env:GITHUB_OUTPUT -Append -Encoding ascii
    }
}

# A student's integration branch has no projects until the first exercise is merged
# (for example, right after bringing main into it). That is not an error: there is
# nothing to build or analyze, and the workflow skips those steps.
if ($projects.Count -eq 0) {
    Write-Host '::notice::No .csproj found in the branch: nothing to build or analyze.'
    Set-ProjectsOutput 0
    exit 0
}

if (Test-Path -LiteralPath $solutionPath) {
    Remove-Item -LiteralPath $solutionPath -Force
}

dotnet new sln --name $Name --output $rootPath --format slnx
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

# Each project goes into a flat solution folder named after its own directory
# (curso.Semana2.Ejercicio3.src.MyApp.Core). Two projects can only share it if they
# are the same file, so equal project names in different exercises never collide.
# The folder is flat on purpose: "dotnet sln add" checks duplicate project names per
# top-level folder, so nested folders under a common "curso" would reject the second
# MyApp.Core.
$prefixLength = $rootPath.TrimEnd('\', '/').Length + 1
foreach ($project in $projects) {
    $folder = $project.DirectoryName.Substring([Math]::Min($prefixLength, $project.DirectoryName.Length)) -replace '[\\/]', '.'
    if ($folder) {
        dotnet sln $solutionPath add $project.FullName --solution-folder $folder
    }
    else {
        dotnet sln $solutionPath add $project.FullName --in-root
    }
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}

Set-ProjectsOutput $projects.Count
Write-Host "Solution $Name.slnx with $($projects.Count) project(s)."
