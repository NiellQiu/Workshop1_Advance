# Build Instructions

## Build Options

### Option 1: Visual Studio (Recommended for Windows)

```cmd
# Open Developer Command Prompt for VS 2022
cd C:\path\to\DesignerRetailSystem
mkdir build
cd build

# Generate Visual Studio solution
cmake .. -G "Visual Studio 17 2022" -A x64

# Build
cmake --build . --config Release

# Run
cd Release
DesignerRetailSystem.exe
```

### Option 2: MinGW (Alternative for Windows)

```cmd
# Ensure MinGW is in PATH
cd C:\path\to\DesignerRetailSystem
mkdir build
cd build

# Generate Makefiles
cmake .. -G "MinGW Makefiles" -DCMAKE_BUILD_TYPE=Release

# Build
mingw32-make

# Run
DesignerRetailSystem.exe
```

### Option 3: Linux

```bash
# Install dependencies first
sudo apt-get update
sudo apt-get install build-essential cmake libmysqlcppconn-dev libssl-dev

# Build
cd /path/to/DesignerRetailSystem
mkdir build
cd build
cmake ..
make

# Run
./DesignerRetailSystem
```

## Build Configurations

### Debug Build (with symbols)
```cmd
cmake --build . --config Debug
```

### Release Build (optimized)
```cmd
cmake --build . --config Release
```

### Clean Build
```cmd
# Windows
cmake --build . --config Release --clean-first

# Linux
make clean
make
```

## Compiler Flags

The CMakeLists.txt uses:
- `-Wall -Wextra -Wpedantic`: Enable all warnings
- `-O3`: Maximum optimization for Release
- `-g -O0`: Debug symbols for Debug
- C++17 standard

## Custom MySQL Connector Path

If MySQL Connector is in a custom location:

```cmd
cmake .. -G "Visual Studio 17 2022" -A x64 ^
  -DMYSQL_CONNECTOR_INCLUDE_DIR="C:/custom/path/include" ^
  -DMYSQL_CONNECTOR_LIB_DIR="C:/custom/path/lib64"
```

## Platform-Specific Notes

### Windows
- Requires Visual Studio 2019 or newer
- Or MinGW-w64 with C++17 support
- Must be 64-bit compiler

### Linux
- GCC 7.0+ or Clang 5.0+
- Install dev packages for MySQL and OpenSSL

## Troubleshooting Build Issues

### "Cannot find mysql_connection.h"
```cmd
cmake .. -DMYSQL_CONNECTOR_INCLUDE_DIR="C:/Program Files/MySQL/MySQL Connector C++ 8.0/include"
```

### "Cannot find mysqlcppconn library"
```cmd
cmake .. -DMYSQL_CONNECTOR_LIB_DIR="C:/Program Files/MySQL/MySQL Connector C++ 8.0/lib64/vs14"
```

### "OpenSSL not found"
```bash
# Linux
sudo apt-get install libssl-dev

# Windows - ensure OpenSSL is in PATH
```

### Build succeeds but runtime DLL errors
Copy these DLLs to the executable directory:
- `mysqlcppconn-9-vs14.dll`
- `libcrypto-3-x64.dll`
- `libssl-3-x64.dll`

## Performance Optimization

For maximum performance, use Release build:
```cmd
cmake --build . --config Release
```

This enables:
- `-O3` optimization
- Function inlining
- Dead code elimination
- Loop unrolling

## Testing the Build

After building, test with:
```cmd
# Run the application
cd Release  # or Debug
DesignerRetailSystem.exe

# Test database connection
# Login with: superadmin / Admin@123

# Test basic functionality
# Try creating a sale
# Try viewing inventory
```

## Build Time Estimates

- First build: 5-10 minutes
- Incremental build: 1-2 minutes
- Clean build: 5-10 minutes

## Memory Requirements During Build

- Minimum: 2 GB RAM
- Recommended: 4 GB RAM
- With Visual Studio IDE: 8 GB RAM

## Disk Space Requirements

- Source code: ~100 MB
- Build files: ~200 MB
- Total: ~300 MB

## IDE Integration

### Visual Studio
Open the generated .sln file in build directory

### Visual Studio Code
1. Install CMake Tools extension
2. Open project folder
3. Configure CMake
4. Build using CMake Tools

### CLion
1. Open project folder
2. CLion will auto-detect CMakeLists.txt
3. Build using CLion's build system
