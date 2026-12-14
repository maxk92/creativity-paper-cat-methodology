# Instruktion: Begründung der Kreativitätsdefinition in Methoden und Limitationen einfügen

**Ziel:** In `manuscript.qmd` (1) im Abschnitt *Method → Rating procedure* die Abweichung von der CAT-Regel begründen und (2) in *Limitations and future research* die Folgen dieser Abweichung benennen. Fehlende Quellen werden in die Bib-Datei eingetragen.

**Dateien**
- Manuskript: `manuscript.qmd`
- Bibliografie: `/home/max/drive/phd_library.bib` (so im YAML-Header unter `bibliography:` angegeben)

**Allgemeine Regeln**
- Nur die unten beschriebenen Stellen ändern, sonst nichts umformulieren.
- Den Text wörtlich übernehmen. Ändere einen Zitationsschlüssel nur, wenn Schritt 1 ergibt, dass dieselbe Quelle in der Bib-Datei unter einem anderen Schlüssel steht.
- Sprache und Stil des Manuskripts beibehalten (britisches Englisch, „judgments“, „raters“).

---

## Schritt 1: Zitationsschlüssel prüfen (vor allen Änderungen)

Diese Schlüssel werden in den neuen Sätzen verwendet:

| Schlüssel | Quelle | Status |
|---|---|---|
| `amabile1982` | Amabile (1982) | im Manuskript bereits verwendet |
| `hennessey2011` | Hennessey, Amabile & Mueller (2011) | im Manuskript bereits verwendet |
| `cseh2019` | Cseh & Jeffries (2019) | im Manuskript bereits verwendet |
| `kempe2018` | Kempe & Memmert (2018) | im Manuskript bereits verwendet |
| `memmert2010` | Memmert (2010) | im Manuskript bereits verwendet |
| `orth2017` | Orth et al. (2017) | im Manuskript bereits verwendet |
| `kaufman2009` | Kaufman, Baer & Cole (2009) | im Manuskript bereits verwendet |
| `baer2004` | Baer, Kaufman & Gentile (2004) | **neu, prüfen** |
| `baron1988` | Baron & Hershey (1988) | **neu, prüfen** |
| `lefgren2015` | Lefgren, Platt & Price (2015) | **neu, prüfen** |
| `diedrich2015` | Diedrich et al. (2015) | **neu, prüfen** |
| `lloydcox2022` | Lloyd-Cox, Pickering & Bhattacharya (2022) | **neu, prüfen** |
| `long2014` | Long (2014) | **neu, prüfen** |
| `memmert2015` | Memmert (2015), Buch | **neu, prüfen** |

Für jede **neue** Quelle:

1. Die Bib-Datei nach der DOI durchsuchen; für `memmert2015` ohne DOI nach dem Titel „Teaching tactical creativity“.
2. Wird die Quelle unter einem **anderen Schlüssel** gefunden: Diesen Schlüssel in den Texten aus Schritt 2 und 3 verwenden und keinen neuen Eintrag anlegen.
3. Wird sie nicht gefunden: Den BibTeX-Eintrag aus Schritt 4 anfügen.
4. Liegt ein **gleichnamiger Schlüssel für eine andere Quelle** vor (z. B. `long2014` für ein anderes Paper von Long): Den neuen Schlüssel mit Suffix anlegen (`long2014a` usw.) und im Text entsprechend ersetzen.

Zusätzlich: Die Bib-Datei nach dem eigenen Paper **Paul, Klemp & Memmert („Beyond Outcome Bias“)** durchsuchen (Titel enthält „outcome bias“, Autor Paul). Wird es gefunden, seinen Schlüssel in Schritt 2 hinter `@lefgren2015` einfügen (`[@baron1988; @lefgren2015; @<schlüssel>]`). Wird es nicht gefunden, nichts erfinden und den Text unverändert lassen.

**Achtung, Zotero/Better BibTeX:** Steht im Kopf der Bib-Datei, dass sie von Better BibTeX automatisch exportiert wird, oder wird sie erkennbar automatisch erzeugt, die Bib-Datei **nicht** direkt bearbeiten. Die neuen Einträge stattdessen in `new_references.bib` neben `manuscript.qmd` schreiben und den Nutzer darauf hinweisen, dass sie in Zotero importiert werden müssen, da manuelle Änderungen sonst beim nächsten Export überschrieben werden.

---

## Schritt 2: Methoden, Abschnitt `## Rating procedure`

**Ort:** Zweiter Absatz des Abschnitts `## Rating procedure` (er beginnt mit „Before the familiarisation clips, the raters read a definition of creativity …“). Den letzten Satz dieses Absatzes ersetzen.

**Zu ersetzender Text (exakt):**

```
Showing a definition departs from the CAT rule that raters receive no criteria [@hennessey2011] and resembles the procedure of trained-rater studies in sport [@kempe2018; @memmert2010].
```

**Neuer Text:**

```
Showing a definition departs from the CAT rule that raters receive no criteria [@amabile1982; @baer2004; @hennessey2011], although whether raters can be given explicit definitions without losing the theoretical neutrality of the CAT is itself listed among its open questions [@cseh2019], and it resembles the procedure of trained-rater studies in sport [@kempe2018; @memmert2010]. We gave the definition for three reasons: evaluations of decisions are biased by their observed outcomes [@baron1988; @lefgren2015], which in football would let the result of an action rather than the solution it represents drive its rating; without criteria, raters weigh originality and usefulness differently and shift this weighting with the context of the product, so that usefulness remains an unclear criterion [@diedrich2015; @long2014; @lloydcox2022]; and the target of the ratings was the tactical creativity of an action, that is, a creative solution with consequences for the game objective, rather than the creativity of its motor execution alone, which may be original without bearing on the outcome of the game [@memmert2010; @memmert2015; @orth2017].
```

---

## Schritt 3: Limitationen, Abschnitt `## Limitations and future research`

**Ort:** Zweiter Absatz des Abschnitts (er beginnt mit „Second, the expertise of the raters was not assessed.“). Den neuen Satz **direkt nach** diesem Satz einfügen:

```
… and it is the reason why the ratings are called CAT-style throughout.
```

Danach folgt unverändert der Satz „The result of @kaufman2008a cited in the Introduction …“.

**Einzufügender Satz:**

```
The definition shown to the raters may in turn have aligned their implicit conceptions of creativity with the criteria it names: whether explicit definitions can be given without losing the theoretical neutrality of the CAT is unresolved [@cseh2019], ratings with and without the definition were not compared, and the present scores therefore estimate the creativity of actions as defined for the raters rather than as judged by domain experts without guidance [@baer2004; @kaufman2009].
```

---

## Schritt 4: BibTeX-Einträge (nur falls nach Schritt 1 nötig)

```bibtex
@article{baer2004,
  author  = {Baer, John and Kaufman, James C. and Gentile, Claudia A.},
  title   = {Extension of the Consensual Assessment Technique to Nonparallel Creative Products},
  journal = {Creativity Research Journal},
  year    = {2004},
  volume  = {16},
  number  = {1},
  pages   = {113--117},
  doi     = {10.1207/s15326934crj1601_11}
}

@article{baron1988,
  author  = {Baron, Jonathan and Hershey, John C.},
  title   = {Outcome Bias in Decision Evaluation},
  journal = {Journal of Personality and Social Psychology},
  year    = {1988},
  volume  = {54},
  number  = {4},
  pages   = {569--579},
  doi     = {10.1037/0022-3514.54.4.569}
}

@article{lefgren2015,
  author  = {Lefgren, Lars and Platt, Brennan and Price, Joseph},
  title   = {Sticking with What (Barely) Worked: A Test of Outcome Bias},
  journal = {Management Science},
  year    = {2015},
  volume  = {61},
  number  = {5},
  pages   = {1121--1136},
  doi     = {10.1287/mnsc.2014.1966}
}

@article{diedrich2015,
  author  = {Diedrich, Jennifer and Benedek, Mathias and Jauk, Emanuel and Neubauer, Aljoscha C.},
  title   = {Are Creative Ideas Novel and Useful?},
  journal = {Psychology of Aesthetics, Creativity, and the Arts},
  year    = {2015},
  volume  = {9},
  number  = {1},
  pages   = {35--40},
  doi     = {10.1037/a0038688}
}

@article{lloydcox2022,
  author  = {Lloyd-Cox, James and Pickering, Alan and Bhattacharya, Joydeep},
  title   = {Evaluating Creativity: How Idea Context and Rater Personality Affect Considerations of Novelty and Usefulness},
  journal = {Creativity Research Journal},
  year    = {2022},
  volume  = {34},
  number  = {4},
  pages   = {373--390},
  doi     = {10.1080/10400419.2022.2125721}
}

@article{long2014,
  author  = {Long, Haiying},
  title   = {More than Appropriateness and Novelty: Judges' Criteria of Assessing Creative Products in Science Tasks},
  journal = {Thinking Skills and Creativity},
  year    = {2014},
  volume  = {13},
  pages   = {183--194},
  doi     = {10.1016/j.tsc.2014.05.002}
}

@book{memmert2015,
  author    = {Memmert, Daniel},
  title     = {Teaching Tactical Creativity in Sport: Research and Practice},
  publisher = {Routledge},
  address   = {London},
  year      = {2015}
}
```

Hinweis zu `memmert2015`: Ohne DOI angelegt. Bei Netzzugang die DOI bzw. ISBN über Crossref oder den Verlag ergänzen; sonst so belassen und den Nutzer informieren.

---

## Schritt 5: Prüfung

1. Jeder im neuen Text verwendete Schlüssel kommt genau einmal als Eintrag in der Bib-Datei vor (bzw. in `new_references.bib`): `grep -c "{<schlüssel>," <bib-datei>` ergibt 1.
2. Der ersetzte Satz aus Schritt 2 kommt im Manuskript nicht mehr vor, der Satz aus Schritt 3 genau einmal.
3. Wenn möglich `quarto render manuscript.qmd` ausführen und prüfen, dass keine Warnung zu unaufgelösten Zitationen erscheint (z. B. „Citation … not found“). Scheitert das Rendern aus anderen Gründen (fehlende Notebooks o. Ä.), nur die Zitationsprüfung aus Punkt 1 melden.
4. Dem Nutzer kurz zurückmelden: welche Schlüssel neu angelegt wurden, welche durch vorhandene ersetzt wurden, ob „Beyond Outcome Bias“ gefunden und eingefügt wurde und ob die Bib-Datei direkt bearbeitet oder `new_references.bib` erzeugt wurde.
