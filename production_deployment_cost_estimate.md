# Veridica Academic Journal — Production Deployment Cost Estimate

**Prepared for:** Executive Management  
**Project:** Veridica Scholarly Publishing Platform (Open Journal Systems 3.5)  
**Date:** October 2026  
**Document Status:** Ready for Approval  

---

## 1. Executive Summary

This proposal outlines the ongoing infrastructure and operational costs required to host and run the **Veridica Academic Publishing Platform** in a production environment.

Because the system is built on **Open Journal Systems (OJS)**—an enterprise-grade, open-source scholarly publishing platform used by over 30,000 academic institutions worldwide—**there are zero software licensing fees, zero seat fees, and zero vendor lock-in**.

### Total Estimated Cost Overview

| Deployment Tier | Monthly Cost (USD) | Annual Cost (USD) | Best Suited For |
| :--- | :---: | :---: | :--- |
| **Option A: Lean Production (Recommended)** | **~$5.50 / mo** | **~$66.00 / yr** | Standard production for 1–3 active journals with standard volume |
| **Option B: Enhanced Business Production** | **~$15.00 / mo** | **~$180.00 / yr** | Added off-site automated backups and premium email throughput |
| **Option C: High-Availability Scale** | **~$35.00 / mo** | **~$420.00 / yr** | High-traffic operations, dozens of issues/year, dedicated resources |

> [!NOTE]
> **Commercial Comparison:** Equivalent commercial proprietary journal hosting platforms (such as Scholastica, Editorial Manager, or Ubiquity Press) typically cost **$3,000 to $12,000+ per year**. By self-hosting on our own cloud VPS, the organization achieves **over 95% cost savings**.

---

## 2. Line-Item Cost Breakdown (Option A: Recommended)

Here is exactly what we will be spending on and why:

| Component | Provider / Service | Purpose | Monthly Cost | Annual Cost |
| :--- | :--- | :--- | :---: | :---: |
| **Cloud Hosting (VPS)** | **Hetzner Cloud** (CX22 / CPX21 plan)<br>• 2 vCPU<br>• 4 GB RAM<br>• 40 GB NVMe SSD<br>• 20 TB Traffic | Hosts the web server (Nginx), PHP runtime, MariaDB database, and submission files. | ~$4.50 | ~$54.00 |
| **Domain Name** | Namecheap, Cloudflare, or Porkbun | Custom web address (e.g., `veridica-journal.org`). *(Cost is $0 if we reuse an existing company domain/subdomain)*. | ~$1.00 | ~$12.00 |
| **SSL / HTTPS Security** | **Let's Encrypt** (via Certbot) | Encrypted HTTPS connection and browser padlock. | **$0.00** | **$0.00** *(Free, automated)* |
| **Transactional Email (SMTP)** | **Brevo** or **SendGrid** | Sends automated reviewer invitations, decision letters, author confirmations, and password resets (up to 300 emails/day free). | **$0.00** | **$0.00** *(Free tier)* |
| **Nightly Server Backups** | Hetzner Automatic Cloud Snapshots | Automated nightly snapshot of the entire server state for instant disaster recovery. | ~$0.90 | ~$10.80 |
| **Software Licenses** | OJS, Ubuntu Linux, MariaDB, Nginx, PHP | Operating system, database, and publishing platform core. | **$0.00** | **$0.00** *(100% Open Source)* |
| **TOTAL (ESTIMATED)** | | | **~$6.40 / mo** | **~$76.80 / yr** |

---

## 3. Cost Breakdown by Deployment Tiers

Depending on management preferences for redundancy and email volume, we have prepared three options:

### Option A: Lean Production — ~$6.40 / month (Recommended to start)
*Best for launching immediately and testing with real clients and reviewers.*
- **Hosting:** Hetzner Cloud CX22 (2 vCPU, 4GB RAM, 40GB NVMe) — **€3.79 / ~$4.50/mo**
- **Domain:** Standard `.org` or `.com` — **~$12/yr** (or $0 on existing subdomain)
- **Email:** Free tier Brevo/SendGrid (up to 9,000 emails/month) — **$0**
- **Backups:** Daily Hetzner snapshot (20% of server cost) — **~$0.90/mo**
- **Annual Investment:** **~$76.80 / year**

### Option B: Enhanced Business Production — ~$16.50 / month
*Recommended if management wants dedicated off-site backup storage and a paid email reputation tier.*
- **Hosting:** Hetzner Cloud CPX21 (3 vCPU, 4GB RAM, 80GB NVMe) — **~$8.50/mo**
- **Domain:** Standard `.org` or `.com` — **~$1.00/mo**
- **Email:** Brevo Starter Tier (up to 20,000 emails/month, zero daily caps) — **~$5.00/mo**
- **Backups:** Hetzner snapshots + daily sync to AWS S3 / Backblaze B2 offsite vault — **~$2.00/mo**
- **Annual Investment:** **~$198.00 / year**

### Option C: High-Capacity Scale — ~$38.00 / month
*Recommended only if the platform expands to multiple journals or institutional consortia.*
- **Hosting:** Hetzner Cloud CPX31 (4 vCPU, 8GB RAM, 160GB NVMe) — **~$17.00/mo**
- **Domain:** Multi-domain SSL support — **~$2.00/mo**
- **Email:** SendGrid / Postmark Pro (40,000 emails/month, dedicated IP) — **~$15.00/mo**
- **Backups:** Full continuous replication to off-site cloud storage — **~$4.00/mo**
- **Annual Investment:** **~$456.00 / year**

---

## 4. One-Time Setup Costs vs Recurring Costs

| Expense Type | Description | Cost |
| :--- | :--- | :---: |
| **One-Time Setup Fee** | Infrastructure provisioning, database migration, SSL installation, and SMTP verification | **$0.00** *(Handled internally)* |
| **Recurring Monthly Cost** | Cloud Server + Automated Snapshots (Option A) | **~$5.40 – $6.40 / mo** |
| **Recurring Annual Cost** | Domain renewal (if new domain is purchased) | **~$12.00 / yr** |

---

## 5. Key Technical Guarantees for Management

1. **No Vendor Lock-In:**  
   The entire database and file repository can be exported in minutes via standard SQL and tarball archives. If we ever want to move providers, we are never trapped.
2. **Predictable Flat Billing:**  
   Unlike complex cloud services (e.g., AWS EC2 with unpredictable bandwidth or per-query pricing), Hetzner provides **flat monthly billing** with 20 TB of free network egress. We will never receive unexpected surge bills.
3. **Enterprise Compliance & Security:**  
   - 100% TLS/SSL encrypted web traffic (A+ rating).
   - Strict separation between public web files and confidential manuscripts/peer-review documents.
   - GDPR-compliant European or US data center hosting options.
4. **Data Protection:**  
   Automated nightly backups ensure zero risk of manuscript or editorial decision data loss.

---

## 6. Recommended Next Steps

1. **Approve Hosting Budget:** Authorize recurring cloud expense of **~$6.00 to $10.00 per month**.
2. **Domain Decision:** Determine whether we will use an existing subdomain (e.g., `journal.company.com` at **$0 cost**) or register a standalone domain (e.g., `veridica-journal.org` at **~$12/year**).
3. **Account Creation:** Register a company Hetzner Cloud account and provision the CX22 server.
4. **Deployment & Client Testing:** Execute the automated deployment script and provide the testing link to stakeholders.
