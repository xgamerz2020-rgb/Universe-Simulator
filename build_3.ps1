# Clear screen     
Clear-Host

# Compile all source files across subdirectories
g++ -std=c++20 `
    src/main.cpp `
    src/Planets/planet.cpp `
    src/windows/Camera.cpp `
    src/windows/window.cpp `
    src/Planets/celestial.cpp `
    src/Physics/Planets/planethandler.cpp src/windows/plane.cpp `
    -o Universe-Simulator.exe `
    -I"include" `
    -I"C:\raylib-6.2_win64_mingw-w64\include" `
    -L"C:\raylib-6.2_win64_mingw-w64\lib" `
    -lraylib -lopengl32 -lgdi32 -lwinmm

# Run if compilation succeeds
if ($LASTEXITCODE -eq 0) {
    Write-Host "Compilation successful! Running Universe-Simulator.exe..." -ForegroundColor Green
    .\Universe-Simulator.exe
} else {
    Write-Host "Compilation failed." -ForegroundColor Red
}

# PlayStation 1