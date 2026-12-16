# PowerShell-to-EXE

A GitHub Actions-based PowerShell script packager. It builds Windows executables on a GitHub-hosted Windows runner, so the computer submitting the build does not need Python, Pillow, or PS2EXE installed.

Pillow generates the EXE's custom Matrix-style Windows icon. PS2EXE packages the PowerShell script on the hosted runner.

## Included demo: MATRIX Access Terminal

`input/Matrix.ps1` is a fictional, cinematic terminal simulator with a menu and keyboard shortcuts:

- **1** — simulated system scan
- **2** — fictional network trace
- **3** — animated decryption demo
- **4** — access control help screen
- **5** — Matrix rain animation
- **Ctrl** — display **ACCESS GRANTED**
- **Shift** — display **ACCESS DENIED**
- **Q** — quit the demo

All options are visual simulations. They do not scan devices, access accounts, send network traffic, decrypt real files, or change system settings.

## Build an EXE

1. Put the `.ps1` file you want to package in the repository's `input/` folder using GitHub's **Add file → Upload files** option.
2. Open the **Actions** tab.
3. Select **Build PowerShell EXE**.
4. Select **Run workflow**.
5. Enter the repository-relative script path (default: `input/Matrix.ps1`) and an output name (default: `Matrix`).
6. When the run finishes, download the `windows-exe` artifact.

The artifact contains the EXE and its generated ICO file.

## Important

- Builds run on GitHub-hosted Windows runners; this project does not change PowerShell's execution policy or install software on your computer.
- Use this only for scripts you own or are authorized to package. Follow your organization's rules for running executables. A generated EXE is not a way to bypass school or workplace restrictions.
- The generated program requires Windows and may be subject to Microsoft Defender, SmartScreen, or organizational application controls.
- Review the source script before building or running it.

## How it works

- `tools/create_icon.py` uses Pillow to draw a multi-resolution Matrix-style Windows icon.
- `.github/workflows/build-exe.yml` installs PS2EXE and Pillow on a temporary GitHub-hosted Windows runner, packages the selected script, and uploads the result as an Actions artifact.

## License

MIT. See [LICENSE](LICENSE).
