param(
    [string]$JavaFxLib = $env:JAVA_FX_LIB
)

if (-not $JavaFxLib) {
    Write-Host "Set JAVA_FX_LIB to your JavaFX SDK lib folder before running." -ForegroundColor Yellow
    exit 1
}

if (-not (Test-Path 'build')) {
    .\build.ps1 -JavaFxLib $JavaFxLib
}

java --module-path $JavaFxLib --add-modules javafx.controls,javafx.graphics -cp build com.cafes.app.CafeManagementApp
