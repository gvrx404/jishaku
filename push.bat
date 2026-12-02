@echo off
setlocal
pushd "%~dp0" || exit /b 1
set "repo=https://github.com/gvrx404/jishaku.git"

git --version >nul 2>&1
if errorlevel 1 (
    echo Git is missing from PATH. Install Git for Windows and try again.
    goto failed
)

if not exist ".git" (
    git init -b main
    if errorlevel 1 goto failed
)

git remote get-url origin >nul 2>&1
if errorlevel 1 (
    git remote add origin "%repo%"
    if errorlevel 1 goto failed
)

set "push_url="
set "multiple_push_urls="
for /f "delims=" %%U in ('git remote get-url --push --all origin') do (
    if defined push_url set "multiple_push_urls=1"
    set "push_url=%%U"
)
if defined multiple_push_urls (
    echo Origin has multiple push URLs. Configure a single URL and try again.
    goto failed
)
if /i not "%push_url%"=="%repo%" (
    echo Origin must point to %repo%
    echo Check the current remote with git remote -v.
    goto failed
)

git add --all
if errorlevel 1 goto failed

git diff --cached --quiet
if errorlevel 2 goto failed
if errorlevel 1 (
    git var GIT_AUTHOR_IDENT >nul 2>&1
    if errorlevel 1 (
        git -c user.name=gvrx404 -c user.email=gvrx404@users.noreply.github.com commit -m "Update custom Jishaku"
    ) else (
        git commit -m "Update custom Jishaku"
    )
    if errorlevel 1 goto failed
)

git push origin HEAD:refs/heads/main
if errorlevel 1 goto failed

echo.
echo Pushed to %repo% on main.
popd
pause
exit /b 0

:failed
echo.
echo Push did not complete. See the Git output above.
popd
pause
exit /b 1
