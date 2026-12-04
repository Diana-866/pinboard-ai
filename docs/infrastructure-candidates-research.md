# PinPosy — Infrastructure Candidates Research

**Date:** 2026-12-04  
**Budget Limit:** ≤ 4000 ₽/month  
**Payment Requirement:** Russian bank card support mandatory  
**Excluded Providers:** Timeweb, Beget, Yandex, Selectel (for critical infrastructure)  

---

## 1. Current Infrastructure Inventory

| Service | Current Provider | Purpose | Status |
|---------|-----------------|---------|--------|
| Domain | Beget (registrar) | pinposy.com | Keep registrar, move DNS |
| Frontend | Vercel Hobby | Static hosting | Build rate limited |
| Backend | Render Free | Node.js API | Free tier limits |
| Database | Supabase Free | PostgreSQL + Storage | 500MB DB, 1GB storage |
| AI API | GPTunnel | LLM proxy | Usage-based |
| Payments | Prodamus | Payment processing | Active |
| Pinterest | Pinterest API v5 | OAuth + Publishing | Standard Access |

---

## 2. Target Architecture Components

| Component | Requirements | Candidates to Research |
|-----------|-------------|----------------------|
| DNS | Independent, DNSSEC, low TTL for migration | Cloudflare, DNSimple, Namecheap, Porkbun |
| Frontend Hosting | Static, HTTPS, CDN, cache control, artifact integrity | Cloudflare Pages, Netlify, Vercel (paid), Amvera |
| Backend Hosting | Docker, VPS/container, reverse proxy, TLS, health checks, non-root | Amvera, VPS (MWS, Aeza, Cloud.ru, Sprinthost), Fly.io |
| PostgreSQL | Managed, backup, replica option, RLS support, grants/functions | MWS Managed PG, Cloud.ru Managed PG, Neon, Supabase (paid), self-managed on VPS |
| Object Storage | S3-compatible, private buckets, signed URLs, versioning, lifecycle | Cloud.ru S3, Selectel S3 (excluded for critical), Wasabi, MinIO on VPS |
| Email | Transactional + domain email, SPF/DKIM/DMARC | Yandex 360 (excluded), Mail.ru (excluded), SendGrid, Mailgun, Postmark, Zoho, Titan |
| Secrets | Secure storage, rotation, backup | HashiCorp Vault, Doppler, 1Password, AWS Secrets Manager, SOPS + Git |
| Monitoring | Uptime, errors, logs, alerts, metrics | UptimeRobot, Better Stack, Healthchecks.io, Grafana Cloud, Prometheus + Alertmanager |

---

## 3. Candidate Analysis Framework

For each candidate, verify:
- [ ] Current pricing (RUB/month) at expected scale
- [ ] Russian bank card payment support
- [ ] Availability from Russia and target regions
- [ ] SLA and uptime guarantees
- [ ] Backup/restore capabilities and testing
- [ ] Data residency and legal compliance
- [ ] Support quality and response time
- [ ] Lock-in risk and migration complexity
- [ ] Free tier / trial for staging validation

---

## 4. Preliminary Cost Estimates (Research Required)

### Option A: Amvera + MWS/Cloud.ru PG + Cloud.ru S3 + Cloudflare DNS/Pages
| Component | Provider | Est. Cost (₽/mo) | Notes |
|-----------|----------|------------------|-------|
| DNS | Cloudflare | 0 | Free plan sufficient |
| Frontend | Cloudflare Pages | 0 | Free tier generous |
| Backend | Amvera | ~500-1500 | Container hosting, pay per resource |
| PostgreSQL | MWS Managed PG | ~1000-2000 | Need to verify current pricing |
| Object Storage | Cloud.ru S3 | ~100-500 | Pay per GB stored + egress |
| Email | Zoho/Titan | ~200-500 | Domain email + transactional |
| Monitoring | UptimeRobot/Better Stack | 0-500 | Free tiers available |
| Secrets | Doppler/SOPS | 0-300 | Free tier or self-managed |
| **Total** | | **~1800-5300** | **May exceed budget** |

### Option B: Single VPS (Aeza/Cloud.ru/Sprinthost) + Self-managed PG + MinIO
| Component | Provider | Est. Cost (₽/mo) | Notes |
|-----------|----------|------------------|-------|
| VPS (4GB RAM, 2 vCPU, 80GB SSD) | Aeza/Cloud.ru | ~800-1500 | Runs backend, worker, PG, MinIO, Caddy |
| DNS | Cloudflare | 0 | Free |
| Frontend | Cloudflare Pages | 0 | Free |
| Email | Zoho/Titan | ~200-500 | |
| Monitoring | Self-hosted Prometheus/Grafana | 0 | On same VPS |
| Backups | Separate VPS/Storage | ~300-500 | Independent failure domain |
| **Total** | | **~1300-2500** | **Within budget, higher ops burden** |

### Option C: Neon (PostgreSQL) + Fly.io (Backend) + Cloudflare Pages + Cloudflare R2
| Component | Provider | Est. Cost (₽/mo) | Notes |
|-----------|----------|------------------|-------|
| DNS | Cloudflare | 0 | |
| Frontend | Cloudflare Pages | 0 | |
| Backend | Fly.io | ~1500-3000 | Pay per VM-second, may exceed budget |
| PostgreSQL | Neon | ~0-2000 | Free tier 0.5GB, then pay |
| Object Storage | Cloudflare R2 | ~0-100 | No egress fees |
| Email | Zoho | ~200 | |
| **Total** | | **~1700-5300** | **Payment in USD, card issues possible** |

---

## 5. Next Steps (Owner Action Required)

1. **Verify current pricing** for each candidate (prices change frequently)
2. **Test payment** with Russian card for each shortlisted provider
3. **Validate SLA/backup/restore** claims with actual tests
4. **Confirm data residency** compliance
5. **Select final architecture** and get owner approval before any purchase

---

## 6. Budget Allocation Strategy

| Category | Max Budget (₽/mo) | Priority |
|----------|-------------------|----------|
| Backend Hosting | 1500 | Critical |
| PostgreSQL | 1500 | Critical |
| Object Storage | 500 | Critical |
| Email | 500 | High |
| DNS | 0 | Critical (free) |
| Frontend | 0 | Critical (free) |
| Monitoring | 300 | High |
| Secrets | 200 | Medium |
| Backups (independent) | 500 | Critical |
| **Buffer (15%)** | **600** | |
| **Total** | **4000** | **Hard limit** |

---

## 7. Staging Environment Requirements

- Fully separate from production (own DB, storage, keys, domain)
- Identical architecture to production
- CI/CD pipeline with staging deploy
- Automated smoke tests on deploy
- Owner approval gate for production promotion

---

## 8. Migration Sequence (Per INFRASTRUCTURE_REQUIREMENTS.md)

1. Inventory and provider comparison (THIS DOCUMENT) — no purchase
2. Architectural decision and threat model
3. Staging hosting + staging DB/storage + secrets
4. CI/CD and monitoring for staging
5. Backup pipeline and first successful restore drill
6. Application migration and test data
7. External integrations on test credentials
8. Production migration rehearsal and rollback
9. Owner approval → production cutover
10. Observation period, cost verification, old resource decommission

---

## 9. Blockers

- [ ] Owner must verify pricing and payment for each candidate
- [ ] Owner must approve final architecture selection
- [ ] Owner must provide production credentials for cutover
- [ ] GitHub Actions runner issue (UA-100) blocks CI/CD validation
- [ ] SQL integration suite (UA-004) blocks full DB validation

---

## 10. Research Log

| Date | Action | Result |
|------|--------|--------|
| 2026-12-04 | Created research framework | Document initialized, candidates identified |
| | | |

---

*This document must be updated with actual pricing verification before any purchasing decisions. All prices are estimates based on publicly available information as of 2026-11-09 and may be outdated.*