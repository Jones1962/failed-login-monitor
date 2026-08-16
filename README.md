# Failed Login Monitor

A Bash script that reads SSH login attempts from a system log, counts failed attempts per IP address, and warns when any IP exceeds a set threshold — a basic brute-force detector.

## Problem
Brute-force attacks — where an attacker automates login attempts using databases of leaked or common passwords — are a common way attackers gain unauthorised access to systems. This script gives a defender visibility into that activity: it identifies the source IP behind failed login attempts and counts how many times each one has tried, warning when an IP crosses a set threshold. That IP can then be blocked, investigated further, or reported to the relevant authorities. It's worth noting this identifies the device/network an attack originated from, not the person behind it — and that can be further obscured if the attacker is using a VPN.

## What I Learned
- Unix commands can be chained together with `|` (pipes), where each command's output becomes the next command's input — the pipeline I used was `grep → awk → sort → uniq`.
- How to edit and verify a script file iteratively using `nano`, re-checking its contents with `cat` after each change to confirm what state it was actually in.
- The difference between letting a script produce a raw, unhandled error and checking for problems myself so I can give the user a clear message and stop the script cleanly.
- `${1:-3}` uses the first argument provided to the script, but if no argument is given, it defaults to `3`.

## How to Run It
1. Clone the repository onto an Ubuntu/Linux machine: `git clone <repo-url>`
2. Navigate into the project directory and make the script executable: `chmod +x failed_login_monitor.sh`
3. Run the script: `./failed_login_monitor.sh`
4. Optionally provide a custom threshold as an argument, e.g. `./failed_login_monitor.sh 5`. If none is given, it defaults to 3.
5. The script reads `/var/log/auth.log`, counts failed login attempts per IP, and warns if any IP exceeds the threshold. If the log file can't be found, it prints a clear error message and exits.

## Limitations / What I'd Improve
- Only checks one hardcoded log file (`/var/log/auth.log`) — could be made configurable to accept any log path
- Only matches the exact phrase "Failed password", so it wouldn't catch differently-formatted failure messages or other services' logs
- Identifies the source IP, not the person behind it — this could be further obscured by a VPN
- Runs once against the current log and stops — doesn't monitor in real time
- Only prints a warning — doesn't take any automatic action (e.g. blocking the IP), which would be a natural next step
