$ErrorActionPreference = 'Stop'
Set-Location (Split-Path $PSScriptRoot -Parent)
function Check { if ($LASTEXITCODE -ne 0) { throw "Command failed: $LASTEXITCODE" } }
New-Item -ItemType Directory -Force stage | Out-Null
$nodeZip = Join-Path $env:RUNNER_TEMP 'netfusion-node.zip'
Invoke-WebRequest 'https://nodejs.org/dist/v22.22.0/node-v22.22.0-win-x64.zip' -OutFile $nodeZip
if ((Get-FileHash $nodeZip -Algorithm SHA256).Hash.ToLower() -ne 'c97fa376d2becdc8863fcd3ca2dd9a83a9f3468ee7ccf7a6d076ec66a645c77a') { throw 'Node runtime hash mismatch' }
$expanded = Join-Path $env:RUNNER_TEMP 'netfusion-node'
Expand-Archive $nodeZip $expanded -Force
New-Item -ItemType Directory -Force stage/node | Out-Null
Copy-Item "$expanded/node-v22.22.0-win-x64/node.exe","$expanded/node-v22.22.0-win-x64/LICENSE" stage/node
$py = python -c "import sys;print(sys.base_prefix)"
New-Item -ItemType Directory -Force stage/python | Out-Null
foreach ($directory in @('DLLs','Lib')) {
  Copy-Item "$py/$directory" stage/python -Recurse -Force
}
Get-ChildItem $py -File | Where-Object { $_.Name -match '^(python(w|3)?\.exe|python[0-9]*\.dll|vcruntime.*\.dll|LICENSE.*|NEWS.*)$' } | Copy-Item -Destination stage/python -Force
if (Test-Path stage/python/Lib/site-packages) { Remove-Item stage/python/Lib/site-packages -Recurse -Force }
if (Test-Path stage/python/Lib/test) { Remove-Item stage/python/Lib/test -Recurse -Force }
New-Item -ItemType Directory -Force stage/python/Lib/site-packages | Out-Null
python -m pip install --disable-pip-version-check --target stage/python/Lib/site-packages -r backend/requirements-desktop.txt
Check
Push-Location frontend
$env:DATABASE_URL='mysql://build:build@127.0.0.1:3306/build'
$env:NEXT_PUBLIC_AGENT_URL='/__agent'
$env:NEXTAUTH_SECRET='build-only-not-runtime'
npm ci
Check
npx prisma generate
Check
npm run check:ts
Check
npm run test
Check
npm run build
Check
$manifest=Get-Content .next/server/app-paths-manifest.json -Raw | ConvertFrom-Json -AsHashtable
foreach($route in @('/api/desktop-internal/ready/route','/api/desktop-internal/session/route')) {
  if (!$manifest.ContainsKey($route)) { throw "Private desktop API route missing from actual Next build: $route" }
}
if (Test-Path .next/cache) { Remove-Item .next/cache -Recurse -Force }
Pop-Location
Push-Location backend
$env:DATABASE_URL='postgresql://build:build@127.0.0.1:5432/build'
$env:LEGACY_DATABASE_URL='file:./build.db'
npm ci
Check
npm run generate
Check
npm run generate:legacy
Check
npm run build
Check
New-Item -ItemType Directory -Force dist/generated | Out-Null
Copy-Item src/generated/sqlite-client dist/generated/sqlite-client -Recurse -Force
Pop-Location
New-Item -ItemType Directory -Force stage/frontend,stage/backend | Out-Null
foreach($item in @('.next','node_modules','package.json','next.config.mjs','prisma','desktop-mysql','public')) {
 if (Test-Path "frontend/$item") { Copy-Item "frontend/$item" stage/frontend -Recurse -Force }
}
foreach($item in @('api','core','services','netfusion_collectors','repositories','analysis','models','utils','main.py','desktop_entry.py','node_modules','package.json','dist','prisma','legacy-prisma','desktop-postgres')) {
 if(Test-Path "backend/$item"){ Copy-Item "backend/$item" stage/backend -Recurse -Force }
}
Get-ChildItem backend -Directory | Where-Object { (Test-Path "$($_.FullName)/__init__.py") -and !(Test-Path "stage/backend/$($_.Name)") } | ForEach-Object { Copy-Item $_.FullName stage/backend -Recurse -Force }
Get-ChildItem backend -File -Filter '*.py' | Where-Object { $_.Name -notmatch '^(test|debug|verify|check|scratch)' } | Copy-Item -Destination stage/backend -Force
Get-ChildItem stage -Directory -Recurse -Filter '__pycache__' | Remove-Item -Recurse -Force
