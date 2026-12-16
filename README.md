# PowerShell-to-EXE

A GitHub Actions-based PowerShell script packager. It builds Windows executables on a GitHub-hosted Windows runner.

Pillow generates the custom Matrix-style Windows icon. PS2EXE packages the selected PowerShell script.

## MATRIX Access Terminal v4.0

- **1** — System scan sequence
- **2** — Network trace sequence
- **3** — Decrypt sequence
- **4** — Access control
- **5** — Matrix rain
- **Ctrl** — Access granted
- **Shift** — Access denied
- **Q** — Quit

The interface contains no simulation-mode banner or fictional-system notices. The Ctrl and Shift shortcuts are polled using the Windows keyboard-state API while the terminal menu is active.

## Build an EXE

1. Upload the PowerShell script to the repository's `input/` folder.
2. Open **Actions** and select **Build PowerShell EXE**.
3. Select **Run workflow**.
4. Enter the script path and output name.
5. Download the `windows-exe-v4` artifact after the run succeeds.

The artifact contains the EXE and its generated ICO file.

## Build details

- `tools/create_icon.py` uses Pillow to draw the Windows icon.
- `.github/workflows/build-exe.yml` installs PS2EXE and Pillow on a temporary GitHub-hosted Windows runner and creates the EXE.
- The generated program requires Windows.

## License

MIT. See [LICENSE](LICENSE).
