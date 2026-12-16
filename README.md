# PowerShell-to-EXE

A GitHub Actions-based PowerShell script packager. It builds Windows executables on a GitHub-hosted Windows runner.

Pillow generates the custom Matrix-style Windows icon. PS2EXE packages the selected PowerShell script.

## MATRIX Access Terminal

The included `input/Matrix.ps1` has a keyboard-driven terminal interface:

- **1** — System scan sequence
- **2** — Network trace sequence
- **3** — Decryption sequence
- **4** — Access control
- **5** — Matrix rain
- **Ctrl** — Access granted
- **Shift** — Access denied
- **Q** — Quit

Ctrl and Shift are detected directly from the Windows keyboard state, so they work when pressed by themselves.

## Build an EXE

1. Upload the PowerShell script to the repository's `input/` folder.
2. Open **Actions** and select **Build PowerShell EXE**.
3. Select **Run workflow**.
4. Enter the script path and output name.
5. Download the `windows-exe` artifact after the run succeeds.

The artifact contains the EXE and its generated ICO file.

## Build details

- `tools/create_icon.py` uses Pillow to draw the Windows icon.
- `.github/workflows/build-exe.yml` installs PS2EXE and Pillow on a temporary GitHub-hosted Windows runner and creates the EXE.
- The generated program requires Windows.

## License

MIT. See [LICENSE](LICENSE).
