resource "cloudflare_workers_custom_domain" "website" {
  provider = cloudflare.workers
  for_each = var.website_domains

  account_id = var.account_id
  zone_id    = var.zone_id
  hostname   = each.key
  service    = "vini-cat"
}
