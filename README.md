# PowerShell-to-EXE

A GitHub Actions-based PowerShell script packager. It builds Windows executables on a GitHub-hosted Windows runner, so the computer submitting the build does not need Python, Pillow, or PS2EXE installed.

Pillow is used to generate the EXE's custom Matrix-style `.ico` application icon. PS2EXE performs the PowerShell-to-EXE packaging on the hosted runner.

## Build an EXE

1. Put the `.ps1` file you want to package in the repository's `input/` folder using GitHub's **Add file → Upload files** option. For example: `input/MyScript.ps1`.
2. Open the **Actions** tab.
3. Select **Build PowerShell EXE**.
4. Select **Run workflow**.
5. Enter the repository-relative script path (for example, `input/MyScript.ps1`) and an output name (for example, `MyScript`).
6. When the run finishes, open the run and download the `windows-exe` artifact.

The artifact contains the `.exe` and its generated `.ico` file.

## Included demo

`input/Matrix.ps1` is a harmless terminal Matrix-rain demo and is the default build input.

## Important

- Builds run on GitHub-hosted Windows runners; this project does not change PowerShell's execution policy or install software on your computer.
- Use this only for scripts you own or are authorized to package. Follow your organization's rules for running executables. A generated EXE is not a way to bypass school or workplace restrictions.
- The generated program still requires Windows and may be subject to Microsoft Defender, SmartScreen, or organizational application controls.
- Review the source script before building or running it.

## How it works

- `tools/create_icon.py` uses Pillow to draw a multi-resolution Matrix-style Windows icon.
- `.github/workflows/build-exe.yml` installs PS2EXE and Pillow on a temporary GitHub-hosted Windows runner, packages the selected script, and uploads the result as an Actions artifact.

## License

MIT. See [LICENSE](LICENSE).
