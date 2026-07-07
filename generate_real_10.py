import os
import shutil
import json

base_dir = r"C:\Users\maxim\.gemini\antigravity\scratch\zeiss-maler"

# Die neuen 10 Betriebe (keine Website, echte E-Mails)
businesses = [
    {
        "id": "malerbetrieb-domsch",
        "name": "Malerbetrieb Domsch",
        "email": "malerarbeiten-domsch@web.de",
        "trade": "Maler & Lackierer",
        "location": "Dresden",
        "hero_bg": "hero_haus.png",
        "emoji": "🎨",
        "services": [
            {"title": "Innenanstriche", "desc": "Hochwertige Farbgestaltung für Wohnräume."},
            {"title": "Fassaden", "desc": "Wetterfester Schutz und neue Optik für Ihr Haus."},
            {"title": "Tapezieren", "desc": "Präzises Tapezieren aller Tapetenarten."}
        ]
    },
    {
        "id": "malerbetrieb-renner",
        "name": "Rene Renner Malerbetrieb",
        "email": "renerenner@gmx.de",
        "trade": "Malerhandwerk",
        "location": "Dresden-Jägerpark",
        "hero_bg": "hero_haus.png",
        "emoji": "🖌️",
        "services": [
            {"title": "Malerarbeiten", "desc": "Professionelle Wand- und Deckengestaltung."},
            {"title": "Lackieren", "desc": "Schutz und Veredelung für Holz und Metall."},
            {"title": "Bodenbeläge", "desc": "Verlegung von Laminat und Designböden."}
        ]
    },
    {
        "id": "raumdesign-bendlin",
        "name": "Torsten Bendlin RAUMDESIGN",
        "email": "til-bendlin@gmx.de",
        "trade": "Raumausstattung & Design",
        "location": "Dresden",
        "hero_bg": "hero_holz.png",
        "emoji": "✨",
        "services": [
            {"title": "Raumkonzepte", "desc": "Ganzheitliche Gestaltung für Ihr Zuhause."},
            {"title": "Sonnenschutz", "desc": "Moderne Plissees und Jalousien nach Maß."},
            {"title": "Wandgestaltung", "desc": "Exklusive Spachteltechniken und Tapeten."}
        ]
    },
    {
        "id": "tischlerei-goebel",
        "name": "Tischlerei Göbel",
        "email": "tischlerei-goebel@gmx.de",
        "trade": "Möbel- & Innenausbau",
        "location": "Dresden",
        "hero_bg": "hero_holz.png",
        "emoji": "🪚",
        "services": [
            {"title": "Maßmöbel", "desc": "Individuelle Möbelstücke und Einbauschränke."},
            {"title": "Innenausbau", "desc": "Wandverkleidungen und Raumteiler aus Holz."},
            {"title": "Reparaturen", "desc": "Fachgerechte Aufarbeitung alter Möbel."}
        ]
    },
    {
        "id": "moebeltischlerei-franz",
        "name": "Möbeltischlerei Tom Franz",
        "email": "Tischlerei-Franz@t-online.de",
        "trade": "Holzhandwerk & Design",
        "location": "Dresden",
        "hero_bg": "hero_holz.png",
        "emoji": "🪵",
        "services": [
            {"title": "Möbelbau", "desc": "Hochwertige Unikate aus Massivholz."},
            {"title": "Küchen", "desc": "Planung und Bau individueller Traumküchen."},
            {"title": "Treppenbau", "desc": "Stilvolle Holztreppen nach Maß."}
        ]
    },
    {
        "id": "dachdecker-patrzynski",
        "name": "Dachdecker Rocco Patrzynski",
        "email": "patrzynski@gmx.de",
        "trade": "Dach- & Fassadenbau",
        "location": "Dresden",
        "hero_bg": "hero_haus.png",
        "emoji": "🏠",
        "services": [
            {"title": "Dacheindeckung", "desc": "Neubau und Sanierung von Steil- und Flachdächern."},
            {"title": "Dachfenster", "desc": "Einbau moderner Fenster für mehr Licht."},
            {"title": "Reparaturen", "desc": "Schnelle Hilfe bei Sturmschäden."}
        ]
    },
    {
        "id": "schossau-sanitaer",
        "name": "Schoßau Sanitär & Heizung",
        "email": "schossau.sanitaer@web.de",
        "trade": "Sanitär- & Heizungstechnik",
        "location": "Dresden",
        "hero_bg": "hero_fliesen.png",
        "emoji": "💧",
        "services": [
            {"title": "Badsanierung", "desc": "Ihr Weg zum neuen, modernen Traumbad."},
            {"title": "Heizung", "desc": "Wartung und Einbau effizienter Heizsysteme."},
            {"title": "Notdienst", "desc": "Schnelle Hilfe bei Rohrbrüchen und Störungen."}
        ]
    },
    {
        "id": "klempner-lehmann",
        "name": "Klempnermeister Torsten Lehmann",
        "email": "klempner-lehmann@web.de",
        "trade": "Klempnerei & Installation",
        "location": "Dresden",
        "hero_bg": "hero_fliesen.png",
        "emoji": "🔧",
        "services": [
            {"title": "Rohrreinigung", "desc": "Zuverlässige Beseitigung von Verstopfungen."},
            {"title": "Sanitär", "desc": "Installation von Armaturen und Wasserleitungen."},
            {"title": "Blecharbeiten", "desc": "Dachrinnen und Verblechungen am Haus."}
        ]
    },
    {
        "id": "elektro-ortelt",
        "name": "Elektro-Ortelt GmbH",
        "email": "elektro-ortelt@t-online.de",
        "trade": "Elektroinstallation",
        "location": "Dresden",
        "hero_bg": "hero_haus.png",
        "emoji": "⚡",
        "services": [
            {"title": "Hausinstallation", "desc": "Komplette Elektroanlagen für Neu- und Altbauten."},
            {"title": "Smart Home", "desc": "Intelligente Gebäudesteuerung und Vernetzung."},
            {"title": "E-Mobilität", "desc": "Installation von Wallboxen und Ladesäulen."}
        ]
    },
    {
        "id": "elektro-schulz",
        "name": "Elektroinstallationen Schulz",
        "email": "elektro-markus-schulz@web.de",
        "trade": "Elektrotechnik",
        "location": "Dresden",
        "hero_bg": "hero_haus.png",
        "emoji": "💡",
        "services": [
            {"title": "Lichttechnik", "desc": "Moderne Beleuchtungskonzepte für Wohn- und Gewerberäume."},
            {"title": "Kundendienst", "desc": "Schnelle Reparatur von Stromausfällen und Defekten."},
            {"title": "Netzwerke", "desc": "Aufbau zuverlässiger Daten- und Heimnetzwerke."}
        ]
    }
]

html_template = """<!DOCTYPE html>
<html lang="de">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{name} | {trade}</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;800&family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        :root {{ --bg: #09090b; --accent: #38bdf8; --card: rgba(30, 41, 59, 0.6); --text: #f8fafc; --text-muted: #94a3b8; --glass: rgba(255, 255, 255, 0.05); }}
        * {{ box-sizing: border-box; margin: 0; padding: 0; scroll-behavior: smooth; }}
        body {{ font-family: 'Inter', sans-serif; background-color: var(--bg); color: var(--text); line-height: 1.6; overflow-x: hidden; }}
        h1, h2, h3, .logo {{ font-family: 'Outfit', sans-serif; }}
        
        /* Keyframes */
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
        
        header {{ min-height: 100vh; display: flex; align-items: center; padding: 0 5%; background: linear-gradient(rgba(9, 9, 11, 0.7), rgba(9, 9, 11, 0.95)), url('../{hero_bg}') no-repeat center center/cover; position: relative; }}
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
        
        footer {{ padding: 2rem 5%; text-align: center; color: var(--text-muted); border-top: 1px solid var(--glass); background: #000; font-size: 0.9rem; }}
        @media (max-width: 768px) {{ .nav-links {{ display: none; }} .hero-content {{ text-align: center; margin: 5rem auto 0; }} h1 {{ font-size: 2.8rem; }} }}
    </style>
</head>
<body>
    <nav>
        <div class="logo">{name}<span>.</span></div>
        <div class="nav-links">
            <a href="#leistungen">Leistungen</a>
            <a href="#kontakt">Kontakt</a>
        </div>
    </nav>
    <header>
        <div class="hero-content">
            <h1>Premium {trade}<br>in {location}.</h1>
            <p class="subtitle">Willkommen bei {name}. {emoji} Wir stehen für handwerkliche Perfektion, Zuverlässigkeit und moderne Lösungen für Ihr Projekt.</p>
            <a href="#kontakt" class="btn">Jetzt anfragen</a>
        </div>
    </header>
    <section id="leistungen" class="services">
        <h2 class="section-title">Unsere Leistungen</h2>
        <div class="grid">
            <div class="card" style="animation-delay: 0.1s">
                <h3>{s1_title}</h3>
                <p>{s1_desc}</p>
            </div>
            <div class="card" style="animation-delay: 0.2s">
                <h3>{s2_title}</h3>
                <p>{s2_desc}</p>
            </div>
            <div class="card" style="animation-delay: 0.3s">
                <h3>{s3_title}</h3>
                <p>{s3_desc}</p>
            </div>
        </div>
    </section>
    <section id="kontakt" class="contact">
        <div class="contact-box">
            <h2 class="section-title" style="margin-bottom: 2rem;">Lassen Sie uns sprechen.</h2>
            <div class="contact-details">
                <p>📍 {location}</p>
                <p>✉️ <a href="mailto:{email}">Nachricht schreiben &rarr;</a></p>
            </div>
        </div>
    </section>
    <footer>
        <p>&copy; 2026 {name}. Alle Rechte vorbehalten. | Ein Entwurf zur Vorschau.</p>
    </footer>
</body>
</html>"""

# 1. Clean up old directories
old_dirs = [
    "dachdecker-franke", "fliesenleger-seifert", "fliesenleger-sengenberger",
    "gartenbau-schmidt", "gebaeudereinigung-glanzstueck", "geruestbau-richter",
    "klempnerei-wagner", "malerbetrieb-hoffmann", "tischlerei-berger", "trockenbau-lehmann",
    "ewerker-elektrotechnik", "holzgestaltung-buschbeck", "malerfirma-zeiss",
    "polsterei-schlitter", "raumdesign-bendlin"
]

for d in os.listdir(base_dir):
    full_path = os.path.join(base_dir, d)
    if os.path.isdir(full_path) and d != ".git" and d not in [b['id'] for b in businesses]:
        print(f"Removing old dir: {d}")
        shutil.rmtree(full_path)

# 2. Create new directories and HTML files
portal_links = ""
for b in businesses:
    dir_path = os.path.join(base_dir, b['id'])
    os.makedirs(dir_path, exist_ok=True)
    
    html_content = html_template.format(
        name=b['name'],
        trade=b['trade'],
        location=b['location'],
        hero_bg=b['hero_bg'],
        emoji=b['emoji'],
        s1_title=b['services'][0]['title'], s1_desc=b['services'][0]['desc'],
        s2_title=b['services'][1]['title'], s2_desc=b['services'][1]['desc'],
        s3_title=b['services'][2]['title'], s3_desc=b['services'][2]['desc'],
        email=b['email']
    )
    
    with open(os.path.join(dir_path, 'index.html'), 'w', encoding='utf-8') as f:
        f.write(html_content)
        
    portal_links += f"""        <div class="card">
            <h3>{b['name']}</h3>
            <p>{b['trade']} | {b['location']}</p>
            <a href="{b['id']}/">Zum Entwurf &rarr;</a>
        </div>\n"""

# 3. Update main portal index.html
portal_html = f"""<!DOCTYPE html>
<html lang="de">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kunden Demos | Premium Webdesign</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;700&display=swap" rel="stylesheet">
    <style>
        body {{ font-family: 'Inter', sans-serif; background-color: #0f172a; color: #f8fafc; margin: 0; padding: 4rem 5%; }}
        h1 {{ text-align: center; margin-bottom: 3rem; color: #38bdf8; font-size: 2.5rem; }}
        .grid {{ display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 2rem; max-width: 1200px; margin: 0 auto; }}
        .card {{ background: #1e293b; padding: 2rem; border-radius: 16px; border: 1px solid rgba(255,255,255,0.1); }}
        .card h3 {{ margin-top: 0; color: #fff; }}
        .card p {{ color: #94a3b8; margin-bottom: 1.5rem; }}
        .card a {{ display: inline-block; padding: 0.75rem 1.5rem; background: #38bdf8; color: #000; text-decoration: none; border-radius: 8px; font-weight: bold; transition: opacity 0.2s; }}
        .card a:hover {{ opacity: 0.9; }}
    </style>
</head>
<body>
    <h1>Aktuelle Kunden-Entwürfe (Dresden)</h1>
    <div class="grid">
{portal_links}    </div>
</body>
</html>"""

with open(os.path.join(base_dir, 'index.html'), 'w', encoding='utf-8') as f:
    f.write(portal_html)

print("Successfully generated all 10 real businesses!")
