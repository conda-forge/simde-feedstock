mkdir build
cd build

:: Configure
if defined MESON_ARGS (
    meson setup %MESON_ARGS% -Dtests=false . "%SRC_DIR%"
) else (
    meson setup --prefix=%LIBRARY_PREFIX% --buildtype=release -Dtests=false . "%SRC_DIR%"
)
if errorlevel 1 exit 1

:: Install.
ninja install
if errorlevel 1 exit 1
