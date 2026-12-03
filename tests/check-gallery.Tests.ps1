# Pester 5. Run: Import-Module Pester -MinimumVersion 5.0 -MaximumVersion 5.99; Invoke-Pester tests
BeforeAll {
  $script:Check = (Resolve-Path (Join-Path $PSScriptRoot '../tools/check-gallery.ps1')).Path
  $script:Pkg = (Resolve-Path (Join-Path $PSScriptRoot '../tools/check-package.ps1')).Path

  function New-Repo {
    $d = Join-Path ([IO.Path]::GetTempPath()) ("cg-" + [guid]::NewGuid().ToString('N').Substring(0, 8))
    New-Item -ItemType Directory -Path (Join-Path $d 'tools') -Force | Out-Null
    Copy-Item $script:Check, $script:Pkg (Join-Path $d 'tools')
    Push-Location $d
    git init -q -b main
    git config user.email 't@t'; git config user.name 't'
    Set-Content README.md '# gallery'
    git add -A; git commit -q -m base
    git checkout -q -b pr
    Pop-Location
    $d
  }
  function Invoke-Check([string]$repo, [string]$file, [string]$text) {
    Push-Location $repo
    $p = Join-Path $repo $file
    New-Item -ItemType Directory -Path (Split-Path $p) -Force | Out-Null
    Set-Content -LiteralPath $p -Value $text
    git add -A; git commit -q -m change
    $out = & pwsh -NoProfile -File tools/check-gallery.ps1 -Base main 2>&1
    $code = $LASTEXITCODE
    Pop-Location
    [pscustomobject]@{ Code = $code; Out = ($out -join "`n") }
  }
}

Describe 'check-gallery' {
  BeforeEach { $script:R = New-Repo }
  AfterEach { Remove-Item $script:R -Recurse -Force -ErrorAction SilentlyContinue }

  It 'passes a clean doc change' {
    (Invoke-Check $R 'docs/note.md' 'A clean line about the Contoso master.').Code | Should -Be 0
  }
  It 'fails on a GitHub token and does not echo it' {
    $tok = 'ghp_' + ('a' * 36)
    $r = Invoke-Check $R 'docs/note.md' "token $tok"
    $r.Code | Should -Be 1
    $r.Out | Should -Match 'GitHub token'
    $r.Out | Should -Not -Match $tok
  }
  It 'fails on a workspace URL' {
    (Invoke-Check $R 'docs/note.md' 'https://app.powerbi.com/groups/abc/reports').Code | Should -Be 1
  }
  It 'fails on a local disk path' {
    (Invoke-Check $R 'docs/note.md' 'saved in D:\MIS-REPO\x').Code | Should -Be 1
  }
  It 'fails on a local path written with forward slashes' {
    (Invoke-Check $R 'Foo/Metric.tmdl' 'annotation HtmlStudio_Template = C:/Users/ABC~1/AppData/Local/Temp/x.html').Code | Should -Be 1
  }
  It 'fails on a short 8.3 user folder' {
    (Invoke-Check $R 'docs/note.md' 'see /Users/ABC~1/notes').Code | Should -Be 1
  }
  It 'fails on the internal library name' {
    $r = Invoke-Check $R 'Foo/foo.dax' "`u{56}EDA_Format = 1"
    $r.Code | Should -Be 1
    $r.Out | Should -Match 'internal library name'
  }
  It 'fails on the old function name of the master model (issue #17)' {
    (Invoke-Check $R 'Foo/model.tmdl' "expression `u{56}EDAFXChangeType =").Code | Should -Be 1
  }
  It 'allows the neutral function name of the master model' {
    (Invoke-Check $R 'Foo/model.tmdl' 'expression ChangeTypeFxNoErrors =').Code | Should -Be 0
  }
  It 'fails on a personal e-mail' {
    (Invoke-Check $R 'docs/a.md' ('mail ' + 'someone' + '@gmail.com')).Code | Should -Be 1
  }
  It 'allows the site contact address' {
    (Invoke-Check $R 'docs/b.md' ('mail hola' + '@csalcedodatabi.com')).Code | Should -Be 0
  }
  It 'reports the real line of the file, not the count of added lines' {
    Push-Location $R
    Set-Content docs.md (1..20 | ForEach-Object { "line $_" }); git add -A; git commit -q -m seed
    git checkout -q main; git merge -q pr; git checkout -q pr
    $c = Get-Content docs.md; $c[2] = 'changed'; $c[14] = 'saved in D:\MIS-REPO\x'; Set-Content docs.md $c
    git add -A; git commit -q -m change
    $out = (& pwsh -NoProfile -File tools/check-gallery.ps1 -Base main 2>&1) -join "`n"
    Pop-Location
    $out | Should -Match 'docs\.md:15: local path'
  }
  It 'fails on a .env file' {
    # Forced add: a global gitignore may hide .env, but a contributor's PR can still carry one.
    Push-Location $R
    Set-Content .env 'A=1'; git add -f .env; git commit -q -m env
    & pwsh -NoProfile -File tools/check-gallery.ps1 -Base main *> $null
    $code = $LASTEXITCODE
    Pop-Location
    $code | Should -Be 1
  }
  It 'fails on an unreadable zip' {
    $r = Invoke-Check $R 'Foo.zip' 'not a zip'
    $r.Code | Should -Be 1
    $r.Out | Should -Match 'not a readable zip'
  }
  It 'scans every tracked file with -All' {
    Push-Location $R
    Set-Content old.md 'https://app.powerbi.com/groups/abc'; git add -A; git commit -q -m old
    git checkout -q main; git merge -q pr; git checkout -q pr
    & pwsh -NoProfile -File tools/check-gallery.ps1 -Base main *> $null; $diff = $LASTEXITCODE
    & pwsh -NoProfile -File tools/check-gallery.ps1 -All *> $null; $all = $LASTEXITCODE
    Pop-Location
    $diff | Should -Be 0
    $all | Should -Be 1
  }
  It 'fails on a Desktop local settings file' {
    (Invoke-Check $R 'Foo/pbip/Foo.Report/.pbi/localSettings.json' '{}').Code | Should -Be 1
  }
  It 'fails on invalid JSON' {
    (Invoke-Check $R 'docs/x.json' '{ "a": ').Code | Should -Be 1
  }
  It 'scans text entries inside a changed zip' {
    Push-Location $R
    $src = Join-Path $R 'zsrc'; New-Item -ItemType Directory $src | Out-Null
    Set-Content (Join-Path $src 'm.tmdl') 'source = "https://app.powerbi.com/groups/x"'
    Compress-Archive -Path "$src/*" -DestinationPath (Join-Path $R 'Foo.zip')
    Remove-Item $src -Recurse
    git add -A; git commit -q -m zip
    & pwsh -NoProfile -File tools/check-gallery.ps1 -Base main *> $null
    $code = $LASTEXITCODE
    Pop-Location
    $code | Should -Be 1
  }
  It 'runs check-package on a touched visual folder' {
    # A visual folder (has pbip/) without preview.png nor README cell must fail.
    $r = Invoke-Check $R 'Foo/pbip/Foo.Report/definition/report.json' '{"publicCustomVisuals": []}'
    $r.Code | Should -Be 1
    $r.Out | Should -Match 'check-package'
  }
}
