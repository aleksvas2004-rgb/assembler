@rem call "%ProgramFiles(x86)%\Microsoft Visual Studio 11.0\VC\bin\amd64\vcvars64.bat"
@rem call "C:\Program Files (x86)\Microsoft Visual Studio 10.0\VC\bin\amd64\vcvarsall.bat" x64
"C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Tools\MSVC\14.42.34433\bin\Hostx64\x64\ml64" %1.asm /Zd  /Zi /link /subsystem:windows /defaultlib:kernel32.lib /defaultlib:user32.lib /entry:Start
@rem "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Tools\MSVC\14.42.34433\bin\Hostx64\x64\ml64" %1.asm /Zd  /Zi /link /subsystem:console /defaultlib:kernel32.lib /defaultlib:user32.lib /entry:Start
@rem "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Tools\MSVC\14.42.34433\bin\Hostx64\x64\ml64" %1.asm /Zd  /Zi /link /subsystem:console /defaultlib:kernel32.lib /defaultlib:user32.lib /defaultlib:msvcrt.lib /entry:Start
@rem "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Tools\MSVC\14.42.34433\bin\Hostx64\x64\ml64.exe" %1.asm /Zd  /Zi /link /subsystem:console /defaultlib:kernel32.lib /defaultlib:user32.lib /defaultlib:msvcrt.lib /entry:Start
:end