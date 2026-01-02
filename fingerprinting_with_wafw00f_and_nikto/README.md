# Fingerprinting Tools Installation Script

## Overview

This setup script automates the installation and configuration of two essential web application security fingerprinting tools:
- **wafw00f**: Identifies Web Application Firewalls (WAF)
- **nikto**: Web server scanner for vulnerabilities

The script handles dependency installation, checks for existing installations, and provides colored output for easy status tracking.

## Prerequisites

- **Linux-based system** (Ubuntu/Debian recommended)
- **Sudo access** (required for system package installation)
- **Internet connection** (for downloading tools and dependencies)

## Installation & Usage

### Running the Script

```bash
chmod +x setup.sh
./setup.sh
```

The script will automatically:
1. Check for required dependencies (python3-pip, perl, git)
2. Install missing dependencies via apt
3. Detect existing tool installations
4. Install wafw00f via pip3
5. Install nikto by cloning the official repository
6. Create a system-wide symlink for nikto (if applicable)

## What Gets Installed

### wafw00f
- **Purpose**: Identify and fingerprint Web Application Firewalls
- **Installation Method**: pip3 (from GitHub source)
- **Usage**: `wafw00f <target-url>`

### nikto
- **Purpose**: Web server vulnerability scanner
- **Installation Location**: `$HOME/nikto/program/nikto.pl`
- **System Link**: `/usr/local/bin/nikto` (if symlink created)
- **Usage**: `nikto.pl <options>` or `nikto <options>` (if symlink available)

## Dependencies Installed

The script will automatically install:
- `python3-pip`: Package manager for Python (if not present)
- `perl`: Runtime for nikto (if not present)
- `git`: Version control for cloning nikto repository (if not present)

## Output & Status Indicators

The script uses color-coded output for clarity:
- 🟢 **Green `[✓]`**: Successful installation or already installed
- 🔴 **Red `[✗]`**: Installation failed
- 🟡 **Yellow `[*]`**: Informational messages

## Troubleshooting

### wafw00f Installation Fails
- Ensure pip3 is installed: `pip3 --version`
- Try manual installation: `pip3 install git+https://github.com/EnableSecurity/wafw00f`

### nikto Installation Fails
- Verify git is installed: `git --version`
- Check Perl installation: `perl --version`
- Verify Git repository access (firewall/proxy issues)

### Symlink Permission Denied
- The symlink creation requires sudo; the script will skip it if insufficient permissions
- Install manually: `sudo ln -s $HOME/nikto/program/nikto.pl /usr/local/bin/nikto`

## Additional Notes

- The script is idempotent; running it multiple times is safe
- Existing installations are detected and skipped
- nikto directory is removed and recreated if it already exists during installation
- Tool versions are displayed upon successful installation (where available)

## References

- [wafw00f GitHub](https://github.com/EnableSecurity/wafw00f)
- [nikto GitHub](https://github.com/sullo/nikto)

