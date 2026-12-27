resource "cloudflare_dns_record" "bluesky" {
  zone_id = var.zone_id
  name    = "_atproto.vini.cat"
  type    = "TXT"
  content = "\"did=did:plc:csfa7373onwbzwdqa2f5xaxd\""
  ttl     = 1
}
