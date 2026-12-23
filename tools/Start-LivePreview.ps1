param([int]$Port = 8768)
$ErrorActionPreference = 'Stop'

$docsRepository = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$workspaceRoot = Split-Path $docsRepository -Parent
$previewParent = Split-Path $workspaceRoot -Parent
$previewName = 'MatStream-Docs-Preview-' + (Split-Path $workspaceRoot -Leaf)
$previewRoot = Join-Path $previewParent $previewName
$previewConfig = Join-Path $previewParent ($previewName + '.yml')
$sourceConfig = Join-Path $docsRepository 'mkdocs.yml'
$zensical = Join-Path $docsRepository '.venv-zensical/Scripts/zensical.exe'
if (!(Test-Path -LiteralPath $zensical)) { throw 'Install requirements-docs.txt in .venv-zensical first.' }
New-Item -ItemType Directory -Path $previewRoot -Force | Out-Null

function Update-PreviewConfig {
    # Zensical requires docs and output beneath the configuration's directory.
    # Put that generated configuration above the workspace, never copy the docs.
    $source = [IO.File]::ReadAllText($sourceConfig)
    $repositoryPath = $docsRepository.Replace('\','/')
    $relativeDocs = [IO.Path]::GetRelativePath($previewParent, (Join-Path $docsRepository 'docs')).Replace('\','/')
    $relativeOutput = [IO.Path]::GetRelativePath($previewParent, $previewRoot).Replace('\','/')
    $source = $source.Replace('custom_dir: overrides', "custom_dir: $repositoryPath/overrides")
    $source += "`ndocs_dir: $relativeDocs`nsite_dir: $relativeOutput/site`ncache_dir: $relativeOutput/cache`n"
    [IO.File]::WriteAllText($previewConfig, $source)
}

Update-PreviewConfig
$configStamp = (Get-Item -LiteralPath $sourceConfig).LastWriteTimeUtc
$server = Start-Process -FilePath $zensical -ArgumentList @('serve','--config-file',('"'+$previewConfig+'"'),'--dev-addr',"127.0.0.1:$Port") `
    -WorkingDirectory $previewParent -WindowStyle Hidden -PassThru `
    -RedirectStandardOutput (Join-Path $previewRoot 'serve.out.log') -RedirectStandardError (Join-Path $previewRoot 'serve.err.log')
Write-Host "Live source: $docsRepository"
Write-Host "Preview: http://127.0.0.1:$Port/"
try {
    while (!$server.HasExited) {
        Start-Sleep -Milliseconds 500
        $nextStamp = (Get-Item -LiteralPath $sourceConfig).LastWriteTimeUtc
        if ($nextStamp -ne $configStamp) {
            Update-PreviewConfig
            $configStamp = $nextStamp
        }
        $server.Refresh()
    }
    if ($server.ExitCode -ne 0) { throw "Preview stopped. See $previewRoot/serve.err.log" }
} finally {
    if (!$server.HasExited) { Stop-Process -Id $server.Id }
}
