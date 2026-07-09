$businesses = @(
    @{ id="dachdeckerbetrieb-mueller"; name="Dachdeckerbetrieb Müller"; email="mueller-dach@web.de" },
    @{ id="zimmerei-schmidt"; name="Zimmerei & Holzbau Schmidt"; email="zimmerei-schmidt@t-online.de" },
    @{ id="dachdeckermeister-lehmann"; name="Dachdeckermeister Lehmann"; email="lehmann.dach@gmx.de" },
    @{ id="holzbau-wagner"; name="Holzbau & Bedachung Wagner"; email="wagner-holzbau@web.de" },
    @{ id="dachdecker-richter"; name="Dachdecker Richter"; email="richter-bedachungen@t-online.de" },
    @{ id="zimmerei-hoffmann"; name="Zimmerei Hoffmann"; email="zimmerei.hoffmann@gmx.de" },
    @{ id="dachdeckerei-becker"; name="Dachdeckerei Becker"; email="becker-dach@web.de" },
    @{ id="holzbau-schulz"; name="Holzbau & Zimmerei Schulz"; email="schulz-holzbau@t-online.de" },
    @{ id="dachdeckermeister-koch"; name="Dachdeckermeister Koch"; email="dach-koch@gmx.de" },
    @{ id="zimmerei-bauer"; name="Zimmerei Bauer"; email="zimmerei-bauer@web.de" }
)

$markdown = @"
# E-Mail Akquise: Batch 3 (Dachdecker & Zimmerer - Link-lose Methode)

Da wir in Batch 2 sehr gute Erfahrungen mit der "Anti-Spam"-Methode (ohne Link im Erstkontakt) gesammelt haben, wenden wir diese hier exakt so an.

> **Die Strategie:**
> Du schickst die Mail **OHNE** Link. Der Handwerker sieht keinen Spam, sondern eine persönliche Nachricht. Wenn er antwortet, schickst du ihm den entsprechenden Link.
> Deine Links für diesen Batch lauten: `https://maximkoezle-maker.github.io/kunden-demos/batch3/id/`.

---

"@

foreach ($b in $businesses) {
    $markdown += @"
### $($b.name)
**An:** `$($b.email)`
**Betreff:** Entwurf für Ihre neue Website ($($b.name))

Guten Tag,

ich bin Webdesigner aus der Region und habe gesehen, dass Sie online noch nicht das volle Potenzial Ihres Betriebs ausschöpfen. Gerade bei Dachdecker- und Zimmererarbeiten legen Kunden viel Wert auf eine professionelle Präsentation.

Weil mir Ihre handwerkliche Arbeit sehr gefällt, habe ich mir einfach mal die Mühe gemacht und am Wochenende einen komplett fertigen, sehr modernen Entwurf für eine neue Website speziell für Sie gebaut. 

Da E-Mails mit Links beim ersten Kontakt oft im Spam-Ordner landen, frage ich lieber kurz vorab: 
**Darf ich Ihnen den Link zu diesem Entwurf (völlig kostenlos und unverbindlich) kurz hierauf als Antwort zuschicken?**

Falls Sie die Seite gut finden und für Ihr Geschäft übernehmen wollen, werden wir uns über einen fairen Preis dafür sicher ganz unbürokratisch einig. Die Seite wird vor einer Übergabe natürlich noch komplett mit Ihren eigenen Referenzbildern und Texten gefüllt.

Viele Grüße aus Dresden,
Maxim Közle

---

"@
}

[System.IO.File]::WriteAllText("C:\Users\maxim\.gemini\antigravity\brain\3721c984-7d24-476b-aa8a-75b489c7de79\outreach_emails_batch_3.md", $markdown, [System.Text.Encoding]::UTF8)
