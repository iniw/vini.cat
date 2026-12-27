resource "cloudflare_dns_record" "github_pages" {
  zone_id = var.zone_id
  name    = "_github-pages-challenge-iniw.vini.cat"
  type    = "TXT"
  content = "\"daf3b19ee87b752fb144fbcaa518f2\""
  ttl     = 300
}
