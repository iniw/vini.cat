resource "cloudflare_dns_record" "mx" {
  zone_id  = var.zone_id
  name     = "vini.cat"
  type     = "MX"
  priority = 10
  content  = "mailserver.purelymail.com"
  ttl      = 1
}

resource "cloudflare_dns_record" "spf" {
  zone_id = var.zone_id
  name    = "vini.cat"
  type    = "TXT"
  content = "\"v=spf1 include:_spf.purelymail.com ~all\""
  ttl     = 1
}

resource "cloudflare_dns_record" "dkim" {
  for_each = toset(["1", "2", "3"])

  zone_id = var.zone_id
  name    = "purelymail${each.key}._domainkey.vini.cat"
  type    = "CNAME"
  content = "key${each.key}.dkimroot.purelymail.com"
  proxied = false
  ttl     = 300
}

resource "cloudflare_dns_record" "dmarc" {
  zone_id = var.zone_id
  name    = "_dmarc.vini.cat"
  type    = "CNAME"
  content = "dmarcroot.purelymail.com"
  proxied = false
  ttl     = 1
}
