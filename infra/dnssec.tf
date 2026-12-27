resource "cloudflare_zone_dnssec" "website" {
  zone_id = var.zone_id
  status  = "active"
}

output "dnssec_ds" {
  description = "DS record to publish through the registrar for vini.cat."
  value       = cloudflare_zone_dnssec.website.ds
}
