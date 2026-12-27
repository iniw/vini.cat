variable "zone_id" {
  type = string
}

variable "account_id" {
  type = string
}

variable "website_domains" {
  description = "Hostnames ready to switch from SourceHut to the deployed Worker."
  type        = set(string)

  validation {
    condition     = length(setsubtract(var.website_domains, ["vini.cat", "www.vini.cat"])) == 0
    error_message = "Only vini.cat and www.vini.cat can be attached to this Worker."
  }
}

variable "workers_api_token" {
  description = "Workers token supplied through TF_VAR_workers_api_token."
  type        = string
  sensitive   = true
  ephemeral   = true
}
