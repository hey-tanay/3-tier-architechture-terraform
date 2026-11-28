#!/bin/bash
set -eux

dnf update -y
dnf install -y httpd

systemctl enable --now httpd

cat > /var/www/html/index.html <<'HTML'
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>${website_title}</title>
<style>
:root{color-scheme:dark;--bg:#07111f;--panel:#101f32;--line:#243954;--accent:#7c5cff;--cyan:#4de2c5;--text:#edf4ff;--muted:#9db0ca}
*{box-sizing:border-box}body{margin:0;font:16px/1.6 system-ui,-apple-system,Segoe UI,sans-serif;background:radial-gradient(ellipse at top right,#1c2c58 0,transparent 42%),var(--bg);color:var(--text)}
.wrap{max-width:1100px;margin:auto;padding:32px 22px 70px}.nav{display:flex;justify-content:space-between;align-items:center;gap:16px;flex-wrap:wrap}.brand{font-weight:800;letter-spacing:.04em}.pill{border:1px solid var(--line);border-radius:999px;padding:7px 14px;color:var(--cyan);font-size:13px}
.hero{padding:75px 0 45px}.eyebrow{color:var(--cyan);font-weight:700;letter-spacing:.15em;text-transform:uppercase;font-size:12px}h1{font-size:clamp(38px,7vw,76px);line-height:1.05;letter-spacing:-.04em;margin:18px 0}h1 span{color:var(--cyan)}.lead{max-width:700px;color:var(--muted);font-size:19px}
.grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:16px;margin:26px 0}.card{background:linear-gradient(145deg,rgba(16,31,50,.95),rgba(10,22,38,.95));border:1px solid var(--line);border-radius:20px;padding:22px}.card h3{margin:0 0 8px;font-size:18px}.card p{margin:0;color:var(--muted)}.num{font-size:28px;color:var(--cyan);font-weight:800}
.diagram{display:grid;gap:12px;margin:28px 0}.tier{display:flex;align-items:center;justify-content:center;gap:12px;flex-wrap:wrap;padding:18px;border:1px solid var(--line);border-radius:16px;background:#0d1b2d}.node{border:1px solid #385071;border-radius:10px;padding:10px 15px;background:#132943}.arrow{text-align:center;color:var(--cyan);font-size:23px}.footer{margin-top:50px;color:var(--muted);font-size:13px;border-top:1px solid var(--line);padding-top:20px}
</style>
</head>
<body>
<div class="wrap">
<nav class="nav"><div class="brand">⌘ TERRAFORM / TANAY</div><div class="pill">AWS • Infrastructure as Code</div></nav>
<header class="hero"><div class="eyebrow">Built automatically • ${tier_label}</div><h1>Infrastructure<br><span>as code.</span> Built to scale.</h1><p class="lead">Terraform turns infrastructure into versioned, repeatable code. Plan changes before applying, reuse modules, and provision a resilient AWS foundation with confidence.</p></header>
<section class="grid">
<div class="card"><div class="num">01</div><h3>Repeatable</h3><p>Describe once, deploy consistently across environments.</p></div>
<div class="card"><div class="num">02</div><h3>Reviewable</h3><p>Use plans and code review to understand changes before they happen.</p></div>
<div class="card"><div class="num">03</div><h3>Scalable</h3><p>Autoscaling groups adapt capacity as demand changes.</p></div>
<div class="card"><div class="num">04</div><h3>Resilient</h3><p>Spread load and compute across multiple Availability Zones.</p></div>
</section>
<h2>Three-tier AWS architecture</h2>
<p class="lead">A public entry point, private compute layers, and an isolated database layer.</p>
<div class="diagram">
<div class="tier"><strong>PUBLIC TIER</strong><span class="node">Application Load Balancer</span></div><div class="arrow">↓</div>
<div class="tier"><strong>WEB TIER · PRIVATE</strong><span class="node">Auto Scaling Group</span><span class="node">AZ A + AZ B</span></div><div class="arrow">↓</div>
<div class="tier"><strong>APP TIER · PRIVATE</strong><span class="node">Auto Scaling Group</span><span class="node">AZ A + AZ B</span></div><div class="arrow">↓</div>
<div class="tier"><strong>DATA TIER · PRIVATE</strong><span class="node">Multi-AZ RDS MySQL</span></div>
</div>
<div class="card"><h3>Terraform's workflow</h3><p><strong>Write</strong> → <strong>Plan</strong> → <strong>Apply</strong> → <strong>Version</strong> → <strong>Repeat</strong></p></div>
<footer class="footer">This demo page is served by Apache on an EC2 instance provisioned with Terraform. ${tier_label} • Replace this demo with your application.</footer>
</div>
</body>
</html>
HTML
