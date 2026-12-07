@echo off
chcp 65001 >nul
setlocal
set "REPO=C:\Users\user\Documents\GitHub\siasaem"
set "LOG=%REPO%\push_log.txt"
cd /d "%REPO%"
if errorlevel 1 (
  echo [실패] 홈페이지 폴더를 찾을 수 없어요.
  pause
  exit /b 1
)

echo ==== %date% %time% ==== > "%LOG%"
echo.
echo  시아쌤 홈페이지 올리는 중...
echo.

where git >> "%LOG%" 2>&1
if errorlevel 1 goto nogit
git --version >> "%LOG%" 2>&1

echo  [1/3] 바뀐 파일 모으는 중
git add -A -- . ":(exclude)push_log.txt" >> "%LOG%" 2>&1
if errorlevel 1 goto fail
git diff --cached --quiet
if errorlevel 1 (
  git commit -m "homepage update" >> "%LOG%" 2>&1
  if errorlevel 1 goto fail
) else (
  echo        새로 바뀐 파일은 없어요
)

echo  [2/3] 최신 상태 맞추는 중
git pull --rebase >> "%LOG%" 2>&1
if errorlevel 1 goto fail

echo  [3/3] 홈페이지에 올리는 중
git push >> "%LOG%" 2>&1
if errorlevel 1 goto fail

echo SUCCESS >> "%LOG%"
echo.
echo  ======================================
echo    올리기 성공! 1~2분 뒤 홈페이지에 반영돼요.
echo  ======================================
echo.
pause
exit /b 0

:nogit
echo NO_GIT >> "%LOG%"
echo.
echo  [실패] 이 컴퓨터에서 git 프로그램을 찾지 못했어요.
echo  Claude에게 "실패했어"라고 말해주세요.
echo.
pause
exit /b 1

:fail
echo FAILED >> "%LOG%"
echo.
echo  [실패] 올리지 못했어요. 아래는 기록이에요.
echo  --------------------------------------
type "%LOG%"
echo  --------------------------------------
echo  Claude에게 "실패했어"라고 말해주시면 기록을 보고 고쳐드릴게요.
echo.
pause
exit /b 1
