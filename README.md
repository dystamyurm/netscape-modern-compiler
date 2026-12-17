# Netscape 5 on modern compiler

This Repo is the netscape 5 source code modified to run on a modern compiler so you can get unc browser, this is not made to browse the internet

## Windows build

Open the x86 Visual Studio Developer PowerShell in the repository root. The
build also needs the Windows SDK, Git for Windows (`usr\bin` tools), and
Strawberry C (`C:\Strawberry\c\bin\gmake.exe`). Keep the MSVC and SDK tools
ahead of Git's `link.exe` on `PATH`.

Set the legacy build variables:

```powershell
$env:MOZ_BITS = '32'
$env:MOZ_SRC = Split-Path -Parent $PWD
$env:MOZ_TOP = Split-Path -Leaf $PWD
$env:MOZ_TOOLS = 'C:\Strawberry\c'
$env:NSPR20 = '1'
$env:NO_SECURITY = '1'
$env:MOZ_GOLD = '1'
$env:MOZ_MEDIUM = '1'
$env:_MSC_VER = '1951'
$env:MOZ_SKIP_DLLREG = '1'
```

Then build:

```powershell
nmake -nologo -f client.mak build_all
```

The checked-in `config\makecopy.exe` is too old for this toolchain. If it
fails during the build, back it up, compile `config\makecopy.c` as an x86
helper, and restore the original helper afterward.

The browser executable is written to
`cmd\winfe\mkfiles32\x86Rel\mozilla.exe`.

## Notes

- This build uses `NO_SECURITY=1`; do not use it for sensitive or secure
  browsing.
- The default homepage is `http://example.com/`; because netscape is discontinued unc status browser
- May contain bugs