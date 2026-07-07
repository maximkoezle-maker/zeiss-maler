$businesses = @(
    @{ id="malerbetrieb-jordanoff"; name="Malerbetrieb Jordanoff"; email="wassko.jordanoff@web.de" },
    @{ id="malerei-kohlert"; name="Malerarbeiten Kohlert"; email="malerei-kohlert@t-online.de" },
    @{ id="malermeister-lucius"; name="Malermeister Markus Lucius"; email="malermeister.lucius@gmx.de" },
    @{ id="whg-ausbau-wolf"; name="WHG'S Ausbau & Renovierung"; email="whg.bau-wolf@web.de" },
    @{ id="malerbetrieb-sonntag"; name="Malerbetrieb Sonntag GmbH"; email="malermeistersonntag@gmx.de" },
    @{ id="malerbetrieb-voll"; name="Malerbetrieb Michael Voll"; email="voll-korrekt@web.de" },
    @{ id="maler-weder"; name="Maler Weder"; email="maler-weder@t-online.de" },
    @{ id="malerbetrieb-kassner"; name="Malerbetrieb Michael Kaßner"; email="malermeister-kassner@t-online.de" },
    @{ id="malerbetrieb-schulz"; name="Malerbetrieb Schulz Uwe"; email="maler-trockenbau-schulz@t-online.de" },
    @{ id="malerfachbetrieb-lauke"; name="Konrad Lauke Malerfachbetrieb"; email="konrad.lauke@web.de" }
)

$markdown = @"
# E-Mail Akquise: Batch 2 (Die link-lose "Anti-Spam" Methode)

Da E-Mails mit einem Link bei Erstkontakt oft im Spam-Ordner landen, nutzen wir für diesen Batch die **Zwei-Schritt-Methode**. Das weckt enorme Neugier und die Zustellrate liegt bei fast 100%.

> **Die Strategie:**
> Du schickst die Mail **OHNE** Link. Der Handwerker sieht keinen Spam, sondern eine persönliche Nachricht. Wenn er antwortet ("Ja, schick mal"), wartet er aktiv auf deine Mail und du kannst den Link gefahrlos schicken. Deine Links für diesen Batch lauten alle `https://maximkoezle-maker.github.io/kunden-demos/batch2/id/`.

---

"@

foreach ($b in $businesses) {
    $markdown += @"
### $($b.name)
**An:** `$($b.email)`
**Betreff:** Entwurf für Ihre neue Website ($($b.name))

Guten Tag,

ich bin Webdesigner aus der Region und habe gesehen, dass Sie online noch nicht das volle Potenzial Ihres Betriebs ausschöpfen. 

Weil mir Ihre handwerkliche Arbeit sehr gefällt, habe ich mir einfach mal die Mühe gemacht und am Wochenende einen komplett fertigen, sehr modernen Entwurf für eine neue Website speziell für Sie gebaut. 

Da E-Mails mit Links beim ersten Kontakt oft im Spam-Ordner landen, frage ich lieber kurz vorab: 
**Darf ich Ihnen den Link zu diesem Entwurf (völlig kostenlos und unverbindlich) kurz hierauf als Antwort zuschicken?**

Falls Sie die Seite gut finden und für Ihr Geschäft übernehmen wollen, werden wir uns über einen fairen Preis dafür sicher ganz unbürokratisch einig. Die Seite wird vor einer Übergabe natürlich noch komplett mit Ihren eigenen Referenzbildern und Texten gefüllt.

Viele Grüße aus Dresden,
Maxim Közle

---

"@
}

[System.IO.File]::WriteAllText("C:\Users\maxim\.gemini\antigravity\brain\3721c984-7d24-476b-aa8a-75b489c7de79\outreach_emails_batch_2.md", $markdown, [System.Text.Encoding]::UTF8)
