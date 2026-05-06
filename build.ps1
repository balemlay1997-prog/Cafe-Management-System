param(
    [string]$JavaFxLib = $env:JAVA_FX_LIB
)

if (-not $JavaFxLib) {
    Write-Host "Set JAVA_FX_LIB to your JavaFX SDK lib folder before compiling." -ForegroundColor Yellow
    Write-Host "Example: `$env:JAVA_FX_LIB='C:\javafx-sdk-25\lib'" -ForegroundColor Yellow
    exit 1
}

New-Item -ItemType Directory -Force -Path 'build' | Out-Null
$files = Get-ChildItem -Path 'src' -Recurse -Filter '*.java' | ForEach-Object { $_.FullName }
javac --module-path $JavaFxLib --add-modules javafx.controls,javafx.graphics -d build @files
