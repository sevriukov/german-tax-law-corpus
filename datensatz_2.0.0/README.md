# Deutsches Steuerrecht und angrenzende Rechtsgebiete

Diese Datenbank hilft bei der Suche nach Primärdokumenten. Für jeden aufgenommenen Eintrag bleiben der vollständige Primärschlüssel und die bibliografischen Angaben erhalten, auch wenn der Text fehlt.

**Version 2.0.0** · **Datenstand 21.12.2026** · PostgreSQL-Dump. Importieren Sie das Archiv mit `pg_restore` bzw. eine SQL-Datei mit `psql` in eine leere PostgreSQL-Datenbank.

Zwei Tabellen ergänzen die 16 Datentabellen. `ausgabe` enthält Datenstand (`stand`), Herausgeber, Kontakt und Regeln zur Textauswahl. `lizenz_teil` nennt zu jedem Lizenzcode Bezeichnung, Link und Geltungsbereich (`gilt_fuer`).


## Dateien / Files

- `data/<tabelle>-NNN.parquet` — eine Datei je Tabelle (große Tabellen in Teilen), Spalten wie in der Datenbank / one file per table, columns as in the database.
- `dump/oeffentlich_v2.0.0.dump` — PostgreSQL-Archiv (pg_dump -Fc). Import / import:
  `createdb steuer && pg_restore --no-owner --no-privileges -d steuer oeffentlich_v2.0.0.dump`
- `STATISTIK.md`, `STATISTIK.json` — Zählung aus der Datenbank / counts from the database.
- `MD5SUMS` — Prüfsummen / checksums.

**Version 1.1.1** (November 2026, Abschnitte nach Gliederung, andere Struktur) bleibt unter dem Git-Tag `v1.1.1` dieses Repositorys abrufbar. Version 2.0.0 ist eine neue Datenbank: Schlüssel aus amtlichen Verzeichnissen, Dokumente vollständig, Lizenz je Zeile.
*Version 1.1.1 (November 2026, sections, different structure) remains available under the git tag `v1.1.1`. Version 2.0.0 is a new database: keys from official registers, whole documents, licence per row.*

## Umfang

Jeder Schlüssel zählt einmal je Tabelle. Ein Gesetz kann mehrere Fassungen haben. Die Zeilenzahlen ergeben zusammen daher keine Zahl unterschiedlicher Dokumente. Ein Strich bezeichnet Tabellen ohne Textfeld.

| Art | Tabelle | Schlüssel | Mit Text | Ohne Text |
|---|---|---:|---:|---:|
| Quellenverzeichnisse | `perechen` | 5 560 | — | — |
| Bundesgesetze und Verordnungen | `gesetz` | 9 555 | — | — |
| Fassungen des Bundesrechts | `gesetz_fassung` | 21 037 | 16 052 | 4 985 |
| Landesgesetze | `landesgesetz` | 14 427 | — | — |
| Fassungen des Landesrechts | `landesgesetz_fassung` | 14 885 | 14 810 | 75 |
| BMF-Schreiben | `bmf_schreiben` | 4 739 | 3 941 | 798 |
| Ausgaben des Bundessteuerblatts | `bstbl_ausgabe` | 631 | 631 | 0 |
| Gerichte im ECLI-Verzeichnis | `gericht` | 1 179 | — | — |
| Entscheidungen der Bundesgerichte | `gericht_bund` | 105 806 | 22 028 | 83 778 |
| Entscheidungen der Landesgerichte | `gericht_land` | 433 788 | 122 334 | 311 454 |
| EU-Rechtsakte | `eu_rechtsakt` | 19 572 | 18 991 | 581 |
| Entscheidungen von EuGH und EuG | `eu_entscheidung` | 105 668 | 62 708 | 42 960 |
| Völkerrechtliche Verträge | `vertrag` | 6 496 | 189 | 6 307 |
| Drucksachen von Bundestag und Bundesrat | `drucksache` | 2 166 | 58 | 2 108 |
| Anhängige BFH-Verfahren | `bfh_anhaengig` | 3 171 | 0 | 3 171 |
| Behördendokumente | `behoerde_dokument` | 14 441 | 456 | 13 985 |

„Mit Text“ zählt belegte Felder `volltext`, darunter reine Überschriften (`nur_ueberschrift`). Für eine Suche ohne diese Überschriften wählen Sie `text_status = 'veroeffentlicht'`. „Ohne Text“ umfasst fehlende (`kein_text`) und zurückgehaltene Texte (`nicht_veroeffentlicht_rechte_quelle`).

**Beispiel.** Suchen Sie in `gesetz` nach Titel oder Abkürzung. Mit `fna_nr` und `ausfertigung` finden Sie in `gesetz_fassung` die Fassungen nach `gilt_ab`. Fehlt der Text, helfen die Fundstelle oder [Gesetze im Internet](https://www.gesetze-im-internet.de/index.html).

## Textauswahl und fehlende Texte

Wir nehmen verfügbare Texte auf, sofern die Quelle die Weiterveröffentlichung nicht ausdrücklich untersagt. Dabei gelten die Bedingungen des jeweiligen Teils. Bei ungeklärter Herkunft, beschädigten Texten und ungeprüften Übernahmen aus älteren Beständen bleibt es beim bibliografischen Nachweis.

Ein Vorbehalt für Text und Data Mining allein führt bei uns nicht zum Ausschluss. Hinweise der Länderportale finden Sie unter [BW](https://www.landesrecht-bw.de/jportal/portal/page/fshelp.psml?cmsuri=%2Ftechnik%2Fde%2Fimpressum%2Fbsbwimpressum.jsp), [HH](https://www.landesrecht-hamburg.de/jportal/portal/page/fshelp.psml?cmsuri=%2Ftechnik%2Fde%2Fimpressum%2Fbshaimpressum.jsp), [SL](https://recht.saarland.de/jportal/portal/page/fshelp.psml?cmsuri=%2Ftechnik%2Fde%2Fimpressum%2Fbsslimpressum.jsp), [RP](https://www.landesrecht.rlp.de/jportal/portal/page/fshelp.psml?cmsuri=%2Ftechnik%2Fde%2Fimpressum%2Fbsrpimpressum.jsp), [BE](https://gesetze.berlin.de/jportal/portal/page/fshelp.psml?cmsuri=%2Ftechnik%2Fde%2Fimpressum%2Fbsbeimpressum.jsp), [HE](https://www.rv.hessenrecht.hessen.de/jportal/portal/page/fshelp.psml?cmsuri=%2Ftechnik%2Fde%2Fimpressum%2Fbshessenimpressum.jsp), [ST](https://www.landesrecht.sachsen-anhalt.de/jportal/portal/page/fshelp.psml?cmsuri=%2Ftechnik%2Fde%2Fimpressum%2Fbsstimpressum.jsp), [MV](https://www.landesrecht-mv.de/jportal/portal/page/fshelp.psml?cmsuri=%2Ftechnik%2Fde%2Fimpressum%2Fbsmvimpressum.jsp), [TH](https://landesrecht.thueringen.de/jportal/portal/page/fshelp.psml?cmsuri=%2Ftechnik%2Fde%2Fimpressum%2Fbsthimpressum.jsp), [SH](https://www.gesetze-rechtsprechung.sh.juris.de/jportal/portal/page/fshelp.psml?cmsuri=%2Ftechnik%2Fde%2Fimpressum%2Fbsshimpressum.jsp).

Bei ausdrücklichen Beschränkungen der Weitergabe zeigen wir nur den Nachweis. Beispiele sind Gerichtstexte aus Bremen (siehe [OVG Bremen](https://www.oberverwaltungsgericht.bremen.de/impressum-1478)), Kopien aus [VORIS](https://voris.wolterskluwer-online.de/nutzungsvorbehalt), ESAMOSplus und dem [Internet Archive](https://archive.org/about/terms) sowie Angaben des BFH zu anhängigen Verfahren. Die gesonderte Regelung des BFH für Entscheidungen und Pressemitteilungen steht weiter unten.

In `text_status_grund` finden Sie den Grund für die Zurückhaltung, in `text_hinweis` Hinweise zu Quelle und Nutzung. Folgen Sie, soweit vorhanden, `text_herkunft_url` oder suchen Sie beim Herausgeber nach Aktenzeichen und Datum bzw. nach Gesetz und Fassungsdatum.

Weitere Quellen mit Hinweisen zur Nutzung oder zur Herkunft der Texte sind [Bundesgesetzblatt](https://www.recht.bund.de/de/serviceseiten/nutzungshinweise/nutzungshinweise_node.html), [BRAVORS](https://bravors.brandenburg.de/de/nutzungshinweise), [RECHT.NRW](https://recht.nrw.de/fragen-und-antworten-faq/), [REVOSax](https://www.revosax.sachsen.de/impressum), [Entscheidungsportal Brandenburg](https://gerichtsentscheidungen.brandenburg.de/seite/nutzungshinweise) und [buzer.de](https://www.buzer.de/impressum.htm).

## Stichproben zur Texttreue

Wir verglichen Entscheidungstexte mit den Veröffentlichungen der Gerichte. In der ersten Stichprobe stimmten beim BGH 59 von 59 und beim BSG 7 von 7 Texten überein. Diese Texte sind enthalten. Beim BVerfG stimmten 22 von 41 Texten überein. Zu den 19 Abweichungen gehörten fehlende Aktenzeichen und doppelte Passagen. Für alle 4.494 BVerfG-Entscheidungen aus dem Bestand der ersten Stichprobe enthält die Ausgabe nur bibliografische Nachweise.

In einer zweiten Stichprobe aus drei Zenodo-Sammlungen stimmten 39 von 40 Texten überein (97,5 %). Im verbleibenden Fall fehlten sieben von 15 Randnummern, obwohl der Wortlaut übereinstimmte.

In einer dritten Stichprobe verglichen wir 100 zuvor importierte Entscheidungen aus „Rechtsprechung im Internet“ mit den amtlichen XML-Dateien. 38 Texte stimmten überein, 62 wichen ab. Unter anderem fehlten Randnummern oder Textpassagen. Alle 68.703 Entscheidungen dieses Bestands sind nur bibliografisch nachgewiesen. Wir planen, die übernommenen Texte durch die amtliche NeuRIS-Ausgabe zu ersetzen.

In einer vierten Stichprobe haben wir 40 Entscheidungen aus Open Legal Data mit den Gerichtsportalen verglichen: 24 stimmen überein; bei 8 stimmen Text und Randnummern überein, es fehlt nur der Leitsatz des Portals; bei 7 enthält der Text Fehler (Auslassungen, fremde Zeilen, verschobene Randnummern, zusammengezogene Absätze, falsches Jahr); 1 wurde nicht geprüft. Die Fehler häufen sich bei einzelnen Portalen: NRWE und Hessen 18 von 18 übereinstimmend, juris-Portale Haupttext 11 von 11 korrekt (siehe Bekannte Fehler). Die Angaben zur Texttreue gelten jeweils nur für die geprüfte Stichprobe. Die veröffentlichten Volltexte des Open-Legal-Data-Teils finden Sie mit `lizenz = 'ODbL-1.0' AND text_status = 'veroeffentlicht'`.

## Lizenzen nach Bestandteilen

Bei Nutzung der gesamten Datenbank gelten die Bedingungen aller Teile zusammen. Prüfen Sie pro Zeile `lizenz`, den Geltungsbereich in `lizenz_teil` und bei Volltexten auch `text_hinweis`. Außerhalb des Open-Legal-Data-Teils stehen Zusammenstellung, Schlüssel und Metadaten unter CC BY 4.0. Für Volltexte können Einschränkungen der kommerziellen Nutzung und der Weitergabe bearbeiteter Fassungen gelten.

| Code | Bestandteil | Lizenz oder Rechtsgrundlage | Bedingungen und Hinweise |
|---|---|---|---|
| `CC-BY-4.0` | Eigene Beiträge von LeckerMath und Nachweise außerhalb des ODbL-Teils | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) | LeckerMath als Quelle nennen, Lizenz verlinken und Änderungen kennzeichnen. Kommerzielle Nutzung ist möglich. |
| `ODbL-1.0` | Texte aus [Open Legal Data](https://de.openlegaldata.io/pages/imprint/) sowie Einträge, deren Schlüsselverzeichnis (`perechen.url`) bei `de.openlegaldata.io` liegt (Volltext, Schlüssel und Metadaten dieser Zeilen) | [ODbL 1.0](https://opendatacommons.org/licenses/odbl/1-0/) | Open Legal Data als Quelle nennen, Hinweise beibehalten und Lizenz verlinken. Share-Alike (4.4) verlangt für eine öffentlich genutzte abgeleitete Datenbank die ODbL oder eine dort zugelassene Lizenz. Maschinenlesbaren Zugang nach Abschnitt 4.6 anbieten. Diese Ausgabe ist die maschinenlesbare Kopie für diese Fassung. |
| `UrhG-5` | Amtliche Werke oder Texte mit Quellenbedingungen | [§ 5 UrhG](https://www.gesetze-im-internet.de/urhg/__5.html) | Der amtliche Wortlaut nach Abs. 1 ist urheberrechtlich nicht geschützt. Bei sonstigen Texten die Bedingungen in `text_hinweis` prüfen. |
| `EU-2011-833` | EUR-Lex, Amt für Veröffentlichungen, CURIA | [2011/833/EU](https://eur-lex.europa.eu/eli/dec/2011/833/oj) | © Europäische Union, EUR-Lex als Quelle nennen. Änderungen kennzeichnen und den ursprünglichen Sinn wahren. |
| `CC-BY-ND-3.0-DE` | Eigene Texte von [APAS](https://www.apasbafa.bund.de/APAS/DE/Service/Impressum/impressum_node.html) | [CC BY-ND 3.0 DE](https://creativecommons.org/licenses/by-nd/3.0/de/) | Quelle nennen und nur unverändert weitergeben, soweit nicht anders gekennzeichnet. |
| `CC-BY-NC-ND-3.0-DE` | Volltexte mit diesem Code | [CC BY-NC-ND 3.0 DE](https://creativecommons.org/licenses/by-nc-nd/3.0/de/) | Quelle nennen, Lizenz verlinken und nur unverändert zu nicht kommerziellen Zwecken weitergeben. |
| `CC-BY-4.0-nulegal` | Aufbereitung durch nu:legal | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) | Quelle: nu:legal – recht.nulegal.eu. Lizenz verlinken und Änderungen kennzeichnen. |

Die CC BY 4.0 für eigene Beiträge umfasst nicht den Datenbankteil aus Open Legal Data. Bei Entscheidungen aus Open Legal Data, deren Erstquelle die Weiterverwendung ausdrücklich untersagt (VORIS, Bremen, ESAMOSplus), veröffentlichen wir nur den Nachweis.

Korpora von Fobbe auf Zenodo ([CE-BGH](https://zenodo.org/records/15153244), [CE-BVerwG](https://zenodo.org/records/10809039), [CE-BVerfG](https://zenodo.org/records/16932395)) — [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/) bezeichnet die Freigabe der Quellsammlungen. Dafür gibt es keinen eigenen Code in `lizenz_teil`. Die Kopien sind als „nicht amtlich“ gekennzeichnet.

- Für BMF-Schreiben wenden wir die Ausnahme für „amtliche Erlasse“ an. Bei Ausgaben des Bundessteuerblatts und BMF-Schreiben aus FragDenStaat stützen wir uns auf die Einschätzung des Portalbetreibers, dass Behördenantworten in der Regel amtliche Werke nach § 5 UrhG sind. Die konsolidierten Fassungen von buzer.de sind privat erstellt und nicht amtlich.
- Die Bedingungen je Text stehen in `text_hinweis`. Bei BaFin (bafin.de) und Destatis (destatis.de) ist die Quelle anzugeben, bei öffentlichen Downloads der DVKA (dvka.de) „GKV-Spitzenverband, DVKA“. Informationen der Bundesbank (bundesbank.de) dürfen nicht verändert werden. Quellenangabe „Quelle: Deutsche Bundesbank“.
- Bei der EZB (bankingsupervision.europa.eu) ist auf korrekte Wiedergabe und Quellenangabe zu achten. Auch EBA (eba.europa.eu), EIOPA (eiopa.europa.eu) und ESMA (esma.europa.eu) verlangen eine Quellenangabe. Bei der Weiterveröffentlichung bearbeiteter oder übersetzter ESMA-Texte ist der jeweils vorgeschriebene Haftungsausschluss aufzunehmen.
- Der [Bundesfinanzhof](https://www.bundesfinanzhof.de/de/impressum/) schreibt zu Entscheidungen und Pressemitteilungen „Sie dürfen jedoch nicht verändert werden. Bei jeder Veröffentlichung ist die Quelle anzugeben.“
- Bei Gesetzesarchiven beachten Sie [The Unlicense](https://github.com/bundestag/gesetze/blob/master/LICENSE) bzw. [BSD-3-Clause](https://github.com/QuantLaw/gesetze-im-internet/blob/master/LICENSE.txt). [BAYERN.RECHT](https://www.gesetze-bayern.de/Content/Document/Nutzungshinweise?view=Print) behandelt redaktionelle Leitsätze gesondert. Bei [NRWE](https://nrwesuche.justiz.nrw.de/) bezieht sich die kostenfreie Nutzung auf dort enthaltene Entscheidungen. Für EU-Dokumente gilt der Hinweis © Europäische Union, EUR-Lex, Beschluss 2011/833/EU.

## Bekannte Fehler

| Nr. | Bekannter Fehler | Zeilen | Erkennbar an |
|---:|---|---|---|
| 1 | Landesgerichte: Text enthält eine vorangestellte Kopfzeile der Aufbereitung (Gericht, Art, Datum, Az., ECLI); Text nicht veröffentlicht, nur Schlüssel. Wird in Version 2.1 behoben (Kopfzeile entfernt, Text veröffentlicht). | 165 652 | `gericht_land.text_status_grund = 'Text enthält eine nachträglich eingefügte Kopfzeile; Korrektur ausstehend'` |
| 2 | Bundesgerichte: dieselbe Kopfzeile; nur Schlüssel. Wird in Version 2.1 behoben. | 85 | `gericht_bund.text_status_grund wie Nr. 1` |
| 3 | BAYERN.RECHT: Text enthält redaktionelle Leitsätze eines Verlags („(redaktioneller Leitsatz)“, „(red. LS …)“); nur Schlüssel. Wird in Version 2.1 behoben (Leitsätze entfernt, Text veröffentlicht). | 5 844 | `gericht_land.portal = 'gesetze-bayern.de' AND text_status_grund = 'Text enthält redaktionelle Leitsätze eines Verlags; nur Schlüssel und Fundstelle'` |
| 4 | BAYERN.RECHT, übrige veröffentlichte Texte: Hinweis „redaktionelle Leitsätze ausgenommen“ nicht einzeln geprüft; Portalfelder (Titel, Normenkette, Schlagworte) stehen am Textanfang. Wird in Version 2.1 geprüft und behoben. | 7 622 | `gericht_land.portal = 'gesetze-bayern.de' AND text_status = 'veroeffentlicht'` |
| 5 | Texte aus Open Legal Data: Stichprobe 40 — 24 gleich dem Gerichtstext, bei 8 fehlt nur der Leitsatz des Portals, 7 weichen ab (Portale Baden-Württemberg, Brandenburg, Bayern), 1 nicht prüfbar. Nicht amtlich. Wird in Version 2.1 durch den Text des Gerichtsportals ersetzt. | 44 473 | `gericht_land.lizenz = 'ODbL-1.0' AND text_status = 'veroeffentlicht'` |
| 6 | Bundesgerichte, Texte von rechtsprechung-im-internet.de: teils fehlen Randnummern, Inhaltsverzeichnisse (BVerfG), Berichtigungsbeschlüsse, Hinweise der Dokumentationsstelle; Fußnoten als „1“. In dieser Ausgabe nur Schlüssel. Wird in Version 2.1 durch den amtlichen NeuRIS-Export ersetzt. | 68 702 | `gericht_bund.text_status_grund = 'Herkunft des Textes über eine frühere eigene Sammlung; Prüfung der Übereinstimmung mit der Quelle ausstehend'` |
| 7 | Landesgerichte: Datum oder Aktenzeichen in der Kopfzeile der Aufbereitung weicht von der Zeile ab (Zeile oder Kopfzeile falsch). Wird in Version 2.1 am Portal geprüft. | 8 | Liste in Version 2.1 |
| 8 | Landesgerichte: ECLI im Text, Feld ecli leer (dieselbe ECLI bei einer anderen Entscheidung bzw. bei zwei Entscheidungen). Wird in Version 2.1 am Portal geklärt. | 5 | Liste in Version 2.1 |
| 9 | Landesgesetze Nordrhein-Westfalen: grund_dosl enthält eine Zeile unseres Arbeitsverzeichnisses statt nur der amtlichen Adresse; grund_stelle mit interner Kennung. Wird in Version 2.1 behoben. | 1 476 + 16 | `landesgesetz.grund_dosl LIKE '%.tsv%'; grund_stelle LIKE '%neud_id%'` |
| 10 | Tabelle ausgabe: Spalte programm nennt den internen Programmnamen. Wird in Version 2.1 behoben. | 1 | `ausgabe.programm` |
| 11 | Namen im Schema: perechen, perechen_md5 und Spalten \*_dosl (Kürzel aus dem Russischen); vorgesehen: verzeichnis, verzeichnis_md5, \*_wortlaut. Wird in Version 2.1 umbenannt. | — | Tabellen- und Spaltennamen |
| 12 | lizenz_teil: Code CC-BY-NC-ND-3.0-DE ohne Zeilen; CC0 der Fobbe-Datensätze ohne eigenen Code; Copyright-Hinweis der BSD-3-Lizenz (QuantLaw-Archiv, gesetz_fassung) nicht wiedergegeben. Wird in Version 2.1 behoben. | — | `lizenz_teil; gesetz_fassung.text_hinweis LIKE '%BSD-3%'` |
| 13 | Volltexte enthalten E-Mail-Adressen aus der Quelle (unverändert übernommen), darunter möglicherweise Adressen von Personen. Wird in Version 2.1 geprüft. | bmf 391, behoerde 93, bstbl 102, eu_rechtsakt 232, eu_entscheidung 7, gericht_bund 14 (v4) | `volltext ~ E-Mail-Muster` |
| 14 | Landesgerichte: 7 127 Entscheidungstexte stammen aus einer fremden Git-Kopie (germany-law), nicht direkt vom Portal; Herkunft nicht eindeutig belegt. In dieser Ausgabe nur Schlüssel und Metadaten, ohne Volltext. Wird in Version 2.1 behoben (Text vom amtlichen Portal). | 7 127 | `gericht_land.text_status_grund = 'Text aus einem fremden Archiv (germany-law); Herkunft nicht amtlich belegt'` |
| 15 | BVerfG, überwiegend 1992–2009: Texte aus einer älteren Sammlung; Stichprobe gegen bundesverfassungsgericht.de zeigte fehlende Aktenzeichen im Rubrum, fehlende oder verschobene Randnummern, doppelte Absätze. In dieser Ausgabe nur Schlüssel und Metadaten, ohne Volltext. Wird in Version 2.1 behoben (Text von bundesverfassungsgericht.de). | 4 496 (davon 47 in Version 2.1 aus NeuRIS) | `gericht_bund.gericht LIKE 'BVerfG%' AND text_status_grund = 'Herkunft des Textes nicht belegt'` |
| 16 | Tabelle ausgabe, Spalte lizenz: Satz beginnt nach dem Punkt klein („ausgenommen der Teil …“). Wird in Version 2.1 behoben. | 1 | `ausgabe.lizenz` |
| 17 | Schemadatei heißt DDL_oeffentlich_v3.sql, obwohl Schema dieser Ausgabe. Wird in Version 2.1 behoben. | 1 | Dateiname |

## Bekannte Lücken und Mitarbeit

Einige Bundesfassungen bestehen nur aus der Überschrift. Bei einem Teil der Gerichtsentscheidungen steht die Korrektur nachträglich eingefügter Kopfzeilen aus. Einzelne BMF-Schreiben mit Dienstgebrauchsvermerk sind nur nachgewiesen. Ausgenommen sind Literatur, gesperrte Behördendokumente sowie einzelne Gesetze und Drucksachen.

Wir wollen die Sammlung laufend aktualisieren und um ältere Fassungen erweitern. Hinweise auf fehlende Dokumente, Korrekturen mit Fundstelle und Kooperationen zur Freigabe weiterer Texte sind willkommen. Die Vektordaten sollen später separat erscheinen.

## Kontakt

LeckerMath, Marsbruchstraße 33, 44287 Dortmund · [kontakt@leckermath.de](mailto:kontakt@leckermath.de)

---


# German tax law and related areas of law

This reference database helps readers locate primary documents. Every included entry retains its complete primary key and bibliographic record even when the text is unavailable.

**Version 2.0.0** · **Data as of 21 December 2026** · PostgreSQL dump. Import into an empty PostgreSQL database using `pg_restore` for an archive or `psql` for a plain SQL file.

Two tables supplement the 16 data tables. `ausgabe` records the snapshot date (`stand`), publisher, contact details and text selection criteria. `lizenz_teil` lists the name, link and scope (`gilt_fuer`) for each licence code.

## Coverage

Each key counts once per table. A law can have multiple versions, so adding the rows would overcount distinct documents. A dash marks tables without a text field.

| Type | Table | Keys | With text | Without text |
|---|---|---:|---:|---:|
| Source registers | `perechen` | 5 560 | — | — |
| Federal laws and regulations | `gesetz` | 9 555 | — | — |
| Federal legislation by version | `gesetz_fassung` | 21 037 | 16 052 | 4 985 |
| State laws | `landesgesetz` | 14 427 | — | — |
| State legislation by version | `landesgesetz_fassung` | 14 885 | 14 810 | 75 |
| Federal Ministry of Finance letters | `bmf_schreiben` | 4 739 | 3 941 | 798 |
| Federal Tax Gazette issues | `bstbl_ausgabe` | 631 | 631 | 0 |
| Courts in the ECLI register | `gericht` | 1 179 | — | — |
| Federal court decisions | `gericht_bund` | 105 806 | 22 028 | 83 778 |
| State court decisions | `gericht_land` | 433 788 | 122 334 | 311 454 |
| EU legal acts | `eu_rechtsakt` | 19 572 | 18 991 | 581 |
| Court of Justice and General Court decisions | `eu_entscheidung` | 105 668 | 62 708 | 42 960 |
| International treaties | `vertrag` | 6 496 | 189 | 6 307 |
| Bundestag and Bundesrat papers | `drucksache` | 2 166 | 58 | 2 108 |
| Pending Federal Fiscal Court cases | `bfh_anhaengig` | 3 171 | 0 | 3 171 |
| Agency documents | `behoerde_dokument` | 14 441 | 456 | 13 985 |

“With text” counts non-null `volltext` fields, including headings alone (`nur_ueberschrift`). Use `text_status = 'veroeffentlicht'` to exclude heading-only records. “Without text” covers missing texts (`kein_text`) and withheld texts (`nicht_veroeffentlicht_rechte_quelle`).

**Example.** Look up the title or abbreviation in `gesetz`. Use `fna_nr` and `ausfertigung` to find versions in `gesetz_fassung` by effective date (`gilt_ab`). If the text is missing, follow the publication reference or search [Gesetze im Internet](https://www.gesetze-im-internet.de/index.html).

## Text selection and missing texts

We include available texts unless the source expressly prohibits republication. Each component retains its own terms. We provide only bibliographic records for texts of unknown origin, damaged texts and unverified copies from earlier collections.

A reservation concerning text and data mining alone does not exclude a text from this release. See the state portals’ notices at [BW](https://www.landesrecht-bw.de/jportal/portal/page/fshelp.psml?cmsuri=%2Ftechnik%2Fde%2Fimpressum%2Fbsbwimpressum.jsp), [HH](https://www.landesrecht-hamburg.de/jportal/portal/page/fshelp.psml?cmsuri=%2Ftechnik%2Fde%2Fimpressum%2Fbshaimpressum.jsp), [SL](https://recht.saarland.de/jportal/portal/page/fshelp.psml?cmsuri=%2Ftechnik%2Fde%2Fimpressum%2Fbsslimpressum.jsp), [RP](https://www.landesrecht.rlp.de/jportal/portal/page/fshelp.psml?cmsuri=%2Ftechnik%2Fde%2Fimpressum%2Fbsrpimpressum.jsp), [BE](https://gesetze.berlin.de/jportal/portal/page/fshelp.psml?cmsuri=%2Ftechnik%2Fde%2Fimpressum%2Fbsbeimpressum.jsp), [HE](https://www.rv.hessenrecht.hessen.de/jportal/portal/page/fshelp.psml?cmsuri=%2Ftechnik%2Fde%2Fimpressum%2Fbshessenimpressum.jsp), [ST](https://www.landesrecht.sachsen-anhalt.de/jportal/portal/page/fshelp.psml?cmsuri=%2Ftechnik%2Fde%2Fimpressum%2Fbsstimpressum.jsp), [MV](https://www.landesrecht-mv.de/jportal/portal/page/fshelp.psml?cmsuri=%2Ftechnik%2Fde%2Fimpressum%2Fbsmvimpressum.jsp), [TH](https://landesrecht.thueringen.de/jportal/portal/page/fshelp.psml?cmsuri=%2Ftechnik%2Fde%2Fimpressum%2Fbsthimpressum.jsp), [SH](https://www.gesetze-rechtsprechung.sh.juris.de/jportal/portal/page/fshelp.psml?cmsuri=%2Ftechnik%2Fde%2Fimpressum%2Fbsshimpressum.jsp).

Where sources expressly restrict redistribution, we provide only the record. Examples include Bremen court texts (see the [Higher Administrative Court](https://www.oberverwaltungsgericht.bremen.de/impressum-1478)), copies from [VORIS](https://voris.wolterskluwer-online.de/nutzungsvorbehalt), ESAMOSplus and the [Internet Archive](https://archive.org/about/terms), and Federal Fiscal Court listings of pending cases. The court has separate terms for decisions and press releases, quoted below.

Check `text_status_grund` for the reason a text was withheld and `text_hinweis` for source and reuse notes. Follow `text_herkunft_url` where available or search the issuer’s site by case number and date or by law and version date.

Further sources for checking provenance or terms of use include [Federal Law Gazette](https://www.recht.bund.de/de/serviceseiten/nutzungshinweise/nutzungshinweise_node.html), [BRAVORS](https://bravors.brandenburg.de/de/nutzungshinweise), [RECHT.NRW](https://recht.nrw.de/fragen-und-antworten-faq/), [REVOSax](https://www.revosax.sachsen.de/impressum), [Brandenburg’s decisions portal](https://gerichtsentscheidungen.brandenburg.de/seite/nutzungshinweise) and [buzer.de](https://www.buzer.de/impressum.htm).

## Sample checks for accuracy

We compared decision texts with court publications. In the first sample, all 59 BGH texts and all 7 BSG texts matched. This release includes those texts. For the BVerfG, 22 of 41 texts matched. The 19 discrepancies included missing case numbers and duplicated passages. This release provides only bibliographic records for all 4,494 BVerfG decisions from the collection used for the first sample.

In a second sample from three Zenodo collections, 39 of 40 texts matched (97.5%). In the remaining case, seven of 15 paragraph numbers were missing even though the wording matched.

In a third sample, we compared 100 decisions from Rechtsprechung im Internet imported previously with the official XML files. Of these, 38 matched and 62 differed. Some lacked paragraph numbers or passages of text. This release provides only bibliographic records for all 68,703 decisions in this collection. We plan to replace the earlier copies with the official NeuRIS export.

In a fourth sample, we compared 40 decisions from Open Legal Data with the court portals: 24 match; in 8 the text and margin numbers match and only the portal's headnote is missing; in 7 the text contains errors (omissions, foreign lines, shifted margin numbers, merged paragraphs, wrong year); 1 was not checked. Errors cluster in individual portals: NRWE and Hesse 18 of 18 matching, juris portals main text 11 of 11 correct (see Known issues). Each finding applies only to the sample examined. To locate published full texts in the Open Legal Data component, use `lizenz = 'ODbL-1.0' AND text_status = 'veroeffentlicht'`.

## Licences by component

When reusing the whole database, comply with all component terms together. Check each row’s `lizenz` code, its scope in `lizenz_teil` and, for full texts, `text_hinweis`. Outside the Open Legal Data component, CC BY 4.0 covers the compilation, keys and metadata. Full texts may carry restrictions on commercial use and distribution of adaptations.

| Code | Component | Licence or legal basis | Conditions and notes |
|---|---|---|---|
| `CC-BY-4.0` | LeckerMath’s own contributions and records outside the ODbL component | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) | Credit LeckerMath, link to the licence and indicate changes. Commercial use is permitted. |
| `ODbL-1.0` | Texts from [Open Legal Data](https://de.openlegaldata.io/pages/imprint/) and entries whose key register (`perechen.url`) is hosted at `de.openlegaldata.io` (full text, keys and metadata of these rows) | [ODbL 1.0](https://opendatacommons.org/licenses/odbl/1-0/) | Credit Open Legal Data, retain notices and link to the licence. Share-alike (4.4) requires licensing a publicly used derivative database under the ODbL or another licence permitted there. Offer machine-readable access under section 4.6. This release provides the machine-readable copy for this version. |
| `UrhG-5` | Official works or texts subject to source terms | [§ 5 UrhG](https://www.gesetze-im-internet.de/urhg/__5.html) | Section 5(1) exempts the official wording from copyright. For other texts check the terms in `text_hinweis`. |
| `EU-2011-833` | EUR-Lex, Publications Office, CURIA | [2011/833/EU](https://eur-lex.europa.eu/eli/dec/2011/833/oj) | Credit © European Union, EUR-Lex. Indicate changes and preserve the original meaning. |
| `CC-BY-ND-3.0-DE` | Original texts by [APAS](https://www.apasbafa.bund.de/APAS/DE/Service/Impressum/impressum_node.html) | [CC BY-ND 3.0 DE](https://creativecommons.org/licenses/by-nd/3.0/de/) | Credit the source and redistribute unchanged unless otherwise marked. |
| `CC-BY-NC-ND-3.0-DE` | Full texts bearing this code | [CC BY-NC-ND 3.0 DE](https://creativecommons.org/licenses/by-nc-nd/3.0/de/) | Credit the source, link to the licence and share only unchanged for non-commercial purposes. |
| `CC-BY-4.0-nulegal` | Processing by nu:legal | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) | Quelle: nu:legal – recht.nulegal.eu. Link to the licence and indicate changes. |

CC BY 4.0 for our own contributions excludes the Open Legal Data database component. For decisions obtained through Open Legal Data whose original source expressly prohibits reuse (VORIS, Bremen, ESAMOSplus), we publish only bibliographic records.

Fobbe’s Zenodo collections ([CE-BGH](https://zenodo.org/records/15153244), [CE-BVerwG](https://zenodo.org/records/10809039), [CE-BVerfG](https://zenodo.org/records/16932395)) — [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/) describes the source collections. It is not a separate code in `lizenz_teil`. These copies are marked “nicht amtlich” (unofficial).

- We apply the exception for “amtliche Erlasse” (official decrees) to Federal Ministry of Finance letters. For Federal Tax Gazette issues and ministry letters obtained via FragDenStaat, we rely on the portal operator’s assessment that government responses generally qualify as official works under section 5 UrhG. The consolidated versions from buzer.de are privately prepared and unofficial.
- See `text_hinweis` for the terms applicable to each text. Credit BaFin (bafin.de) and Destatis (destatis.de) as the source. For public downloads from DVKA (dvka.de), credit “GKV-Spitzenverband, DVKA”. Keep Bundesbank information (bundesbank.de) unchanged and use the credit “Quelle: Deutsche Bundesbank”.
- Reproduce ECB information (bankingsupervision.europa.eu) accurately and cite the source. EBA (eba.europa.eu), EIOPA (eiopa.europa.eu) and ESMA (esma.europa.eu) also require attribution. When republishing adapted or translated ESMA material, include the prescribed disclaimer for that use.
- The [Federal Fiscal Court](https://www.bundesfinanzhof.de/de/impressum/) requires decisions and press releases to remain unchanged and the source to be credited on publication. Its wording is “Sie dürfen jedoch nicht verändert werden. Bei jeder Veröffentlichung ist die Quelle anzugeben.”
- For legislative archives see [The Unlicense](https://github.com/bundestag/gesetze/blob/master/LICENSE) and [BSD-3-Clause](https://github.com/QuantLaw/gesetze-im-internet/blob/master/LICENSE.txt). [BAYERN.RECHT](https://www.gesetze-bayern.de/Content/Document/Nutzungshinweise?view=Print) treats editorial headnotes separately. [NRWE](https://nrwesuche.justiz.nrw.de/) provides free use of decisions held in its database. EU documents carry the notice © European Union, EUR-Lex, Decision 2011/833/EU.

## Known issues

| No. | Known issue | Rows | How to find it |
|---:|---|---|---|
| 1 | State courts: text contains a prepended header line from data preparation; text withheld, key only. Will be fixed in version 2.1. | 165 652 | `gericht_land.text_status_grund = 'Text enthält eine nachträglich eingefügte Kopfzeile; Korrektur ausstehend'` |
| 2 | Federal courts: same header line; key only. Will be fixed in version 2.1. | 85 | `gericht_bund.text_status_grund as in no. 1` |
| 3 | BAYERN.RECHT: text contains a publisher's editorial headnotes; key only. Will be fixed in version 2.1. | 5 844 | `gericht_land.portal = 'gesetze-bayern.de' AND text_status_grund = 'Text enthält redaktionelle Leitsätze eines Verlags; nur Schlüssel und Fundstelle'` |
| 4 | BAYERN.RECHT, other published texts: note not individually verified; portal fields at start of text. Will be checked and fixed in version 2.1. | 7 622 | `gericht_land.portal = 'gesetze-bayern.de' AND text_status = 'veroeffentlicht'` |
| 5 | Texts from Open Legal Data: sample of 40 — 24 identical, 8 lack only the portal headnote, 7 deviate, 1 not checkable. Not official. Will be replaced by the court portal text in version 2.1. | 44 473 | `gericht_land.lizenz = 'ODbL-1.0' AND text_status = 'veroeffentlicht'` |
| 6 | Federal courts, texts from rechtsprechung-im-internet.de: some lack margin numbers, tables of contents, correction orders; footnotes shown as "1". In this release key only. Will be replaced by the official NeuRIS export in version 2.1. | 68 702 | `gericht_bund.text_status_grund = 'Herkunft des Textes über eine frühere eigene Sammlung; Prüfung der Übereinstimmung mit der Quelle ausstehend'` |
| 7 | State courts: date or file number in the header differs from the record. Will be checked against the portal in version 2.1. | 8 | List in version 2.1 |
| 8 | State courts: ECLI in text, field ecli empty (ECLI duplicated). Will be clarified in version 2.1. | 5 | List in version 2.1 |
| 9 | NRW state laws: grund_dosl holds a line of our working list instead of the official URL only; grund_stelle with internal id. Will be fixed in version 2.1. | 1 476 + 16 | `landesgesetz.grund_dosl LIKE '%.tsv%'; grund_stelle LIKE '%neud_id%'` |
| 10 | Table ausgabe: column programm shows an internal program name. Will be fixed in version 2.1. | 1 | `ausgabe.programm` |
| 11 | Schema names perechen, \*_dosl will be renamed to verzeichnis, \*_wortlaut in version 2.1. | — | Table and column names |
| 12 | lizenz_teil: code without rows; CC0 of the Fobbe datasets has no code; BSD-3 copyright notice not reproduced. Will be fixed in version 2.1. | — | `lizenz_teil; gesetz_fassung.text_hinweis LIKE '%BSD-3%'` |
| 13 | Full texts contain e-mail addresses from the source, possibly of individuals. Will be checked in version 2.1. | bmf 391, behoerde 93, bstbl 102, eu_rechtsakt 232, eu_entscheidung 7, gericht_bund 14 (v4) | `volltext ~ email pattern` |
| 14 | State courts: 7 127 decision texts come from a third-party Git copy (germany-law), not directly from the portal; provenance not verified. In this release key and metadata only, no full text. Will be fixed in version 2.1 (text from the official portal). | 7 127 | `gericht_land.text_status_grund = 'Text aus einem fremden Archiv (germany-law); Herkunft nicht amtlich belegt'` |
| 15 | Federal Constitutional Court, mostly 1992–2009: texts from an older collection; a sample against bundesverfassungsgericht.de showed missing docket numbers, missing or shifted paragraph numbers, duplicated paragraphs. In this release key and metadata only, no full text. Will be fixed in version 2.1 (text from bundesverfassungsgericht.de). | 4 496 (47 of these from NeuRIS in version 2.1) | `gericht_bund.gericht LIKE 'BVerfG%' AND text_status_grund = 'Herkunft des Textes nicht belegt'` |
| 16 | Table ausgabe, column lizenz: sentence starts in lower case. Will be fixed in version 2.1. | 1 | `ausgabe.lizenz` |
| 17 | Schema file is named DDL_oeffentlich_v3.sql. Will be renamed in version 2.1. | 1 | File name |

## Known gaps and collaboration

Some federal versions contain only a heading. Some decisions await correction of headers added after publication. Certain Finance Ministry letters marked for official use only have records without text. Exclusions include secondary literature, restricted agency documents and selected laws and parliamentary papers.

We plan to keep the collection current and extend its historical coverage. We welcome reports of missing documents, corrections with source references and partnerships to make more texts available. A separate vector dataset is planned for a later release.

## Contact

LeckerMath, Marsbruchstraße 33, 44287 Dortmund · [kontakt@leckermath.de](mailto:kontakt@leckermath.de)
