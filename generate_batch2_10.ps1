$ErrorActionPreference = "Stop"
$base_dir = "C:\Users\maxim\.gemini\antigravity\scratch\zeiss-maler\batch2"

if (-not (Test-Path -Path $base_dir)) {
    New-Item -ItemType Directory -Path $base_dir | Out-Null
}

$businesses = @(
    @{ id="malerbetrieb-jordanoff"; name="Malerbetrieb Jordanoff"; email="wassko.jordanoff@web.de"; trade="Malerfachbetrieb"; location="Dresden"; hero_bg="../hero_haus.png"; emoji="🎨"; s1_title="Innenraumgestaltung"; s1_desc="Moderne Wand- und Deckengestaltung."; s2_title="Fassadenarbeiten"; s2_desc="Witterungsschutz und Fassadensanierung."; s3_title="Lackierarbeiten"; s3_desc="Fachgerechte Lackierung von Türen und Fenstern." },
    @{ id="malerei-kohlert"; name="Malerarbeiten Kohlert"; email="malerei-kohlert@t-online.de"; trade="Maler & Renovierung"; location="Dresden"; hero_bg="../hero_haus.png"; emoji="🖌️"; s1_title="Renovierungen"; s1_desc="Rundum-Erneuerung für Ihre Räume."; s2_title="Tapezierarbeiten"; s2_desc="Präzises Tapezieren hochwertiger Tapeten."; s3_title="Bodenverlegung"; s3_desc="Verlegen von Laminat und Designböden." },
    @{ id="malermeister-lucius"; name="Malermeister Markus Lucius"; email="malermeister.lucius@gmx.de"; trade="Malerhandwerk"; location="Dresden"; hero_bg="../hero_haus.png"; emoji="✨"; s1_title="Wandtechniken"; s1_desc="Exklusive Spachtel- und Wischtechniken."; s2_title="Fassadengestaltung"; s2_desc="Neuer Glanz für Ihr Gebäude."; s3_title="Schimmelbeseitigung"; s3_desc="Nachhaltige Entfernung und Prävention." },
    @{ id="whg-ausbau-wolf"; name="WHG'S Ausbau & Renovierung"; email="whg.bau-wolf@web.de"; trade="Ausbau & Sanierung"; location="Dresden"; hero_bg="../hero_holz.png"; emoji="🔨"; s1_title="Innenausbau"; s1_desc="Komplette Raumkonzepte aus einer Hand."; s2_title="Trockenbau"; s2_desc="Schnelle und saubere Wandlösungen."; s3_title="Bodenarbeiten"; s3_desc="Parkett, Laminat und Fliesenverlegung." },
    @{ id="malerbetrieb-sonntag"; name="Malerbetrieb Sonntag GmbH"; email="malermeistersonntag@gmx.de"; trade="Malerfachbetrieb"; location="Schwepnitz"; hero_bg="../hero_haus.png"; emoji="🏠"; s1_title="Malerarbeiten"; s1_desc="Qualität für innen und außen."; s2_title="Fassadenschutz"; s2_desc="Langlebige Beschichtungen für Ihre Fassade."; s3_title="Wärmedämmung"; s3_desc="Energie sparen mit professioneller WDVS." },
    @{ id="malerbetrieb-voll"; name="Malerbetrieb Michael Voll"; email="voll-korrekt@web.de"; trade="Maler & Gestalter"; location="Coswig"; hero_bg="../hero_haus.png"; emoji="💡"; s1_title="Wohnraumgestaltung"; s1_desc="Farbkonzepte zum Wohlfühlen."; s2_title="Lackierarbeiten"; s2_desc="Holz- und Metallschutz auf höchstem Niveau."; s3_title="Tapeten"; s3_desc="Von Raufaser bis zur Mustertapete." },
    @{ id="maler-weder"; name="Maler Weder"; email="maler-weder@t-online.de"; trade="Malergeschäft"; location="Meißen"; hero_bg="../hero_haus.png"; emoji="🎨"; s1_title="Traditionelles Handwerk"; s1_desc="Zuverlässige Ausführung aller Malerarbeiten."; s2_title="Fassade"; s2_desc="Sanierung und Neuanstrich von Fassaden."; s3_title="Schutzanstriche"; s3_desc="Für langlebigen Werterhalt." },
    @{ id="malerbetrieb-kassner"; name="Malerbetrieb Michael Kaßner"; email="malermeister-kassner@t-online.de"; trade="Maler & Lackierer"; location="Laußnitz"; hero_bg="../hero_haus.png"; emoji="🖌️"; s1_title="Farbberatung"; s1_desc="Wir finden den perfekten Ton für Sie."; s2_title="Wandveredelung"; s2_desc="Hochwertige Putz- und Glättetechniken."; s3_title="Bodenbeschichtung"; s3_desc="Strapazierfähige Lösungen für Garagen & Keller." },
    @{ id="malerbetrieb-schulz"; name="Malerbetrieb Schulz Uwe"; email="maler-trockenbau-schulz@t-online.de"; trade="Maler & Trockenbau"; location="Mehltheuer"; hero_bg="../hero_holz.png"; emoji="🛠️"; s1_title="Trockenbau"; s1_desc="Individueller Ausbau Ihrer Räumlichkeiten."; s2_title="Malerarbeiten"; s2_desc="Saubere Anstriche mit Markenfarbe."; s3_title="Renovierung"; s3_desc="Vom Keller bis zum Dachboden." },
    @{ id="malerfachbetrieb-lauke"; name="Konrad Lauke Malerfachbetrieb"; email="konrad.lauke@web.de"; trade="Malerhandwerk"; location="Radeberg"; hero_bg="../hero_haus.png"; emoji="🏡"; s1_title="Fassaden"; s1_desc="Ihr Haus in neuem Glanz."; s2_title="Innenräume"; s2_desc="Gemütlichkeit durch professionelle Farbgestaltung."; s3_title="Sanierung"; s3_desc="Werterhaltende Maßnahmen für Altbauten." }
)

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
      "image": "https://maximkoezle-maker.github.io/kunden-demos/batch2/{3}",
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
        h1, h2, h3, .logo {{ font-family: 'Outfit', sans-serif; }}
        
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
        
        header {{ min-height: 100vh; display: flex; align-items: center; padding: 0 5%; background: linear-gradient(rgba(9, 9, 11, 0.7), rgba(9, 9, 11, 0.95)), url('{3}') no-repeat center center/cover; position: relative; }}
        .hero-content {{ max-width: 800px; margin-top: 5rem; opacity: 0; animation: fadeUp 1s cubic-bezier(0.16, 1, 0.3, 1) 0.2s forwards; }}
        h1 {{ font-size: clamp(3rem, 6vw, 5rem); font-weight: 800; line-height: 1.1; margin-bottom: 1.5rem; color: #ffffff; text-shadow: 0 4px 30px rgba(0,0,0,0.8); letter-spacing: -1px; }}
        .subtitle {{ font-size: 1.25rem; color: #e2e8f0; margin-bottom: 2.5rem; max-width: 600px; font-weight: 300; }}
        
        .btn {{ display: inline-block; padding: 1rem 2.5rem; background: linear-gradient(90deg, #38bdf8, #0ea5e9, #38bdf8); background-size: 200% auto; color: #000; text-decoration: none; border-radius: 50px; font-weight: 600; transition: all 0.3s ease; box-shadow: 0 10px 20px -10px var(--accent); }}
        .btn:hover {{ transform: translateY(-3px) scale(1.02); box-shadow: 0 15px 30px -10px var(--accent); animation: shimmer 2s linear infinite; }}
        
        .services {{ padding: 8rem 5%; background: var(--bg); position: relative; }}
        .section-title {{ font-size: 2.5rem; font-weight: 800; margin-bottom: 4rem; text-align: center; opacity: 0; animation: fadeUp 1s cubic-bezier(0.16, 1, 0.3, 1) forwards; animation-timeline: view(); animation-range: entry 10% cover 30%; }}
        
        .grid {{ display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 2rem; }}
        .card {{ background: var(--card); padding: 2.5rem; border-radius: 24px; border: 1px solid var(--glass); transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275); backdrop-filter: blur(10px); -webkit-backdrop-filter: blur(10px); opacity: 0; animation: fadeUp 0.8s ease forwards; animation-timeline: view(); animation-range: entry 10% cover 30%; }}
        .card:hover {{ transform: translateY(-15px); border-color: rgba(56, 189, 248, 0.3); background: rgba(255,255,255,0.08); box-shadow: 0 20px 40px -10px rgba(0,0,0,0.5); }}
        .card h3 {{ font-size: 1.5rem; margin-bottom: 1rem; color: var(--accent); }}
        .card p {{ color: var(--text-muted); font-size: 1.05rem; }}
        
        .contact {{ padding: 8rem 5%; background: linear-gradient(to bottom, var(--bg), #000); text-align: center; }}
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
        
        footer {{ padding: 2rem 5%; text-align: center; color: var(--text-muted); border-top: 1px solid var(--glass); background: #000; font-size: 0.9rem; }}
        @media (max-width: 768px) {{ .nav-links {{ display: none; }} .hero-content {{ text-align: center; margin: 5rem auto 0; }} h1 {{ font-size: 2.8rem; }} }}
    </style>
</head>
<body>
    <nav>
        <div class="logo">{0}<span>.</span></div>
        <div class="nav-links">
            <a href="#leistungen">Leistungen</a>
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
        <p>&copy; 2026 {0}. Alle Rechte vorbehalten. | Ein Entwurf zur Vorschau.</p>
    </footer>
</body>
</html>
"@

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

$portal_html = @"
<!DOCTYPE html>
<html lang="de">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kunden Demos - Batch 2</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Inter', sans-serif; background-color: #09090b; color: #f8fafc; margin: 0; padding: 4rem 5%; }
        h1 { text-align: center; margin-bottom: 3rem; color: #38bdf8; font-size: 2.5rem; }
        .grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 2rem; max-width: 1200px; margin: 0 auto; }
        .card { background: rgba(30, 41, 59, 0.6); padding: 2rem; border-radius: 16px; border: 1px solid rgba(255,255,255,0.1); }
        .card h3 { margin-top: 0; color: #fff; }
        .card p { color: #94a3b8; margin-bottom: 1.5rem; }
        .card a { display: inline-block; padding: 0.75rem 1.5rem; background: linear-gradient(90deg, #38bdf8, #0ea5e9); color: #000; text-decoration: none; border-radius: 8px; font-weight: bold; transition: transform 0.2s; }
        .card a:hover { transform: translateY(-2px); }
    </style>
</head>
<body>
    <h1>Aktuelle Kunden-Entwürfe (Batch 2)</h1>
    <div class="grid">
$portal_links    </div>
</body>
</html>
"@

[System.IO.File]::WriteAllText((Join-Path -Path $base_dir -ChildPath "index.html"), $portal_html, [System.Text.Encoding]::UTF8)

Write-Host "Successfully generated Batch 2 with 10 real businesses!"
