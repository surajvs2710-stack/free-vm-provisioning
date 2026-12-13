#!/usr/bin/env bash
# Example: create a small Azure VM with the Azure CLI.
# Verify current free-tier eligibility, sizes, regions and limits in the
# provider's own documentation first - offers change, and resources outside
# an offer can bill your account. Keep any spending limit enabled.
set -euo pipefail

RESOURCE_GROUP="${RESOURCE_GROUP:-free-vm-rg}"
LOCATION="${LOCATION:-<azure-region>}"
VM_NAME="${VM_NAME:-free-vm}"
IMAGE="${IMAGE:-Ubuntu2204}"
SIZE="${SIZE:-Standard_B1s}"
ADMIN_USERNAME="${ADMIN_USERNAME:-azureuser}"

if [[ "$LOCATION" == "<azure-region>" ]]; then
  echo "Set LOCATION to an Azure region, e.g. LOCATION=<azure-region> $0" >&2
  exit 2
fi
if [[ "${CONFIRM_CREATE:-}" != "1" ]]; then
  echo "Dry plan only. Re-run with CONFIRM_CREATE=1 to create:"
  echo "  resource group: $RESOURCE_GROUP ($LOCATION)"
  echo "  VM: $VM_NAME image=$IMAGE size=$SIZE admin=$ADMIN_USERNAME"
  exit 0
fi

# Requires: `az` installed and already logged in to YOUR account.
az group create -n "$RESOURCE_GROUP" -l "$LOCATION"
az vm create -g "$RESOURCE_GROUP" -n "$VM_NAME" --image "$IMAGE" --size "$SIZE" \
  --admin-username "$ADMIN_USERNAME" --generate-ssh-keys --public-ip-sku Basic
echo "Created. Check the Azure portal for cost/free-tier status and delete"
echo "the resource group when done: az group delete -n $RESOURCE_GROUP"
