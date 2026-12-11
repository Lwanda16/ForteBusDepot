<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="TechGurusGroup13.Default" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0"/>
    <title>Forte Bus Depot — Transit Management System</title>
    <style>

/* ══════════════════════════════════════════════════════════
   RESET & BASE
══════════════════════════════════════════════════════════ */
*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

:root {
    --green-dark:   #1C3D1E;
    --green-mid:    #2A5230;
    --green-light:  #D6E8D6;
    --cream:        #F5EDD6;
    --cream-light:  #FDFAF2;
    --gold:         #D4A017;
    --gold-light:   #F0C940;
    --text-dark:    #1a2e1b;
    --text-mid:     #3d5c3f;
    --text-muted:   #6b7c6b;
    --white:        #FFFFFF;
    --radius:       12px;
    --shadow:       0 4px 32px rgba(28,61,30,0.12);
}

html { scroll-behavior: smooth; }

body {
    font-family: 'Segoe UI', system-ui, sans-serif;
    background: var(--cream-light);
    color: var(--text-dark);
    line-height: 1.6;
    overflow-x: hidden;
}

a { text-decoration: none; color: inherit; }
img { max-width: 100%; }

/* ══════════════════════════════════════════════════════════
   NAVBAR
══════════════════════════════════════════════════════════ */
.navbar {
    position: fixed;
    top: 0; left: 0; right: 0;
    z-index: 1000;
    background: rgba(28,61,30,0.97);
    backdrop-filter: blur(12px);
    border-bottom: 1px solid rgba(212,160,23,0.25);
    height: 64px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 40px;
    transition: background 0.3s;
}

.nav-logo {
    display: flex;
    align-items: center;
    gap: 12px;
}

.nav-logo-title {
    font-size: 20px;
    font-weight: 900;
    color: var(--cream);
    letter-spacing: 2.5px;
}

.nav-logo-sub {
    font-size: 9px;
    color: #8ab88a;
    letter-spacing: 1.5px;
    text-transform: uppercase;
}

.nav-links {
    display: flex;
    align-items: center;
    gap: 6px;
    list-style: none;
}

.nav-links a {
    padding: 7px 14px;
    font-size: 13px;
    font-weight: 500;
    color: #b8d4b8;
    border-radius: 8px;
    transition: all 0.15s;
}

.nav-links a:hover {
    color: var(--cream);
    background: rgba(255,255,255,0.08);
}

.nav-cta {
    background: var(--gold) !important;
    color: var(--green-dark) !important;
    font-weight: 700 !important;
    padding: 8px 20px !important;
    border-radius: 20px !important;
}

.nav-cta:hover {
    background: var(--gold-light) !important;
    transform: translateY(-1px);
    box-shadow: 0 4px 16px rgba(212,160,23,0.35) !important;
}

/* ══════════════════════════════════════════════════════════
   HERO
══════════════════════════════════════════════════════════ */
.hero {
    min-height: 100vh;
    background: linear-gradient(
        135deg,
        var(--green-dark) 0%,
        #1e4a20 40%,
        #2d6b31 100%
    );
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 120px 40px 80px;
    position: relative;
    overflow: hidden;
}

/* Animated background grid */
.hero::before {
    content: "";
    position: absolute;
    inset: 0;
    background-image:
        linear-gradient(rgba(212,160,23,0.06) 1px, transparent 1px),
        linear-gradient(90deg, rgba(212,160,23,0.06) 1px, transparent 1px);
    background-size: 60px 60px;
    animation: gridMove 20s linear infinite;
}

@keyframes gridMove {
    0%   { transform: translateY(0); }
    100% { transform: translateY(60px); }
}

/* Pulsing route dots — the signature element */
.route-dot {
    position: absolute;
    border-radius: 50%;
    background: var(--gold);
    animation: routePulse 2.5s ease-in-out infinite;
}

.route-dot:nth-child(1) { width:14px;height:14px;top:20%;left:15%;animation-delay:0s; }
.route-dot:nth-child(2) { width:10px;height:10px;top:35%;left:28%;animation-delay:0.4s; }
.route-dot:nth-child(3) { width:12px;height:12px;top:55%;left:12%;animation-delay:0.8s; }
.route-dot:nth-child(4) { width:8px; height:8px; top:70%;left:22%;animation-delay:1.2s; }
.route-dot:nth-child(5) { width:14px;height:14px;top:25%;right:18%;animation-delay:0.3s; }
.route-dot:nth-child(6) { width:10px;height:10px;top:45%;right:10%;animation-delay:0.9s; }
.route-dot:nth-child(7) { width:12px;height:12px;top:65%;right:20%;animation-delay:0.6s; }
.route-dot:nth-child(8) { width:8px; height:8px; top:80%;right:14%;animation-delay:1.5s; }

.route-line {
    position: absolute;
    background: linear-gradient(90deg,
        transparent, rgba(212,160,23,0.3), transparent);
    height: 1px;
    animation: lineFade 3s ease-in-out infinite;
}
.route-line:nth-child(9)  { width:200px;top:20%;left:15%;transform:rotate(-15deg);animation-delay:0s; }
.route-line:nth-child(10) { width:160px;top:35%;left:28%;transform:rotate(10deg);animation-delay:0.5s; }
.route-line:nth-child(11) { width:180px;top:55%;left:12%;transform:rotate(-5deg);animation-delay:1s; }

@keyframes routePulse {
    0%,100% { transform:scale(1);   opacity:0.9; box-shadow:0 0 0 0 rgba(212,160,23,0.4); }
    50%      { transform:scale(1.2); opacity:1;   box-shadow:0 0 0 12px rgba(212,160,23,0); }
}

@keyframes lineFade {
    0%,100% { opacity:0; }
    50%      { opacity:1; }
}

.hero-content {
    position: relative;
    z-index: 2;
    text-align: center;
    max-width: 800px;
}

.hero-eyebrow {
    display: inline-block;
    background: rgba(212,160,23,0.15);
    border: 1px solid rgba(212,160,23,0.4);
    color: var(--gold);
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 3px;
    text-transform: uppercase;
    padding: 6px 18px;
    border-radius: 20px;
    margin-bottom: 28px;
}

.hero-title {
    font-size: clamp(40px, 7vw, 72px);
    font-weight: 900;
    color: var(--white);
    line-height: 1.08;
    margin-bottom: 24px;
    letter-spacing: -1px;
}

.hero-title span {
    color: var(--gold);
    position: relative;
}

.hero-title span::after {
    content: "";
    position: absolute;
    bottom: -4px;
    left: 0; right: 0;
    height: 3px;
    background: var(--gold);
    border-radius: 2px;
}

.hero-sub {
    font-size: 18px;
    color: #8ab88a;
    max-width: 560px;
    margin: 0 auto 44px;
    line-height: 1.7;
}

.hero-btns {
    display: flex;
    gap: 14px;
    justify-content: center;
    flex-wrap: wrap;
}

.btn-primary {
    background: var(--gold);
    color: var(--green-dark);
    font-weight: 700;
    font-size: 14px;
    padding: 14px 32px;
    border-radius: 30px;
    border: none;
    cursor: pointer;
    transition: all 0.2s;
    letter-spacing: 0.3px;
}

.btn-primary:hover {
    background: var(--gold-light);
    transform: translateY(-2px);
    box-shadow: 0 8px 28px rgba(212,160,23,0.4);
}

.btn-outline {
    background: transparent;
    color: var(--white);
    font-weight: 600;
    font-size: 14px;
    padding: 14px 32px;
    border-radius: 30px;
    border: 1.5px solid rgba(255,255,255,0.35);
    cursor: pointer;
    transition: all 0.2s;
}

.btn-outline:hover {
    border-color: var(--white);
    background: rgba(255,255,255,0.08);
    transform: translateY(-2px);
}

.hero-scroll {
    position: absolute;
    bottom: 32px;
    left: 50%;
    transform: translateX(-50%);
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 8px;
    color: #8ab88a;
    font-size: 11px;
    letter-spacing: 2px;
    text-transform: uppercase;
    animation: bounce 2s ease-in-out infinite;
}

.hero-scroll::after {
    content: "";
    width: 1px;
    height: 40px;
    background: linear-gradient(var(--gold),transparent);
}

@keyframes bounce {
    0%,100% { transform: translateX(-50%) translateY(0); }
    50%      { transform: translateX(-50%) translateY(6px); }
}

/* ══════════════════════════════════════════════════════════
   STATS STRIP
══════════════════════════════════════════════════════════ */
.stats-strip {
    background: var(--green-dark);
    padding: 36px 40px;
    display: flex;
    justify-content: center;
    gap: 0;
    flex-wrap: wrap;
}

.stat-item {
    padding: 16px 48px;
    text-align: center;
    border-right: 1px solid rgba(255,255,255,0.10);
}

.stat-item:last-child { border-right: none; }

.stat-num {
    font-size: 38px;
    font-weight: 900;
    color: var(--gold);
    line-height: 1;
    margin-bottom: 6px;
}

.stat-label {
    font-size: 11px;
    color: #8ab88a;
    text-transform: uppercase;
    letter-spacing: 1.5px;
    font-weight: 500;
}

/* ══════════════════════════════════════════════════════════
   SHARED SECTION STYLES
══════════════════════════════════════════════════════════ */
.section {
    padding: 100px 40px;
}

.section-alt {
    background: var(--cream);
}

.container {
    max-width: 1100px;
    margin: 0 auto;
}

.section-eyebrow {
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 3px;
    text-transform: uppercase;
    color: var(--green-mid);
    margin-bottom: 14px;
    display: flex;
    align-items: center;
    gap: 10px;
}

.section-eyebrow::before {
    content: "";
    width: 28px;
    height: 2px;
    background: var(--gold);
    border-radius: 2px;
}

.section-title {
    font-size: clamp(28px, 4vw, 44px);
    font-weight: 800;
    color: var(--green-dark);
    line-height: 1.15;
    margin-bottom: 20px;
}

.section-sub {
    font-size: 16px;
    color: var(--text-muted);
    max-width: 580px;
    line-height: 1.75;
}

/* ══════════════════════════════════════════════════════════
   ABOUT
══════════════════════════════════════════════════════════ */
#about .about-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 80px;
    align-items: center;
    margin-top: 60px;
}

.about-visual {
    background: linear-gradient(135deg, var(--green-dark), var(--green-mid));
    border-radius: 20px;
    padding: 48px 40px;
    position: relative;
    overflow: hidden;
}

.about-visual::before {
    content: "";
    position: absolute;
    top: -40px; right: -40px;
    width: 200px; height: 200px;
    border-radius: 50%;
    background: rgba(212,160,23,0.12);
}

.about-icon-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 16px;
}

.about-icon-card {
    background: rgba(255,255,255,0.08);
    border: 1px solid rgba(255,255,255,0.12);
    border-radius: 12px;
    padding: 20px 16px;
    text-align: center;
}

.about-icon {
    font-size: 32px;
    margin-bottom: 10px;
    display: block;
}

.about-icon-label {
    font-size: 12px;
    color: #8ab88a;
    font-weight: 600;
    letter-spacing: 0.5px;
}

.about-points {
    list-style: none;
    margin-top: 28px;
    display: flex;
    flex-direction: column;
    gap: 16px;
}

.about-point {
    display: flex;
    gap: 14px;
    align-items: flex-start;
}

.about-point-dot {
    width: 8px;
    height: 8px;
    min-width: 8px;
    border-radius: 50%;
    background: var(--gold);
    margin-top: 8px;
}

.about-point-text {
    font-size: 15px;
    color: var(--text-mid);
    line-height: 1.6;
}

/* ══════════════════════════════════════════════════════════
   SERVICES
══════════════════════════════════════════════════════════ */
.services-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 24px;
    margin-top: 60px;
}

.service-card {
    background: var(--white);
    border: 1px solid rgba(28,61,30,0.10);
    border-radius: var(--radius);
    padding: 36px 28px;
    transition: all 0.22s;
    position: relative;
    overflow: hidden;
}

.service-card::before {
    content: "";
    position: absolute;
    top: 0; left: 0; right: 0;
    height: 3px;
    background: var(--gold);
    transform: scaleX(0);
    transform-origin: left;
    transition: transform 0.3s;
}

.service-card:hover {
    transform: translateY(-6px);
    box-shadow: var(--shadow);
    border-color: rgba(28,61,30,0.20);
}

.service-card:hover::before {
    transform: scaleX(1);
}

.service-icon {
    width: 52px;
    height: 52px;
    border-radius: 14px;
    background: var(--green-light);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 24px;
    margin-bottom: 20px;
}

.service-title {
    font-size: 17px;
    font-weight: 700;
    color: var(--green-dark);
    margin-bottom: 10px;
}

.service-desc {
    font-size: 14px;
    color: var(--text-muted);
    line-height: 1.7;
}

/* ══════════════════════════════════════════════════════════
   HOW IT WORKS
══════════════════════════════════════════════════════════ */
.how-grid {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 32px;
    margin-top: 60px;
    position: relative;
}

.how-grid::before {
    content: "";
    position: absolute;
    top: 28px;
    left: calc(12.5% + 16px);
    right: calc(12.5% + 16px);
    height: 2px;
    background: repeating-linear-gradient(
        90deg,
        var(--gold) 0px, var(--gold) 8px,
        transparent 8px, transparent 20px
    );
}

.how-step {
    text-align: center;
    position: relative;
}

.how-num {
    width: 56px;
    height: 56px;
    border-radius: 50%;
    background: var(--green-dark);
    color: var(--gold);
    font-size: 20px;
    font-weight: 900;
    display: flex;
    align-items: center;
    justify-content: center;
    margin: 0 auto 20px;
    position: relative;
    z-index: 1;
    box-shadow: 0 0 0 6px var(--cream-light);
}

.how-title {
    font-size: 15px;
    font-weight: 700;
    color: var(--green-dark);
    margin-bottom: 10px;
}

.how-desc {
    font-size: 13px;
    color: var(--text-muted);
    line-height: 1.65;
}

/* ══════════════════════════════════════════════════════════
   ROUTES
══════════════════════════════════════════════════════════ */
.routes-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 20px;
    margin-top: 60px;
}

.route-card {
    background: var(--green-dark);
    border-radius: var(--radius);
    padding: 28px 24px;
    color: var(--white);
    position: relative;
    overflow: hidden;
    transition: transform 0.2s;
}

.route-card:hover { transform: translateY(-4px); }

.route-card::after {
    content: "";
    position: absolute;
    bottom: -20px; right: -20px;
    width: 80px; height: 80px;
    border-radius: 50%;
    background: rgba(212,160,23,0.10);
}

.route-id {
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 2px;
    color: var(--gold);
    text-transform: uppercase;
    margin-bottom: 8px;
}

.route-name {
    font-size: 16px;
    font-weight: 700;
    margin-bottom: 12px;
}

.route-meta {
    font-size: 12px;
    color: #8ab88a;
    display: flex;
    gap: 16px;
}

.route-status {
    display: inline-block;
    margin-top: 16px;
    padding: 3px 10px;
    border-radius: 20px;
    font-size: 11px;
    font-weight: 600;
    background: rgba(212,160,23,0.18);
    color: var(--gold);
}

.route-status.active {
    background: rgba(100,200,100,0.18);
    color: #5dc45d;
}

/* ══════════════════════════════════════════════════════════
   CAREERS
══════════════════════════════════════════════════════════ */
.careers-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 20px;
    margin-top: 60px;
}

.career-card {
    background: var(--white);
    border: 1px solid rgba(28,61,30,0.10);
    border-radius: var(--radius);
    padding: 28px 24px;
    display: flex;
    gap: 20px;
    align-items: flex-start;
    transition: all 0.2s;
}

.career-card:hover {
    border-color: var(--green-mid);
    box-shadow: var(--shadow);
}

.career-icon {
    font-size: 28px;
    flex-shrink: 0;
}

.career-type {
    font-size: 10px;
    font-weight: 700;
    letter-spacing: 2px;
    text-transform: uppercase;
    color: var(--gold);
    margin-bottom: 6px;
}

.career-title {
    font-size: 16px;
    font-weight: 700;
    color: var(--green-dark);
    margin-bottom: 8px;
}

.career-desc {
    font-size: 13px;
    color: var(--text-muted);
    line-height: 1.6;
    margin-bottom: 14px;
}

.career-tags {
    display: flex;
    gap: 8px;
    flex-wrap: wrap;
}

.career-tag {
    background: var(--green-light);
    color: var(--green-dark);
    font-size: 11px;
    font-weight: 600;
    padding: 3px 10px;
    border-radius: 20px;
}

.careers-cta {
    margin-top: 48px;
    text-align: center;
}

.careers-cta-box {
    background: linear-gradient(135deg, var(--green-dark), var(--green-mid));
    border-radius: 20px;
    padding: 56px 40px;
    color: var(--white);
}

.careers-cta-title {
    font-size: 28px;
    font-weight: 800;
    margin-bottom: 12px;
    color: var(--white);
}

.careers-cta-sub {
    font-size: 15px;
    color: #8ab88a;
    margin-bottom: 28px;
}

/* ══════════════════════════════════════════════════════════
   CONTACT
══════════════════════════════════════════════════════════ */
.contact-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 60px;
    margin-top: 60px;
}

.contact-info {
    display: flex;
    flex-direction: column;
    gap: 28px;
}

.contact-item {
    display: flex;
    gap: 16px;
    align-items: flex-start;
}

.contact-item-icon {
    width: 44px;
    height: 44px;
    min-width: 44px;
    border-radius: 12px;
    background: var(--green-light);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 20px;
}

.contact-item-label {
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 1.5px;
    text-transform: uppercase;
    color: var(--text-muted);
    margin-bottom: 4px;
}

.contact-item-value {
    font-size: 15px;
    font-weight: 600;
    color: var(--green-dark);
    line-height: 1.5;
}

.contact-form {
    background: var(--white);
    border: 1px solid rgba(28,61,30,0.10);
    border-radius: 16px;
    padding: 36px 32px;
}

.contact-form-title {
    font-size: 18px;
    font-weight: 700;
    color: var(--green-dark);
    margin-bottom: 24px;
}

.form-row {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 14px;
}

.form-field {
    display: flex;
    flex-direction: column;
    gap: 6px;
    margin-bottom: 14px;
}

.form-field label {
    font-size: 12px;
    font-weight: 600;
    color: var(--text-mid);
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

.form-field input,
.form-field textarea,
.form-field select {
    padding: 10px 14px;
    border: 1px solid rgba(28,61,30,0.18);
    border-radius: 8px;
    font-size: 14px;
    font-family: inherit;
    color: var(--text-dark);
    background: var(--cream-light);
    outline: none;
    transition: border-color 0.15s;
    resize: none;
}

.form-field input:focus,
.form-field textarea:focus,
.form-field select:focus {
    border-color: var(--green-mid);
    background: var(--white);
}

.form-msg {
    font-size: 13px;
    color: var(--green-mid);
    font-weight: 600;
    margin-top: 8px;
}

/* ══════════════════════════════════════════════════════════
   MAP STRIP
══════════════════════════════════════════════════════════ */
.map-strip {
    background: var(--green-dark);
    padding: 60px 40px;
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 60px;
    align-items: center;
}

.map-visual {
    background: rgba(255,255,255,0.04);
    border: 1px solid rgba(255,255,255,0.10);
    border-radius: 16px;
    padding: 32px;
    min-height: 200px;
    display: flex;
    align-items: center;
    justify-content: center;
    position: relative;
    overflow: hidden;
}

.map-placeholder-text {
    font-size: 13px;
    color: #5a7a5a;
    text-align: center;
}

.map-info-title {
    font-size: 28px;
    font-weight: 800;
    color: var(--white);
    margin-bottom: 16px;
}

.map-info-sub {
    font-size: 15px;
    color: #8ab88a;
    line-height: 1.7;
    margin-bottom: 28px;
}

.map-address {
    background: rgba(255,255,255,0.06);
    border: 1px solid rgba(255,255,255,0.10);
    border-radius: 12px;
    padding: 20px 24px;
}

.map-address-row {
    display: flex;
    gap: 12px;
    align-items: center;
    padding: 8px 0;
    border-bottom: 1px solid rgba(255,255,255,0.06);
    font-size: 14px;
    color: #b8d4b8;
}

.map-address-row:last-child { border-bottom: none; }

.map-address-row span:first-child {
    font-size: 18px;
    min-width: 26px;
}

/* ══════════════════════════════════════════════════════════
   FOOTER
══════════════════════════════════════════════════════════ */
.site-footer-main {
    background: #0f2210;
    padding: 80px 40px 40px;
}

.footer-grid {
    max-width: 1100px;
    margin: 0 auto;
    display: grid;
    grid-template-columns: 2fr 1fr 1fr 1fr;
    gap: 48px;
    margin-bottom: 60px;
}

.footer-brand-title {
    font-size: 20px;
    font-weight: 900;
    color: var(--cream);
    letter-spacing: 2.5px;
    margin-bottom: 6px;
}

.footer-brand-sub {
    font-size: 9px;
    color: #5a7a5a;
    letter-spacing: 1.5px;
    text-transform: uppercase;
    margin-bottom: 18px;
}

.footer-brand-desc {
    font-size: 13px;
    color: #5a7a5a;
    line-height: 1.75;
    max-width: 280px;
}

.footer-col-title {
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 2px;
    text-transform: uppercase;
    color: #8ab88a;
    margin-bottom: 20px;
}

.footer-links {
    list-style: none;
    display: flex;
    flex-direction: column;
    gap: 12px;
}

.footer-links a {
    font-size: 13px;
    color: #4a6a4c;
    transition: color 0.15s;
}

.footer-links a:hover {
    color: var(--cream);
}

.footer-bottom {
    max-width: 1100px;
    margin: 0 auto;
    padding-top: 32px;
    border-top: 1px solid rgba(255,255,255,0.06);
    display: flex;
    align-items: center;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 12px;
}

.footer-bottom-copy {
    font-size: 12px;
    color: #3a5a3c;
}

.footer-bottom-links {
    display: flex;
    gap: 20px;
}

.footer-bottom-links a {
    font-size: 12px;
    color: #3a5a3c;
    transition: color 0.15s;
}

.footer-bottom-links a:hover { color: #8ab88a; }

/* ══════════════════════════════════════════════════════════
   UTILITIES
══════════════════════════════════════════════════════════ */
.text-gold { color: var(--gold); }
.mt-4 { margin-top: 16px; }

/* Scroll reveal */
.reveal {
    opacity: 0;
    transform: translateY(28px);
    transition: opacity 0.6s ease, transform 0.6s ease;
}
.reveal.visible {
    opacity: 1;
    transform: none;
}

    </style>
</head>
<body>

<!-- ══ NAVBAR ═══════════════════════════════════════════════ -->
<nav class="navbar">
    <div class="nav-logo">
        <div>
            <div class="nav-logo-title">FORTE BUS</div>
            <div class="nav-logo-sub">Transit Management System</div>
        </div>
    </div>
    <ul class="nav-links">
        <li><a href="#about">About Us</a></li>
        <li><a href="#services">Services</a></li>
        <li><a href="#routes">Routes</a></li>
        <li><a href="#careers">Careers</a></li>
        <li><a href="#contact">Contact</a></li>
        <li><a href="/Login.aspx" class="nav-cta">Sign In</a></li>
    </ul>
</nav>

<!-- ══ HERO ═════════════════════════════════════════════════ -->
<section class="hero">

    <div class="hero-content">
        <div class="hero-eyebrow">
            East London · South Africa · Est. 2026
        </div>
        <h1 class="hero-title">
            Moving People.<br/>
            <span>Powering Progress.</span>
        </h1>
        <p class="hero-sub">
            Forte Bus Depot operates a modern fleet of buses
            across East London and the Eastern Cape.
            Our digital transit management system keeps
            every route, driver and passenger connected
            in real time.
        </p>
        <div class="hero-btns">

                <a href="<%= ResolveUrl("~/Register.aspx") %>"
                    class="btn-primary">
                    Register as Passenger
                </a>

                <a href="#about" class="btn-outline">
                    Learn More ↓
                </a>

        </div>
    </div>

</section>

<!-- ══ STATS STRIP ═══════════════════════════════════════════ -->
<div class="stats-strip">
    <div class="stat-item">
        <div class="stat-num">
            <asp:Literal ID="litBuses"
                runat="server" Text="—"/>
        </div>
        <div class="stat-label">Buses in Fleet</div>
    </div>
    <div class="stat-item">
        <div class="stat-num">
            <asp:Literal ID="litRoutes"
                runat="server" Text="—"/>
        </div>
        <div class="stat-label">Active Routes</div>
    </div>
    <div class="stat-item">
        <div class="stat-num">
            <asp:Literal ID="litDrivers"
                runat="server" Text="—"/>
        </div>
        <div class="stat-label">
            Professional Drivers
        </div>
    </div>
    <div class="stat-item">
        <div class="stat-num">
            <asp:Literal ID="litPassengers"
                runat="server" Text="—"/>
        </div>
        <div class="stat-label">
            Registered Passengers
        </div>
    </div>
    <div class="stat-item">
        <div class="stat-num">11 Months</div>
        <div class="stat-label">Years of Service</div>
    </div>
</div>

<!-- ══ ABOUT ═════════════════════════════════════════════════ -->
<section class="section" id="about">
    <div class="container">
        <div class="section-eyebrow">Who We Are</div>
        <h2 class="section-title">
            Connecting communities<br/>
            across the Eastern Cape
        </h2>
        <p class="section-sub">
            Forte Bus Depot has served the greater East London
            area since January 2026. We operate a modern, managed fleet
            with a focus on safety, punctuality and community
            accessibility.
        </p>

        <div class="about-grid reveal">
            <div class="about-visual">
                <div class="about-icon-grid">
                    <div class="about-icon-card">
                        <span class="about-icon">🚌</span>
                        <div class="about-icon-label">Fleet Management</div>
                    </div>
                    <div class="about-icon-card">
                        <span class="about-icon">🗺</span>
                        <div class="about-icon-label">Route Planning</div>
                    </div>
                    <div class="about-icon-card">
                        <span class="about-icon">👤</span>
                        <div class="about-icon-label">Driver Scheduling</div>
                    </div>
                    <div class="about-icon-card">
                        <span class="about-icon">🔧</span>
                        <div class="about-icon-label">Maintenance Tracking</div>
                    </div>
                </div>
            </div>

            <div>
                <ul class="about-points">
                    <li class="about-point">
                        <div class="about-point-dot"></div>
                        <div class="about-point-text">
                            <strong>Safety first</strong> — every bus
                            undergoes scheduled maintenance tracked
                            digitally, eliminating the paper diary
                            system that caused missed services.
                        </div>
                    </li>
                    <li class="about-point">
                        <div class="about-point-dot"></div>
                        <div class="about-point-text">
                            <strong>Community focused</strong> — our
                            routes connect town centres, schools,
                            hospitals, industrial areas and
                            residential suburbs across East London.
                        </div>
                    </li>
                    <li class="about-point">
                        <div class="about-point-dot"></div>
                        <div class="about-point-text">
                            <strong>Digital transformation</strong> —
                            our transit management system replaced
                            paper-based processes with a live digital
                            platform accessible to all staff roles.
                        </div>
                    </li>
                    <li class="about-point">
                        <div class="about-point-dot"></div>
                        <div class="about-point-text">
                            <strong>Accessible ticketing</strong> —
                            passengers can search routes, check seat
                            availability, and purchase tickets online
                            without visiting the depot counter.
                        </div>
                    </li>
                </ul>
            </div>
        </div>
    </div>
</section>

<!-- ══ SERVICES ══════════════════════════════════════════════ -->
<section class="section section-alt" id="services">
    <div class="container">
        <div class="section-eyebrow">What We Offer</div>
        <h2 class="section-title">
            Everything the depot needs<br/>
            in one platform
        </h2>
        <p class="section-sub">
            Our transit management system provides a complete
            digital solution for every role — from the System
            Administrator managing the fleet to the passenger
            buying a ticket.
        </p>

        <div class="services-grid reveal">
            <div class="service-card">
                <div class="service-icon">⬡</div>
                <div class="service-title">Live Dashboard</div>
                <div class="service-desc">
                    Real-time fleet statistics, active route counts,
                    driver status, and maintenance alerts — all on
                    one screen without collecting paper records.
                </div>
            </div>
            <div class="service-card">
                <div class="service-icon">🚌</div>
                <div class="service-title">Fleet Management</div>
                <div class="service-desc">
                    Register buses, update their status, track which
                    route each bus is assigned to, and manage the
                    entire fleet register digitally.
                </div>
            </div>
            <div class="service-card">
                <div class="service-icon">🗺</div>
                <div class="service-title">Route Planning</div>
                <div class="service-desc">
                    Create routes, assign buses and drivers,
                    set frequencies and schedules — all changes
                    visible to drivers instantly without paper
                    noticeboards.
                </div>
            </div>
            <div class="service-card">
                <div class="service-icon">👤</div>
                <div class="service-title">Driver Portal</div>
                <div class="service-desc">
                    Drivers access their shift details, log fuel
                    fill-ups, submit passenger counts and report
                    maintenance issues — from any depot computer
                    or tablet.
                </div>
            </div>
            <div class="service-card">
                <div class="service-icon">🔧</div>
                <div class="service-title">Maintenance Tracking</div>
                <div class="service-desc">
                    Colour-coded maintenance due lists, overdue
                    service alerts on the dashboard, and complete
                    service history per bus — no missed services.
                </div>
            </div>
            <div class="service-card">
                <div class="service-icon">🎟</div>
                <div class="service-title">Online Ticketing</div>
                <div class="service-desc">
                    Passengers search routes, check for disruptions,
                    and purchase single, return, day pass, weekly or
                    monthly tickets online — no queue at the counter.
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ══ HOW IT WORKS ══════════════════════════════════════════ -->
<section class="section" id="how">
    <div class="container">
        <div class="section-eyebrow">Getting Started</div>
        <h2 class="section-title">
            Up and running in minutes
        </h2>

        <div class="how-grid reveal">
            <div class="how-step">
                <div class="how-num">1</div>
                <div class="how-title">Create Account</div>
                <div class="how-desc">
                    Register as a Passenger or Bus Driver.
                    Fill in your details, choose a username
                    and password, and your account is ready.
                </div>
            </div>
            <div class="how-step">
                <div class="how-num">2</div>
                <div class="how-title">Sign In</div>
                <div class="how-desc">
                    Log in with your username and password.
                    The system takes you directly to your
                    portal — no extra steps.
                </div>
            </div>
            <div class="how-step">
                <div class="how-num">3</div>
                <div class="how-title">Use Your Portal</div>
                <div class="how-desc">
                    Access the tools for your role — check
                    routes and buy tickets as a Passenger, or
                    log fuel and view your shift as a Driver.
                </div>
            </div>
            <div class="how-step">
                <div class="how-num">4</div>
                <div class="how-title">Stay Connected</div>
                <div class="how-desc">
                    Service alerts keep you informed of any
                    disruptions or delays in real time.
                    Everything updates live from the database.
                </div>
            </div>
        </div>
    </div>
</section>
    
<!-- ══ ROUTES ════════════════════════════════════════════════ -->
<section class="section section-alt" id="routes">
    <div class="container">
        <div class="section-eyebrow">Our Network</div>
        <h2 class="section-title">
            Serving East London<br/>
            and surrounds
        </h2>
        <p class="section-sub">
            Forte Bus Depot operates scheduled routes connecting
            key destinations across the greater East London area.
            Register and log in to view live timetables and
            buy tickets.
        </p>

        <div style="text-align:center;margin-top:40px;">
            <p style="color:var(--text-muted);font-size:14px;
                      margin-bottom:18px;">
                Log in to view live timetables, check seat
                availability and buy tickets for any route.
            </p>
            <a href="/Login.aspx" class="btn-primary">
                View Live Timetables
            </a>
        </div>
    </div>
</section>

<!-- ══ CAREERS ═══════════════════════════════════════════════ -->
<section class="section" id="careers">
    <div class="container">
        <div class="section-eyebrow">Join Our Team</div>
        <h2 class="section-title">
            Build a career that<br/>
            moves people forward
        </h2>
        <p class="section-sub">
            Forte Bus Depot is growing. We are looking for
            dedicated people who take pride in keeping
            communities connected.
        </p>

        <div class="careers-grid reveal">
            <div class="career-card">
                <div class="career-icon"></div>
                <div>
                    <div class="career-type">Full Time</div>
                    <div class="career-title">
                        Professional Bus Driver
                    </div>
                    <div class="career-desc">
                        Operate scheduled routes across the
                        East London area. Valid EC or EC1 licence
                        required. Experience in public transport
                        preferred.
                    </div>
                    <div class="career-tags">
                        <span class="career-tag">EC Licence</span>
                        <span class="career-tag">
                            Shift Work
                        </span>
                        <span class="career-tag">
                            East London
                        </span>
                    </div>
                </div>
            </div>
            <div class="career-card">
                <div class="career-icon"></div>
                <div>
                    <div class="career-type">Full Time</div>
                    <div class="career-title">
                        Fleet Maintenance Technician
                    </div>
                    <div class="career-desc">
                        Perform scheduled maintenance on our bus
                        fleet. Automotive qualification required.
                        Experience with diesel vehicles preferred.
                    </div>
                    <div class="career-tags">
                        <span class="career-tag">
                            Diesel Mechanic
                        </span>
                        <span class="career-tag">
                            Qualified
                        </span>
                        <span class="career-tag">
                            Full Time
                        </span>
                    </div>
                </div>
            </div>
            <div class="career-card">
                <div class="career-icon"></div>
                <div>
                    <div class="career-type">
                        Contract · 12 Months
                    </div>
                    <div class="career-title">
                        Route Scheduler
                    </div>
                    <div class="career-desc">
                        Plan and optimise bus routes and driver
                        schedules. Analytical background and
                        experience with transport logistics required.
                    </div>
                    <div class="career-tags">
                        <span class="career-tag">Logistics</span>
                        <span class="career-tag">Analysis</span>
                        <span class="career-tag">Contract</span>
                    </div>
                </div>
            </div>
            <div class="career-card">
                <div class="career-icon"></div>
                <div>
                    <div class="career-type">Part Time</div>
                    <div class="career-title">
                        Passenger Services Agent
                    </div>
                    <div class="career-desc">
                        Assist passengers with ticketing, route
                        enquiries and service updates at the
                        depot counter and via our digital system.
                    </div>
                    <div class="career-tags">
                        <span class="career-tag">
                            Customer Service
                        </span>
                        <span class="career-tag">Part Time</span>
                        <span class="career-tag">
                            Entry Level
                        </span>
                    </div>
                </div>
            </div>
        </div>

        <div class="careers-cta">
            <div class="careers-cta-box">
                <div class="careers-cta-title">
                    Don't see the right role?
                </div>
                <div class="careers-cta-sub">
                    Send us your CV and we will keep you in
                    mind for future opportunities.
                </div>
                <a href="#contact" class="btn-primary">
                    Send Your CV
                </a>
            </div>
        </div>
    </div>
</section>

<!-- ══ CONTACT ═══════════════════════════════════════════════ -->
<section class="section section-alt" id="contact">
    <div class="container">
        <div class="section-eyebrow">Get In Touch</div>
        <h2 class="section-title">
            We are here to help
        </h2>
        <p class="section-sub">
            Have a question about our routes, services or
            careers? Reach out — our team responds within
            one business day.
        </p>

        <div class="contact-grid reveal">
            <div class="contact-info">
                <div class="contact-item">
                    <div class="contact-item-icon">📍</div>
                    <div>
                        <div class="contact-item-label">
                            Depot Address
                        </div>
                        <div class="contact-item-value">
                            14 Depot Road, Industrial Area<br/>
                            East London, 5201<br/>
                            Eastern Cape, South Africa
                        </div>
                    </div>
                </div>
                <div class="contact-item">
                    <div class="contact-item-icon">📞</div>
                    <div>
                        <div class="contact-item-label">
                            Phone
                        </div>
                        <div class="contact-item-value">
                            +27 43 700 1234 (General)<br/>
                            +27 43 700 1235 (Bookings)<br/>
                            +27 43 700 1236 (HR / Careers)
                        </div>
                    </div>
                </div>
                <div class="contact-item">
                    <div class="contact-item-icon">📧</div>
                    <div>
                        <div class="contact-item-label">
                            Email
                        </div>
                        <div class="contact-item-value">
                            info@fortebusdepot.co.za<br/>
                            bookings@fortebusdepot.co.za<br/>
                            careers@fortebusdepot.co.za
                        </div>
                    </div>
                </div>
                <div class="contact-item">
                    <div class="contact-item-icon">🕐</div>
                    <div>
                        <div class="contact-item-label">
                            Operating Hours
                        </div>
                        <div class="contact-item-value">
                            Monday – Friday: 05:00 – 22:00<br/>
                            Saturday: 06:00 – 20:00<br/>
                            Sunday & Public Holidays: 07:00 – 18:00
                        </div>
                    </div>
                </div>
            </div>

            <div class="contact-form">
                <div class="contact-form-title">
                    Send us a message
                </div>
                <div class="form-row">
                    <div class="form-field">
                        <label>First Name</label>
                        <input type="text" id="cfFirstName"
                               placeholder="Your first name"/>
                    </div>
                    <div class="form-field">
                        <label>Last Name</label>
                        <input type="text" id="cfLastName"
                               placeholder="Your last name"/>
                    </div>
                </div>
                <div class="form-field">
                    <label>Email Address</label>
                    <input type="email" id="cfEmail"
                           placeholder="your@email.com"/>
                </div>
                <div class="form-field">
                    <label>Subject</label>
                    <select id="cfSubject">
                        <option value="">
                            -- Select a subject --
                        </option>
                        <option>Route enquiry</option>
                        <option>Ticketing / Booking</option>
                        <option>Careers / CV submission</option>
                        <option>Complaint or feedback</option>
                        <option>Lost property</option>
                        <option>General enquiry</option>
                    </select>
                </div>
                <div class="form-field">
                    <label>Message</label>
                    <textarea id="cfMessage" rows="4"
                        placeholder="Write your message here...">
                    </textarea>
                </div>
                <button class="btn-primary"
                        style="width:100%;"
                        onclick="submitContact()">
                    Send Message
                </button>
                <div class="form-msg" id="cfMsg"></div>
            </div>
        </div>
    </div>
</section>

<!-- ══ MAP STRIP ═════════════════════════════════════════════ -->
<div class="map-strip">
    <div class="map-visual">
        <div class="map-placeholder-text">
            🗺 Map placeholder<br/>
            <span style="font-size:11px;">
                14 Depot Road, Industrial Area<br/>
                East London, 5201
            </span>
        </div>
    </div>
    <div>
        <div class="map-info-title">
            Find the Forte Bus Depot
        </div>
        <div class="map-info-sub">
            Our main depot is centrally located in the
            East London Industrial Area, with easy access
            from all major routes.
        </div>
        <div class="map-address">
            <div class="map-address-row">
                <span>📍</span>
                <span>14 Depot Road, Industrial Area,
                    East London, 5201</span>
            </div>
            <div class="map-address-row">
                <span>🚌</span>
                <span>All R01–R06 routes stop at the
                    Central Station terminal</span>
            </div>
            <div class="map-address-row">
                <span>🅿</span>
                <span>Free parking available at the depot
                    for visitors</span>
            </div>
            <div class="map-address-row">
                <span>♿</span>
                <span>Wheelchair accessible entrance and
                    low-floor buses available</span>
            </div>
        </div>
    </div>
</div>

<!-- ══ FOOTER ════════════════════════════════════════════════ -->
<footer class="site-footer-main">
    <div class="footer-grid">
        <div>
            <div class="footer-brand-title">FORTE BUS</div>
            <div class="footer-brand-sub">
                Transit Management System
            </div>
            <div class="footer-brand-desc">
                Forte Bus Depot has connected communities
                across East London and the Eastern Cape since
                2026. Safe, reliable and affordable public
                transport for everyone.
            </div>
        </div>

        <div>
            <div class="footer-col-title">Quick Links</div>
            <ul class="footer-links">
                <li><a href="#about">About Us</a></li>
                <li><a href="#services">Our Services</a></li>
                <li><a href="#routes">Routes</a></li>
                <li><a href="#careers">Careers</a></li>
                <li><a href="#contact">Contact</a></li>
            </ul>
        </div>

        <div>
            <div class="footer-col-title">System</div>
            <ul class="footer-links">
                <li>
                    <% if (Session["Role"] != null) { %>

                        <% if (Session["Role"].ToString() == "admin") { %>
                            <a href="<%= ResolveUrl("~/Dashboard.aspx") %>"
                                class="nav-cta">
                                 Go to Dashboard
                            </a>

                        <% } else if (Session["Role"].ToString() == "driver") { %>
                            <a href="<%= ResolveUrl("~/DriverPortal.aspx") %>"
                                class="nav-cta">
                                 Go to Portal
                            </a>

                        <% } else { %>
                            <a href="<%= ResolveUrl("~/PassengerPortal.aspx") %>"
                                class="nav-cta">
                                 Go to Portal
                            </a>
                        <% } %>

                        <% } else { %>

                            <a href="<%= ResolveUrl("~/Login.aspx") %>"
                                class="nav-cta">
                                 Sign In
                            </a>

                    <% } %>
                </li>
                <li>
                    <a href="/Register.aspx">
                        Registrer
                    </a>
                </li>
                <li>
                    <a href="/ForgotPassword.aspx">
                        Forgot Password
                    </a>
                </li>
            </ul>
        </div>

        <div>
            <div class="footer-col-title">Contact</div>
            <ul class="footer-links">
                <li>
                    <a href="tel:+27437001234">
                        +27 43 700 1234
                    </a>
                </li>
                <li>
                    <a href="mailto:info@fortebusdepot.co.za">
                        info@fortebusdepot.co.za
                    </a>
                </li>
                <li>East London, 5201</li>
                <li>
                    Mon–Fri: 05:00 – 22:00
                </li>
            </ul>
        </div>
    </div>

    <div class="footer-bottom">
        <div class="footer-bottom-copy">
            © <%= DateTime.Now.Year %> Forte Bus Depot.
            All rights reserved. TECHGURUS Group 13 |
            IFS303E | University of Fort Hare.
        </div>
        <div class="footer-bottom-links">
            <a href="#" onclick="openModal('privacy')">
               Privacy Policy
               </a>
           <a href="#" onclick="openModal('terms')">
              Terms of Use
              </a>
           <a href="#" onclick="openModal('accessibility')">
              Accessibility
              </a>
        </div>
    </div>
</footer>

<script>
// ── CONTACT FORM ───────────────────────────────────────────
function submitContact() {
    var first   = document.getElementById('cfFirstName').value.trim();
    var last    = document.getElementById('cfLastName').value.trim();
    var email   = document.getElementById('cfEmail').value.trim();
    var subject = document.getElementById('cfSubject').value;
    var msg     = document.getElementById('cfMessage').value.trim();
    var out     = document.getElementById('cfMsg');

    if (!first || !last || !email || !subject || !msg) {
        out.style.color = '#8B2020';
        out.textContent = '⚠️ Please fill in all fields.';
        return;
    }
    if (!/^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(email)) {
        out.style.color = '#8B2020';
        out.textContent = '⚠️ Please enter a valid email address.';
        return;
    }
    out.style.color = 'var(--green-mid)';
    out.textContent = '✅ Thank you ' + first +
        '! Your message has been sent. We will be in touch within one business day.';

    document.getElementById('cfFirstName').value = '';
    document.getElementById('cfLastName').value  = '';
    document.getElementById('cfEmail').value     = '';
    document.getElementById('cfSubject').value   = '';
    document.getElementById('cfMessage').value   = '';
}

// ── SCROLL REVEAL ──────────────────────────────────────────
var observer = new IntersectionObserver(function(entries) {
    entries.forEach(function(e) {
        if (e.isIntersecting) {
            e.target.classList.add('visible');
            observer.unobserve(e.target);
        }
    });
}, { threshold: 0.12 });

document.querySelectorAll('.reveal').forEach(function(el) {
    observer.observe(el);
});

// ── NAVBAR SCROLL EFFECT ───────────────────────────────────
window.addEventListener('scroll', function() {
    var nav = document.querySelector('.navbar');
    if (window.scrollY > 60) {
        nav.style.background = 'rgba(15,34,16,0.99)';
        nav.style.boxShadow  = '0 2px 24px rgba(0,0,0,0.3)';
    } else {
        nav.style.background = 'rgba(28,61,30,0.97)';
        nav.style.boxShadow  = 'none';
    }
});
</script>

    <!-- ══ MODALS ═══════════════════════════════════════════════ -->
<div id="modalOverlay" onclick="closeModal()"
     style="display:none;position:fixed;inset:0;
            background:rgba(0,0,0,0.55);
            z-index:2000;backdrop-filter:blur(4px);">
</div>

<div id="modalBox"
     style="display:none;position:fixed;
            top:50%;left:50%;
            transform:translate(-50%,-50%);
            z-index:2001;
            background:#fffdf5;
            border-radius:16px;
            width:min(680px,92vw);
            max-height:80vh;
            overflow-y:auto;
            box-shadow:0 24px 80px rgba(0,0,0,0.25);
            padding:48px 44px;">

    <button onclick="closeModal()"
            style="position:sticky;top:0;float:right;
                   background:none;border:none;
                   font-size:22px;cursor:pointer;
                   color:#6b7c6b;line-height:1;
                   margin-bottom:8px;">
        ✕
    </button>

    <!-- PRIVACY POLICY -->
    <div id="modal-privacy" class="modal-content"
         style="display:none;">
        <div style="font-size:11px;font-weight:700;
                    letter-spacing:3px;text-transform:uppercase;
                    color:#2A5230;margin-bottom:12px;">
            Legal
        </div>
        <h2 style="font-size:26px;font-weight:800;
                   color:#1C3D1E;margin-bottom:8px;">
            Privacy Policy
        </h2>
        <p style="font-size:12px;color:#6b7c6b;
                  margin-bottom:28px;">
            Last updated: August 2026
        </p>

        <h3 style="font-size:15px;font-weight:700;
                   color:#1C3D1E;margin-bottom:8px;">
            1. Information We Collect
        </h3>
        <p style="font-size:14px;color:#3d5c3f;
                  line-height:1.75;margin-bottom:20px;">
            When you register on the Forte Bus Depot Transit
            Management System, we collect your full name,
            South African ID number, phone number, email
            address, username and password. This information
            is used solely to create and manage your account
            and to provide you with the services appropriate
            to your role.
        </p>

        <h3 style="font-size:15px;font-weight:700;
                   color:#1C3D1E;margin-bottom:8px;">
            2. How We Use Your Information
        </h3>
        <p style="font-size:14px;color:#3d5c3f;
                  line-height:1.75;margin-bottom:20px;">
            Your personal information is used to authenticate
            your login, assign you to the correct user portal,
            and maintain records of your activity within the
            system. Ticket purchase records are stored to
            allow you to view your booking history. Fuel logs
            submitted by drivers are linked to your account
            for operational reporting purposes.
        </p>

        <h3 style="font-size:15px;font-weight:700;
                   color:#1C3D1E;margin-bottom:8px;">
            3. Data Storage and Security
        </h3>
        <p style="font-size:14px;color:#3d5c3f;
                  line-height:1.75;margin-bottom:20px;">
            All data is stored in a Microsoft SQL Server
            database hosted on the Forte Bus Depot internal
            network. Access to your data is restricted to
            users with the System Administrator role.
            Passwords are stored using case-sensitive
            comparison. We recommend that you choose a strong
            password and do not share your login credentials
            with anyone.
        </p>

        <h3 style="font-size:15px;font-weight:700;
                   color:#1C3D1E;margin-bottom:8px;">
            4. Your Rights
        </h3>
        <p style="font-size:14px;color:#3d5c3f;
                  line-height:1.75;margin-bottom:20px;">
            You have the right to view and update your
            profile information at any time via the My
            Profile page. You may also delete your account
            permanently from the Delete My Account page.
            Deleting your account removes all your personal
            information from our system.
        </p>

        <h3 style="font-size:15px;font-weight:700;
                   color:#1C3D1E;margin-bottom:8px;">
            5. Contact
        </h3>
        <p style="font-size:14px;color:#3d5c3f;
                  line-height:1.75;">
            For any privacy-related enquiries, contact us
            at info@fortebusdepot.co.za or call
            +27 43 700 1234.
        </p>
    </div>

    <!-- TERMS OF USE -->
    <div id="modal-terms" class="modal-content"
         style="display:none;">
        <div style="font-size:11px;font-weight:700;
                    letter-spacing:3px;text-transform:uppercase;
                    color:#2A5230;margin-bottom:12px;">
            Legal
        </div>
        <h2 style="font-size:26px;font-weight:800;
                   color:#1C3D1E;margin-bottom:8px;">
            Terms of Use
        </h2>
        <p style="font-size:12px;color:#6b7c6b;
                  margin-bottom:28px;">
            Last updated: August 2026
        </p>

        <h3 style="font-size:15px;font-weight:700;
                   color:#1C3D1E;margin-bottom:8px;">
            1. Acceptance of Terms
        </h3>
        <p style="font-size:14px;color:#3d5c3f;
                  line-height:1.75;margin-bottom:20px;">
            By registering for and using the Forte Bus Depot
            Transit Management System, you agree to be bound
            by these Terms of Use. If you do not agree to
            these terms, you may not use the system.
        </p>

        <h3 style="font-size:15px;font-weight:700;
                   color:#1C3D1E;margin-bottom:8px;">
            2. User Accounts
        </h3>
        <p style="font-size:14px;color:#3d5c3f;
                  line-height:1.75;margin-bottom:20px;">
            You are responsible for maintaining the
            confidentiality of your username and password.
            You agree to provide accurate and truthful
            information at registration, including your
            correct South African ID number. Any account
            found to contain false information may be
            suspended or deleted by the System Administrator.
        </p>

        <h3 style="font-size:15px;font-weight:700;
                   color:#1C3D1E;margin-bottom:8px;">
            3. Acceptable Use
        </h3>
        <p style="font-size:14px;color:#3d5c3f;
                  line-height:1.75;margin-bottom:20px;">
            You may only use this system for its intended
            purpose — managing and accessing bus transit
            services at the Forte Bus Depot. You may not
            attempt to access areas of the system beyond
            your assigned role, share your login credentials,
            submit false fuel logs or maintenance records,
            or use the system to harass other users.
        </p>

        <h3 style="font-size:15px;font-weight:700;
                   color:#1C3D1E;margin-bottom:8px;">
            4. Account Suspension and Deletion
        </h3>
        <p style="font-size:14px;color:#3d5c3f;
                  line-height:1.75;margin-bottom:20px;">
            The System Administrator reserves the right to
            suspend or permanently delete any account that
            violates these terms, is reported by other users,
            or is found to be inactive for an extended
            period. You may delete your own account at any
            time via the Delete My Account page.
        </p>

        <h3 style="font-size:15px;font-weight:700;
                   color:#1C3D1E;margin-bottom:8px;">
            5. Limitation of Liability
        </h3>
        <p style="font-size:14px;color:#3d5c3f;
                  line-height:1.75;">
            Forte Bus Depot provides this system on an
            as-is basis. We are not liable for any service
            disruptions, data loss or technical errors that
            may occur. For urgent transport needs, please
            contact our depot directly on +27 43 700 1234.
        </p>
    </div>

    <!-- ACCESSIBILITY -->
    <div id="modal-accessibility" class="modal-content"
         style="display:none;">
        <div style="font-size:11px;font-weight:700;
                    letter-spacing:3px;text-transform:uppercase;
                    color:#2A5230;margin-bottom:12px;">
            Accessibility
        </div>
        <h2 style="font-size:26px;font-weight:800;
                   color:#1C3D1E;margin-bottom:8px;">
            Accessibility Statement
        </h2>
        <p style="font-size:12px;color:#6b7c6b;
                  margin-bottom:28px;">
            Last updated: August 2026
        </p>

        <h3 style="font-size:15px;font-weight:700;
                   color:#1C3D1E;margin-bottom:8px;">
            Our Commitment
        </h3>
        <p style="font-size:14px;color:#3d5c3f;
                  line-height:1.75;margin-bottom:20px;">
            Forte Bus Depot is committed to making our
            transit services and digital systems accessible
            to all members of the community, including
            persons with disabilities. We continually work
            to improve the accessibility of our website and
            system portal.
        </p>

        <h3 style="font-size:15px;font-weight:700;
                   color:#1C3D1E;margin-bottom:8px;">
            Physical Accessibility
        </h3>
        <p style="font-size:14px;color:#3d5c3f;
                  line-height:1.75;margin-bottom:20px;">
            Our depot building has a wheelchair-accessible
            entrance on Depot Road. Low floor buses are
            available on selected routes to assist passengers
            who use wheelchairs or have mobility challenges.
            Please contact us in advance at
            +27 43 700 1234 to confirm low floor bus
            availability on your route.
        </p>

        <h3 style="font-size:15px;font-weight:700;
                   color:#1C3D1E;margin-bottom:8px;">
            Digital Accessibility
        </h3>
        <p style="font-size:14px;color:#3d5c3f;
                  line-height:1.75;margin-bottom:20px;">
            The Forte Bus Depot Transit Management System
            is designed to be usable on desktop and tablet
            devices. All form fields include clear labels.
            Error messages are displayed in plain language
            to guide users. The colour scheme meets minimum
            contrast requirements for readability.
        </p>

        <h3 style="font-size:15px;font-weight:700;
                   color:#1C3D1E;margin-bottom:8px;">
            Reporting an Accessibility Issue
        </h3>
        <p style="font-size:14px;color:#3d5c3f;
                  line-height:1.75;">
            If you experience any difficulty accessing our
            system or services, please contact us at
            info@fortebusdepot.co.za or call
            +27 43 700 1234. We aim to respond to all
            accessibility enquiries within two business days.
        </p>
    </div>

</div>

<script>
    function openModal(id) {
        // Hide all content panels
        document.querySelectorAll('.modal-content')
            .forEach(function (el) {
                el.style.display = 'none';
            });

        // Show the one requested
        document.getElementById('modal-' + id)
            .style.display = 'block';

        // Show overlay and box
        document.getElementById('modalOverlay')
            .style.display = 'block';
        document.getElementById('modalBox')
            .style.display = 'block';

        // Prevent page scroll while modal is open
        document.body.style.overflow = 'hidden';
    }

    function closeModal() {
        document.getElementById('modalOverlay')
            .style.display = 'none';
        document.getElementById('modalBox')
            .style.display = 'none';
        document.body.style.overflow = '';
    }

    // Close modal on Escape key
    document.addEventListener('keydown', function (e) {
        if (e.key === 'Escape') closeModal();
    });
</script>

</body>
</html>