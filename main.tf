resource "azapi_resource" "subscription_alias" {
  type = "Microsoft.Subscription/aliases@2020-09-01"
  name = var.alias_name

  body = jsonencode({
    properties = {
      displayName = var.display_name
      billingScope = var.billing_scope
      workload = var.workload
      # Optional: you may need to set the subscription owner identity depending on your tenant/billing setup
      # subscriptionOwnerId = var.subscription_owner_id
    }
  })

  # Create will return a 202/200 and provisioning state in the response body; azapi exposes the response_body attribute
}
