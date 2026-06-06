# Terraform template: create Azure subscription (alias) using azapi

This workspace contains a Terraform template that uses the `azapi` provider to call the Azure Resource Manager subscription alias APIs to request creation of a new Azure subscription.

IMPORTANT: Subscription creation via ARM requires elevated permissions and specific billing setup. This template provides a starting point — you must supply valid `billing_scope` values and appropriate permissions. Subscription creation may also require enrollment in a billing account or partner program.

Prerequisites
- Azure CLI or other auth method configured (you are logged in): `az login`
- Your identity must have rights to create subscriptions under the target billing account or enrollment.
- Install Terraform 1.0+.

Quickstart

1. Edit `variables.tf` or provide `-var` values for `billing_scope` and optionally `subscription_owner_id`.
2. Run:

```bash
terraform init
terraform apply
```

Notes and caveats
- The API version and properties used here may require adjustments depending on your tenant and billing configuration.
- Creation is often asynchronous; check the `response_body` output and the Subscription + Resource Graph / Portal for the created subscription.
- If you prefer, you can create subscriptions via `az account` / Azure Portal or partner-center APIs instead of Terraform.

If you want, I can: validate the exact management API version for your tenancy, update the body shape to include `subscriptionOwnerId`, or wire in a small script to poll until the subscription is ready. What would you like next?
