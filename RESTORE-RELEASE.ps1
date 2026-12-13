# Reconstruct the v1.4.0 release archive from its ordered binary parts.
$ErrorActionPreference = "Stop"

$releaseDir = Join-Path $PSScriptRoot "releases/v1.4.0"
$archiveName = "frontend-3d-design-architect-v1.4.0.tar.xz"
$archivePath = Join-Path $releaseDir $archiveName
$expectedLength = 85140
$expectedSha256 = "a8183ae35c4ecda2335291c89bc8c560644be2fa2977e5982eee214dc5b63cca"

$partPaths = 0..14 | ForEach-Object {
    Join-Path $releaseDir ("{0}.part{1:D2}" -f $archiveName, $_)
}
$missing = @($partPaths | Where-Object { -not (Test-Path -LiteralPath $_ -PathType Leaf) })
if ($missing.Count -gt 0) {
    throw "Missing $($missing.Count) archive part(s): $($missing -join ', ')"
}

$stream = [System.IO.File]::Open(
    $archivePath,
    [System.IO.FileMode]::Create,
    [System.IO.FileAccess]::Write,
    [System.IO.FileShare]::None
)
try {
    foreach ($part in $partPaths) {
        $bytes = [System.IO.File]::ReadAllBytes($part)
        $stream.Write($bytes, 0, $bytes.Length)
    }
}
finally {
    $stream.Dispose()
}

$actualLength = (Get-Item -LiteralPath $archivePath).Length
if ($actualLength -ne $expectedLength) {
    throw "Archive length mismatch: expected $expectedLength bytes, got $actualLength."
}

$actualSha256 = (Get-FileHash -LiteralPath $archivePath -Algorithm SHA256).Hash.ToLowerInvariant()
if ($actualSha256 -ne $expectedSha256) {
    throw "Archive SHA-256 mismatch. Expected $expectedSha256, got $actualSha256."
}

Write-Host "Release archive reconstructed and verified:"
Write-Host $archivePath
Write-Host "Length: $actualLength bytes"
Write-Host "SHA-256: $actualSha256"
