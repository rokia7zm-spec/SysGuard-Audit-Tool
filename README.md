# SysGuard: System Audit & User Management Tool
A lightweight Bash utility for Linux system administrators to monitor system health and manage user accounts efficiently.

## Key Features
- **Disk Monitoring:** Checks root partition usage and alerts if it exceeds 80%.
- **Memory Insights:** Displays real-time RAM usage (Used vs Total).
- **User Management:** Automates the creation of new system users with home directories.
- **Root Validation:** Ensures administrative tasks are performed with proper privileges.

## Usage
1. Clone the repository: `git clone https://github.com/rokia7zm-spec/SysGuard-Tool.git`
2. Grant execution permission: `chmod +x sysguard.sh`
3. Run the audit: `./sysguard.sh`
4. Run with sudo for user creation: `sudo ./sysguard.sh`
