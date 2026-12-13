#!/usr/bin/env bash
# Example: base provisioning to run ON a fresh Debian/Ubuntu VPS you control
# (for example a free-tier instance), as root or via sudo.
# Check the provider's terms first: some free tiers require periodic manual
# renewal in the provider panel or the instance is deleted.
set -euo pipefail

if [[ "${CONFIRM_PROVISION:-}" != "1" ]]; then
  echo "Dry plan only. Re-run on the target instance with CONFIRM_PROVISION=1 to:"
  echo "  apt-get update and install: curl git tmux htop ufw"
  echo "  optionally install Tailscale if INSTALL_TAILSCALE=1"
  exit 0
fi

apt-get update && apt-get install -y curl git tmux htop ufw

# Optional, off by default. Installing is not joining: authenticate with
# your own account afterwards (for example `tailscale up`) if you want it.
if [[ "${INSTALL_TAILSCALE:-}" == "1" ]]; then
  curl -fsSL https://tailscale.com/install.sh | sh
  echo "Tailscale installed. Run 'tailscale up' yourself to join your network."
fi
echo "Base provisioning done. Configure ufw/SSH for your own setup next."
