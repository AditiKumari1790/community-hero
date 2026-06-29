# Community Hero — First-time setup
# Run from project root in PowerShell

Write-Host "Setting up Community Hero..." -ForegroundColor Green

flutter create --org com.communityhero .
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

flutter pub get
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

if (-not (Test-Path .git)) {
    git init
    git add .
    git commit -m "Initial commit: Community Hero Flutter app"
}

dart format lib/
flutter analyze

Write-Host "Setup complete! Run: flutter run --dart-define=GEMINI_API_KEY=your_key" -ForegroundColor Green
