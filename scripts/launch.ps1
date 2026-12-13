$ErrorActionPreference = 'Stop'
Set-Location (Join-Path $PSScriptRoot '..')
function Step($message) { Write-Host "`n=== $message ===" -ForegroundColor Cyan }
function AskYes($question) { (Read-Host "$question (type YES to confirm)") -ceq 'YES' }
function RequireCommand($name, $installUrl) {
  if (-not (Get-Command $name -ErrorAction SilentlyContinue)) { throw "Missing $name. Install from $installUrl" }
}
Step 'Version 0.94 public launch'
Write-Host 'This will publish project files publicly. Apache-2.0 permits forks and commercial use.'
Write-Host 'You control the official repository, but forks are independent.'
if (-not (AskYes 'Continue with setup?')) { exit 0 }
RequireCommand 'git' 'https://git-scm.com/download/win'
RequireCommand 'gh' 'https://cli.github.com/'
& gh auth status
if ($LASTEXITCODE -ne 0) { & gh auth login -h github.com -p https -w; if ($LASTEXITCODE -ne 0) { throw 'Login failed' } }
$owner = (& gh api user --jq '.login' | Select-Object -First 1)
if ($LASTEXITCODE -ne 0 -or -not $owner) { throw 'Could not identify GitHub account' }
$owner = $owner.Trim()
$repo = Read-Host 'Repository name [version-094-hockey]'
if ([string]::IsNullOrWhiteSpace($repo)) { $repo = 'version-094-hockey' }
if ($repo -notmatch '^[A-Za-z0-9_.-]+$') { throw 'Invalid repository name' }
$repoFull = "$owner/$repo"
Step "Publication plan: $repoFull"
Write-Host "Repository: https://github.com/$repoFull"
Write-Host "Hub after deployment: https://$($owner.ToLowerInvariant()).github.io/$repo/"
if (-not (AskYes "PUBLISH $repoFull as PUBLIC open-source project?")) { exit 0 }
# Avoid 'gh repo view' for a missing repo: Windows PowerShell 5.1 can treat its stderr as a terminating error.
# Listing the owner's repos is safe for a repo that has not been created yet.
$existingNames = @(& gh repo list $owner --limit 1000 --json name --jq '.[].name')
if ($LASTEXITCODE -ne 0) { throw 'Could not check existing repositories. No publication attempted.' }
if ($existingNames -contains $repo) { throw "Repository $repoFull already exists. Refusing to overwrite." }
if (Test-Path '.git') { throw 'This folder already contains a .git directory. Refusing to overwrite history.' }
Step 'Initialize Git and create first commit'
& git init -b main; if ($LASTEXITCODE -ne 0) { throw 'git init failed' }
& git add .; if ($LASTEXITCODE -ne 0) { throw 'git add failed' }
& git -c "user.name=$owner" -c "user.email=$owner@users.noreply.github.com" commit -m 'Initial public Version 0.94 launch'
if ($LASTEXITCODE -ne 0) { throw 'git commit failed' }
Step 'Create public GitHub repository and push'
& gh repo create $repoFull --public --source . --remote origin --push --description 'Version 0.94 - open-source browser arcade hockey, community-developed'
if ($LASTEXITCODE -ne 0) { throw 'GitHub repository creation or push failed. Check GitHub before rerunning.' }
Step 'Configure GitHub Pages'
$tmp = [System.IO.Path]::GetTempFileName()
try {
  [System.IO.File]::WriteAllText($tmp, '{"build_type":"workflow"}')
  # API failure is non-fatal, but should not terminate Windows PowerShell on stderr.
  $oldPreference = $ErrorActionPreference; $ErrorActionPreference = 'Continue'
  try { & gh api -X POST "repos/$repoFull/pages" -H 'Accept: application/vnd.github+json' --input $tmp; $pagesCode = $LASTEXITCODE }
  finally { $ErrorActionPreference = $oldPreference }
  if ($pagesCode -ne 0) { Write-Host 'Configure Pages manually: Settings > Pages > Source: GitHub Actions.' -ForegroundColor Yellow }
} finally { Remove-Item $tmp -ErrorAction SilentlyContinue }
Step 'Attempt main branch protection'
$protection = '{"required_status_checks":null,"enforce_admins":true,"required_pull_request_reviews":{"dismiss_stale_reviews":true,"required_approving_review_count":1},"restrictions":null}'
$tmp = [System.IO.Path]::GetTempFileName()
try {
  [System.IO.File]::WriteAllText($tmp, $protection)
  $oldPreference = $ErrorActionPreference; $ErrorActionPreference = 'Continue'
  try { & gh api -X PUT "repos/$repoFull/branches/main/protection" -H 'Accept: application/vnd.github+json' --input $tmp; $protectCode = $LASTEXITCODE }
  finally { $ErrorActionPreference = $oldPreference }
  if ($protectCode -ne 0) { Write-Host 'Branch protection not enabled. Configure Settings > Rules > Rulesets.' -ForegroundColor Yellow }
} finally { Remove-Item $tmp -ErrorAction SilentlyContinue }
Step 'Set up optional AI review label'
& gh label create ai-review -R $repoFull --description 'Request optional AI-assisted issue triage' --color BFDADC --force
if ($LASTEXITCODE -ne 0) { Write-Host 'AI label could not be created.' -ForegroundColor Yellow }
Write-Host 'AI analysis requires a separate paid API key; it is optional.'
if (AskYes 'Set OPENAI_API_KEY in encrypted GitHub secrets now?') {
  & gh secret set OPENAI_API_KEY -R $repoFull
  if ($LASTEXITCODE -ne 0) { Write-Host 'Secret not set.' -ForegroundColor Yellow }
}
Step 'Launch script finished'
Write-Host "Repository: https://github.com/$repoFull" -ForegroundColor Green
Write-Host "Hub (after Actions deploy): https://$($owner.ToLowerInvariant()).github.io/$repo/" -ForegroundColor Green
Write-Host 'Check Actions to verify hosting. Public launch and human testing are not yet verified.'
Start-Process "https://github.com/$repoFull/actions"
