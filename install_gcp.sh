#!/usr/bin/env bash
# Example: create a small Google Compute Engine VM with gcloud.
# Verify current free-tier eligibility, machine types, zones and limits in
# the provider's own documentation first - offers change, and resources
# outside an offer can bill your account.
set -euo pipefail

INSTANCE_NAME="${INSTANCE_NAME:-free-vm}"
MACHINE_TYPE="${MACHINE_TYPE:-e2-micro}"
ZONE="${ZONE:-<gcp-zone>}"
IMAGE_FAMILY="${IMAGE_FAMILY:-debian-12}"
IMAGE_PROJECT="${IMAGE_PROJECT:-debian-cloud}"

if [[ "$ZONE" == "<gcp-zone>" ]]; then
  echo "Set ZONE to a GCP zone, e.g. ZONE=<gcp-zone> $0" >&2
  exit 2
fi
if [[ "${CONFIRM_CREATE:-}" != "1" ]]; then
  echo "Dry plan only. Re-run with CONFIRM_CREATE=1 to create:"
  echo "  instance: $INSTANCE_NAME type=$MACHINE_TYPE zone=$ZONE"
  echo "  image: $IMAGE_FAMILY ($IMAGE_PROJECT)"
  exit 0
fi

# Requires: `gcloud` installed and already authenticated to YOUR account.
gcloud compute instances create "$INSTANCE_NAME" --machine-type="$MACHINE_TYPE" \
  --zone="$ZONE" --image-family="$IMAGE_FAMILY" --image-project="$IMAGE_PROJECT" \
  --tags=http-server
echo "Created. Check the GCP console for cost/free-tier status and delete"
echo "the instance when done: gcloud compute instances delete $INSTANCE_NAME --zone=$ZONE"
