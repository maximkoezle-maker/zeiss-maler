$ErrorActionPreference = "Stop"
$base_dir = "C:\Users\maxim\.gemini\antigravity\scratch\zeiss-maler"

# Array of hash tables for businesses
$businesses = @(
    @{ id="malerbetrieb-domsch"; name="Malerbetrieb Domsch"; email="malerarbeiten-domsch@web.de"; trade="Maler & Lackierer"; location="Dresden"; hero_bg="hero_haus.png"; emoji="🎨"; s1_title="Innenanstriche"; s1_desc="Hochwertige Farbgestaltung für Wohnräume."; s2_title="Fassaden"; s2_desc="Wetterfester Schutz und neue Optik für Ihr Haus."; s3_title="Tapezieren"; s3_desc="Präzises Tapezieren aller Tapetenarten." },
    @{ id="malerbetrieb-renner"; name="Rene Renner Malerbetrieb"; email="renerenner@gmx.de"; trade="Malerhandwerk"; location="Dresden-Jägerpark"; hero_bg="hero_haus.png"; emoji="🖌️"; s1_title="Malerarbeiten"; s1_desc="Professionelle Wand- und Deckengestaltung."; s2_title="Lackieren"; s2_desc="Schutz und Veredelung für Holz und Metall."; s3_title="Bodenbeläge"; s3_desc="Verlegung von Laminat und Designböden." },
    @{ id="raumdesign-bendlin"; name="Torsten Bendlin RAUMDESIGN"; email="til-bendlin@gmx.de"; trade="Raumausstattung & Design"; location="Dresden"; hero_bg="hero_holz.png"; emoji="✨"; s1_title="Raumkonzepte"; s1_desc="Ganzheitliche Gestaltung für Ihr Zuhause."; s2_title="Sonnenschutz"; s2_desc="Moderne Plissees und Jalousien nach Maß."; s3_title="Wandgestaltung"; s3_desc="Exklusive Spachteltechniken und Tapeten." },
    @{ id="tischlerei-goebel"; name="Tischlerei Göbel"; email="tischlerei-goebel@gmx.de"; trade="Möbel- & Innenausbau"; location="Dresden"; hero_bg="hero_holz.png"; emoji="🪚"; s1_title="Maßmöbel"; s1_desc="Individuelle Möbelstücke und Einbauschränke."; s2_title="Innenausbau"; s2_desc="Wandverkleidungen und Raumteiler aus Holz."; s3_title="Reparaturen"; s3_desc="Fachgerechte Aufarbeitung alter Möbel." },
    @{ id="moebeltischlerei-franz"; name="Möbeltischlerei Tom Franz"; email="Tischlerei-Franz@t-online.de"; trade="Holzhandwerk & Design"; location="Dresden"; hero_bg="hero_holz.png"; emoji="🪵"; s1_title="Möbelbau"; s1_desc="Hochwertige Unikate aus Massivholz."; s2_title="Küchen"; s2_desc="Planung und Bau individueller Traumküchen."; s3_title="Treppenbau"; s3_desc="Stilvolle Holztreppen nach Maß." },
    @{ id="dachdecker-patrzynski"; name="Dachdecker Rocco Patrzynski"; email="patrzynski@gmx.de"; trade="Dach- & Fassadenbau"; location="Dresden"; hero_bg="hero_haus.png"; emoji="🏠"; s1_title="Dacheindeckung"; s1_desc="Neubau und Sanierung von Steil- und Flachdächern."; s2_title="Dachfenster"; s2_desc="Einbau moderner Fenster für mehr Licht."; s3_title="Reparaturen"; s3_desc="Schnelle Hilfe bei Sturmschäden." },
    @{ id="schossau-sanitaer"; name="Schoßau Sanitär & Heizung"; email="schossau.sanitaer@web.de"; trade="Sanitär- & Heizungstechnik"; location="Dresden"; hero_bg="hero_fliesen.png"; emoji="💧"; s1_title="Badsanierung"; s1_desc="Ihr Weg zum neuen, modernen Traumbad."; s2_title="Heizung"; s2_desc="Wartung und Einbau effizienter Heizsysteme."; s3_title="Notdienst"; s3_desc="Schnelle Hilfe bei Rohrbrüchen und Störungen." },
    @{ id="klempner-lehmann"; name="Klempnermeister Torsten Lehmann"; email="klempner-lehmann@web.de"; trade="Klempnerei & Installation"; location="Dresden"; hero_bg="hero_fliesen.png"; emoji="🔧"; s1_title="Rohrreinigung"; s1_desc="Zuverlässige Beseitigung von Verstopfungen."; s2_title="Sanitär"; s2_desc="Installation von Armaturen und Wasserleitungen."; s3_title="Blecharbeiten"; s3_desc="Dachrinnen und Verblechungen am Haus." },
    @{ id="elektro-ortelt"; name="Elektro-Ortelt GmbH"; email="elektro-ortelt@t-online.de"; trade="Elektroinstallation"; location="Dresden"; hero_bg="hero_haus.png"; emoji="⚡"; s1_title="Hausinstallation"; s1_desc="Komplette Elektroanlagen für Neu- und Altbauten."; s2_title="Smart Home"; s2_desc="Intelligente Gebäudesteuerung und Vernetzung."; s3_title="E-Mobilität"; s3_desc="Installation von Wallboxen und Ladesäulen." },
    @{ id="elektro-schulz"; name="Elektroinstallationen Schulz"; email="elektro-markus-schulz@web.de"; trade="Elektrotechnik"; location="Dresden"; hero_bg="hero_haus.png"; emoji="💡"; s1_title="Lichttechnik"; s1_desc="Moderne Beleuchtungskonzepte für Wohn- und Gewerberäume."; s2_title="Kundendienst"; s2_desc="Schnelle Reparatur von Stromausfällen und Defekten."; s3_title="Netzwerke"; s3_desc="Aufbau zuverlässiger Daten- und Heimnetzwerke." }
)

# Template
$html_template = @"
<!DOCTYPE html>
<html lang="de">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{0} | {1}</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;800&family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    <!-- JSON-LD SEO Schema -->
    <script type="application/ld+json">
    {{
      "@context": "https://schema.org",
      "@type": "LocalBusiness",
      "name": "{0}",
      "image": "https://maximkoezle-maker.github.io/kunden-demos/{3}",
      "email": "{11}",
      "address": {{
        "@type": "PostalAddress",
        "addressLocality": "{2}",
        "addressCountry": "DE"
      }}
    }}
    </script>
    <style>
        :root {{ --bg: #09090b; --accent: #38bdf8; --card: rgba(30, 41, 59, 0.6); --text: #f8fafc; --text-muted: #94a3b8; --glass: rgba(255, 255, 255, 0.05); }}
        * {{ box-sizing: border-box; margin: 0; padding: 0; scroll-behavior: smooth; }}
        body {{ font-family: 'Inter', sans-serif; background-color: var(--bg); color: var(--text); line-height: 1.6; overflow-x: hidden; }}
        h1, h2, h3, h4, .logo {{ font-family: 'Outfit', sans-serif; }}
        
        @keyframes fadeUp {{ from {{ opacity: 0; transform: translateY(30px); }} to {{ opacity: 1; transform: translateY(0); }} }}
        @keyframes fadeIn {{ from {{ opacity: 0; }} to {{ opacity: 1; }} }}
        @keyframes shimmer {{ 0% {{ background-position: -200% center; }} 100% {{ background-position: 200% center; }} }}
        
        nav {{ padding: 1.5rem 5%; display: flex; justify-content: space-between; align-items: center; background: rgba(9, 9, 11, 0.7); backdrop-filter: blur(12px); -webkit-backdrop-filter: blur(12px); position: fixed; width: 100%; top: 0; z-index: 100; border-bottom: 1px solid var(--glass); animation: fadeIn 1s ease; }}
        .logo {{ font-weight: 800; font-size: 1.5rem; letter-spacing: -0.5px; }}
        .logo span {{ color: var(--accent); }}
        .nav-links a {{ color: var(--text); text-decoration: none; margin-left: 2rem; font-weight: 600; font-size: 0.9rem; transition: color 0.3s ease; position: relative; }}
        .nav-links a::after {{ content: ''; position: absolute; width: 0; height: 2px; bottom: -4px; left: 0; background-color: var(--accent); transition: width 0.3s ease; }}
        .nav-links a:hover::after {{ width: 100%; }}
        .nav-links a:hover {{ color: var(--accent); }}
        
        header {{ min-height: 100vh; display: flex; align-items: center; padding: 0 5%; background: linear-gradient(rgba(9, 9, 11, 0.7), rgba(9, 9, 11, 0.95)), url('https://maximkoezle-maker.github.io/kunden-demos/{3}') no-repeat center center/cover; position: relative; }}
        .hero-content {{ max-width: 800px; margin-top: 5rem; opacity: 0; animation: fadeUp 1s cubic-bezier(0.16, 1, 0.3, 1) 0.2s forwards; }}
        h1 {{ font-size: clamp(3rem, 6vw, 5rem); font-weight: 800; line-height: 1.1; margin-bottom: 1.5rem; color: #ffffff; text-shadow: 0 4px 30px rgba(0,0,0,0.8); letter-spacing: -1px; }}
        .subtitle {{ font-size: 1.25rem; color: #e2e8f0; margin-bottom: 2.5rem; max-width: 600px; font-weight: 300; }}
        
        .btn {{ display: inline-block; padding: 1rem 2.5rem; background: linear-gradient(90deg, #38bdf8, #0ea5e9, #38bdf8); background-size: 200% auto; color: #000; text-decoration: none; border-radius: 50px; font-weight: 600; transition: all 0.3s ease; box-shadow: 0 10px 20px -10px var(--accent); border: none; font-family: 'Inter', sans-serif; }}
        .btn:hover {{ transform: translateY(-3px) scale(1.02); box-shadow: 0 15px 30px -10px var(--accent); animation: shimmer 2s linear infinite; }}
        
        section {{ padding: 8rem 5%; position: relative; }}
        .section-title {{ font-size: 2.5rem; font-weight: 800; margin-bottom: 4rem; text-align: center; opacity: 0; animation: fadeUp 1s cubic-bezier(0.16, 1, 0.3, 1) forwards; animation-timeline: view(); animation-range: entry 10% cover 30%; }}
        
        .grid {{ display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 2rem; }}
        .card {{ background: var(--card); padding: 2.5rem; border-radius: 24px; border: 1px solid var(--glass); transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275); backdrop-filter: blur(10px); -webkit-backdrop-filter: blur(10px); opacity: 0; animation: fadeUp 0.8s ease forwards; animation-timeline: view(); animation-range: entry 10% cover 30%; }}
        .card:hover {{ transform: translateY(-15px); border-color: rgba(56, 189, 248, 0.3); background: rgba(255,255,255,0.08); box-shadow: 0 20px 40px -10px rgba(0,0,0,0.5); }}
        .card h3 {{ font-size: 1.5rem; margin-bottom: 1rem; color: var(--accent); }}
        .card p {{ color: var(--text-muted); font-size: 1.05rem; }}
        .card .icon {{ font-size: 2.5rem; margin-bottom: 1rem; }}
        
        .about-container {{ display: flex; flex-wrap: wrap; gap: 4rem; align-items: center; opacity: 0; animation: fadeUp 1s cubic-bezier(0.16, 1, 0.3, 1) forwards; animation-timeline: view(); animation-range: entry 10% cover 30%; }}
        .about-text {{ flex: 1; min-width: 300px; }}
        .about-text p {{ font-size: 1.1rem; color: var(--text-muted); margin-bottom: 2rem; line-height: 1.8; }}
        .check-list {{ list-style: none; }}
        .check-list li {{ margin-bottom: 1rem; font-size: 1.1rem; display: flex; align-items: center; gap: 0.5rem; color: #e2e8f0; }}
        .check-list li::before {{ content: '✓'; color: var(--accent); font-weight: bold; }}
        .about-image {{ flex: 1; min-width: 300px; height: 400px; border-radius: 24px; background: linear-gradient(45deg, rgba(30, 41, 59, 0.8), rgba(15, 23, 42, 0.8)); border: 1px solid var(--glass); display: flex; align-items: center; justify-content: center; color: var(--text-muted); font-style: italic; box-shadow: 0 20px 40px rgba(0,0,0,0.4); }}
        
        .why-us {{ background: linear-gradient(180deg, var(--bg), #111827); }}
        
        .testimonials {{ background: var(--bg); }}
        .testimonial-card .stars {{ color: #fbbf24; font-size: 1.2rem; margin-bottom: 1rem; }}
        .testimonial-card p {{ font-style: italic; margin-bottom: 1.5rem; color: #e2e8f0; }}
        .testimonial-card .author {{ font-weight: 600; color: var(--accent); font-size: 0.9rem; text-transform: uppercase; letter-spacing: 1px; }}
        
        .contact {{ background: linear-gradient(to bottom, #111827, #000); text-align: center; }}
        .contact-box {{ background: var(--card); backdrop-filter: blur(10px); max-width: 800px; margin: 0 auto; padding: 4rem 2rem; border-radius: 24px; border: 1px solid var(--glass); transition: transform 0.3s ease; opacity: 0; animation: fadeUp 1s ease forwards; animation-timeline: view(); animation-range: entry 10% cover 40%; }}
        .contact-box:hover {{ transform: scale(1.01); border-color: rgba(255,255,255,0.1); }}
        .contact-box h2 {{ margin-bottom: 2rem; }}
        .contact-details {{ display: flex; flex-direction: column; gap: 1.5rem; font-size: 1.25rem; }}
        .contact-details a {{ color: var(--accent); text-decoration: none; font-weight: 600; display: inline-flex; align-items: center; justify-content: center; gap: 0.5rem; transition: color 0.2s ease; }}
        .contact-details a:hover {{ color: #7dd3fc; }}
        
        .contact-form {{ display: flex; flex-direction: column; gap: 1rem; margin-top: 2rem; text-align: left; }}
        .contact-form input, .contact-form textarea {{ width: 100%; padding: 1rem; border-radius: 12px; border: 1px solid var(--glass); background: rgba(0,0,0,0.3); color: var(--text); font-family: 'Inter', sans-serif; transition: border-color 0.3s; }}
        .contact-form input:focus, .contact-form textarea:focus {{ outline: none; border-color: var(--accent); }}
        .contact-form button {{ cursor: pointer; align-self: flex-start; margin-top: 1rem; }}
        
        footer {{ background: #000; padding: 4rem 5% 2rem; border-top: 1px solid var(--glass); }}
        .footer-grid {{ display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 3rem; margin-bottom: 3rem; }}
        .footer-col h4 {{ font-size: 1.2rem; margin-bottom: 1.5rem; color: #fff; }}
        .footer-col p, .footer-col a {{ color: var(--text-muted); text-decoration: none; font-size: 0.95rem; margin-bottom: 0.8rem; display: block; transition: color 0.2s; }}
        .footer-col a:hover {{ color: var(--accent); }}
        .footer-col .logo {{ margin-bottom: 1rem; display: inline-block; }}
        .footer-bottom {{ text-align: center; color: #64748b; font-size: 0.85rem; padding-top: 2rem; border-top: 1px solid rgba(255,255,255,0.05); }}
        
        @media (max-width: 768px) {{ .nav-links {{ display: none; }} .hero-content {{ text-align: center; margin: 5rem auto 0; }} h1 {{ font-size: 2.8rem; }} .about-container {{ flex-direction: column; }} }}
    </style>
</head>
<body>
    <nav>
        <div class="logo">{0}<span>.</span></div>
        <div class="nav-links">
            <a href="#leistungen">Leistungen</a>
            <a href="#ueber-uns">Über uns</a>
            <a href="#kundenstimmen">Referenzen</a>
            <a href="#kontakt">Kontakt</a>
        </div>
    </nav>
    <header>
        <div class="hero-content">
            <h1>Premium {1}<br>in {2}.</h1>
            <p class="subtitle">Willkommen bei {0}. {4} Wir stehen für handwerkliche Perfektion, Zuverlässigkeit und moderne Lösungen für Ihr Projekt.</p>
            <a href="#kontakt" class="btn">Jetzt anfragen</a>
        </div>
    </header>
    
    <section id="leistungen" class="services">
        <h2 class="section-title">Unsere Leistungen</h2>
        <div class="grid">
            <div class="card" style="animation-delay: 0.1s">
                <h3>{5}</h3>
                <p>{6}</p>
            </div>
            <div class="card" style="animation-delay: 0.2s">
                <h3>{7}</h3>
                <p>{8}</p>
            </div>
            <div class="card" style="animation-delay: 0.3s">
                <h3>{9}</h3>
                <p>{10}</p>
            </div>
        </div>
    </section>

    <section id="ueber-uns" class="about">
        <div class="about-container">
            <div class="about-text">
                <h2 class="section-title" style="text-align: left; margin-bottom: 2rem;">Tradition trifft Moderne.</h2>
                <p>Seit vielen Jahren stehen wir in {2} und Umgebung für höchste Handwerksqualität und absolute Zuverlässigkeit. Unser Team aus erfahrenen Fachkräften liebt, was es tut. Wir beraten Sie transparent, arbeiten sauber und hinterlassen jede Baustelle genau so, wie wir sie vorgefunden haben – nur schöner.</p>
                <ul class="check-list">
                    <li>Persönliche Beratung vor Ort</li>
                    <li>Termintreue und absolute Verlässlichkeit</li>
                    <li>Hochwertige Materialien und saubere Arbeit</li>
                </ul>
            </div>
            <div class="about-image">
                <div>[Platzhalter: Ihr lokales Team-Foto]</div>
            </div>
        </div>
    </section>

    <section class="why-us">
        <h2 class="section-title">Warum wir?</h2>
        <div class="grid">
            <div class="card" style="animation-delay: 0.1s">
                <div class="icon">⏱️</div>
                <h3>Pünktlichkeit</h3>
                <p>Wir halten uns an Absprachen. Ihr Projekt wird zum vereinbarten Termin fertiggestellt – ohne Wenn und Aber.</p>
            </div>
            <div class="card" style="animation-delay: 0.2s">
                <div class="icon">💎</div>
                <h3>Meisterqualität</h3>
                <p>Jeder Handgriff sitzt. Wir liefern Ihnen erstklassige Ergebnisse, an denen Sie lange Freude haben werden.</p>
            </div>
            <div class="card" style="animation-delay: 0.3s">
                <div class="icon">💶</div>
                <h3>Faire Preise</h3>
                <p>Keine versteckten Kosten. Wir bieten transparente Angebote, auf die Sie sich bei der Planung verlassen können.</p>
            </div>
        </div>
    </section>

    <section id="kundenstimmen" class="testimonials">
        <h2 class="section-title">Das sagen unsere Kunden</h2>
        <div class="grid">
            <div class="card testimonial-card" style="animation-delay: 0.1s">
                <div class="stars">★★★★★</div>
                <p>"Absolut empfehlenswert! Die Arbeiten wurden extrem sauber, schnell und genau nach unseren Wünschen ausgeführt. Wir sind begeistert."</p>
                <div class="author">- Familie S. aus {2}</div>
            </div>
            <div class="card testimonial-card" style="animation-delay: 0.2s">
                <div class="stars">★★★★★</div>
                <p>"Tolles Team, faire Preise und ein wunderschönes Endergebnis. Beim nächsten Projekt auf jeden Fall wieder {0}!"</p>
                <div class="author">- Markus T.</div>
            </div>
        </div>
    </section>

    <section id="kontakt" class="contact">
        <div class="contact-box">
            <h2 class="section-title" style="margin-bottom: 2rem;">Lassen Sie uns sprechen.</h2>
            <div class="contact-details">
                <p>📍 {2}</p>
                <p>✉️ <a href="mailto:{11}">Nachricht schreiben &rarr;</a></p>
            </div>
            <form class="contact-form" action="https://formspree.io/f/placeholder" method="POST">
                <input type="text" name="name" placeholder="Ihr Name" required>
                <input type="email" name="email" placeholder="Ihre E-Mail" required>
                <textarea name="message" rows="4" placeholder="Ihre Nachricht" required></textarea>
                <button type="submit" class="btn">Nachricht senden</button>
            </form>
        </div>
    </section>

    <footer>
        <div class="footer-grid">
            <div class="footer-col">
                <div class="logo">{0}<span>.</span></div>
                <p>{4} Premium Handwerk in {2}.</p>
            </div>
            <div class="footer-col">
                <h4>Kontakt</h4>
                <p>{2}</p>
                <p><a href="mailto:{11}">{11}</a></p>
            </div>
            <div class="footer-col">
                <h4>Öffnungszeiten</h4>
                <p>Mo - Fr: 08:00 - 17:00 Uhr</p>
                <p>Sa - So: Geschlossen</p>
            </div>
            <div class="footer-col">
                <h4>Rechtliches</h4>
                <p><a href="#">Impressum</a></p>
                <p><a href="#">Datenschutz</a></p>
            </div>
        </div>
        <div class="footer-bottom">
            <p>&copy; 2026 {0}. Alle Rechte vorbehalten. | Ein Entwurf zur Vorschau.</p>
        </div>
    </footer>
</body>
</html>
"@

# 1. Create new directories and HTML files
$portal_links = ""
foreach ($b in $businesses) {
    $dir_path = Join-Path -Path $base_dir -ChildPath $b.id
    if (-not (Test-Path -Path $dir_path)) {
        New-Item -ItemType Directory -Path $dir_path | Out-Null
    }
    
    $html_content = $html_template -f $b.name, $b.trade, $b.location, $b.hero_bg, $b.emoji, $b.s1_title, $b.s1_desc, $b.s2_title, $b.s2_desc, $b.s3_title, $b.s3_desc, $b.email
    
    $file_path = Join-Path -Path $dir_path -ChildPath "index.html"
    [System.IO.File]::WriteAllText($file_path, $html_content, [System.Text.Encoding]::UTF8)
    
    $portal_links += @"
        <div class="card">
            <h3>$($b.name)</h3>
            <p>$($b.trade) | $($b.location)</p>
            <a href="$($b.id)/">Zum Entwurf &rarr;</a>
        </div>`n
"@
}

# 2. Update main portal index.html
$portal_html = @"
<!DOCTYPE html>
<html lang="de">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kunden Demos | Premium Webdesign</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Inter', sans-serif; background-color: #0f172a; color: #f8fafc; margin: 0; padding: 4rem 5%; }
        h1 { text-align: center; margin-bottom: 3rem; color: #38bdf8; font-size: 2.5rem; }
        .grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 2rem; max-width: 1200px; margin: 0 auto; }
        .card { background: #1e293b; padding: 2rem; border-radius: 16px; border: 1px solid rgba(255,255,255,0.1); }
        .card h3 { margin-top: 0; color: #fff; }
        .card p { color: #94a3b8; margin-bottom: 1.5rem; }
        .card a { display: inline-block; padding: 0.75rem 1.5rem; background: #38bdf8; color: #000; text-decoration: none; border-radius: 8px; font-weight: bold; transition: opacity 0.2s; }
        .card a:hover { opacity: 0.9; }
    </style>
</head>
<body>
    <h1>Aktuelle Kunden-Entwürfe (Premium Batch 1)</h1>
    <div class="grid">
$portal_links    </div>
</body>
</html>
"@

[System.IO.File]::WriteAllText((Join-Path -Path $base_dir -ChildPath "index.html"), $portal_html, [System.Text.Encoding]::UTF8)

Write-Host "Successfully generated all 10 Premium Batch 1 businesses with complex sections!"
