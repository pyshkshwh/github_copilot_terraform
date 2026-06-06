variable "alias_name" {
  description = "Name for the subscription alias resource"
  type        = string
  default     = "subscription-alias-example"
}

variable "display_name" {
  description = "Display name for the new subscription"
  type        = string
  default     = "My Subscription"
}

variable "billing_scope" {
  description = "Billing scope for the subscription (e.g. /providers/Microsoft.Billing/billingAccounts/<id>/billingProfiles/<id>)"
  type        = string
  default     = ""
}

variable "workload" {
  description = "Workload classification for the subscription (e.g. Production, DevTest)"
  type        = string
  default     = "Production"
}

variable "subscription_owner_id" {
  description = "Optional: the resource id of the subscription owner (if required by your billing/tenant). Leave empty if not needed."
  type        = string
  default     = ""
}
