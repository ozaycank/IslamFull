# English Translation Source Metadata

- **Translation Name (EN):** English Translation - Rowwad Translation Center
- **Translation Name (TR):** İngilizce Tercüme - Rowad Tercüme Merkezi
- **Language:** English (`en`)
- **Translation Key:** `english_rwwad`
- **Version:** `V1.0.22`
- **Source Last Updated:** `2026-12-09` (`15:13:22` / `12:13:22 UTC`, Unix timestamp `1796818402`)
- **Translators / Preparing Team:** Rowwad Translation Center Team (Rowad Tercüme Merkezi Ekibi), in cooperation with Rabwah Dawah Association, Islamic Content Service Association in Languages, and `IslamHouse.com`
- **Publishing Platform:** QuranEnc.com (Encyclopedia of the Noble Quran / Kur'an-ı Kerim Ansiklopedisi)
- **Official Source URL (EN):** https://quranenc.com/en/browse/english_rwwad
- **Official Source URL (TR):** https://quranenc.com/tr/browse/english_rwwad
- **Official Republishing Policy Reference:** https://github.com/IslamHouse-API/multilingual-quran-hadith-islamic-content-database-api-hub

## Acquisition Method & Integrity Hashes

- **Acquisition Date:** `2026-12-28`
- **Primary Source File:** `https://quranenc.com/downloads/sqlite/english_rwwad.sqlite`
  - **SHA-256:** `40cbefe5caf3fc83724049710d0cbbb23f71fc88298fe557f62779594a84c4bc`
- **Cross-Verification File:** `https://quranenc.com/downloads/csv/english_rwwad_v1.0.22-csv.1.csv`
  - **SHA-256:** `cff28652481cd94f636083b4e6bd8a60baafed6a687ae9bb9d449494f7426f86`
  - **Comparison Result:** `0` differences across all `6,236` verses between the official SQLite and CSV releases, and `5/5` spot-checked verses (`1:1`, `2:255`, `10:55`, `31:14`, `103:2`) matched live `https://quranenc.com/api/v1/translation/aya/english_rwwad/{sura}/{aya}` responses verbatim.
- **Bundled JSON Output:** `assets/data/quran/translations/en/translation.json`
  - **Size:** `1,267,204` bytes
  - **SHA-256:** `ef6f265401af5f1c66134e12b05db71dc72922581f990103617f77c6382c83e9`

## License & Republishing Terms

Distributed under the official **QuranEnc.com / IslamHouse** republishing policy, which explicitly permits downloading, republishing, offline storage, use in commercial and non-commercial apps, and file-format conversion without prior written permission provided all of the following conditions are met:

1. **No modification, addition, or deletion** of the translation text.
2. **Clear attribution** to the publisher (`Rowwad Translation Center`) and source (`QuranEnc.com`).
3. **Visible version number** (`V1.0.22`) wherever the translation is republished.
4. **Feedback reporting:** Notify `QuranEnc.com` (`info@quranenc.com` or `POST https://quranenc.com/api/v1/translations/note`) of any scholarly or linguistic note on the translation.
5. **Updates:** Update the bundled copy when a newer version is published on `QuranEnc.com`.
6. **No inappropriate advertisements** alongside Quran translations.

- **Store / Institutional Written Confirmation Contact:** `admin@islamhouse.com` (per the official IslamHouse / QuranEnc policy, written confirmation can be requested if an app store or institution requires formal documentation).
- **Legal Note:** Before commercial or paid-tier store release, confirm compliance with the publisher's `Sales and Pricing` clause and store review requirements.

## JSON Conversion Notes

- Extracted `(sura, aya, translation)` rows from the official `english_rwwad.sqlite` `translations` table ordered by `(sura ASC, aya ASC)` and serialized them directly as UTF-8 JSON (`{"quran": [{"chapter": int, "verse": int, "text": str}]}`) to match `QuranTranslationLocalDataSource` and `QuranTranslationModel`.
- **Zero textual edits were made:** All `6,236` verse strings match the official `english_rwwad` `V1.0.22` text verbatim, including the original inline footnote markers (`[1]`, `[2]`, etc.) present on `2,217` verses in the source edition.
- Replaced the earlier Pickthall-attributed JSON (`fawazahmed0/quran-api` ← `tanzil.net`, which had non-commercial upstream terms, wrong repository metadata, missing trailing punctuation, and typos such as `31:14` `"partners"` and `103:2` missing `"in"`).

## Data Integrity Verification Results

- **Surah count:** `114` (`1` through `114`, complete and ordered)
- **Total verse count:** `6,236`
- **Alignment with `assets/data/quran/quran.json` and `assets/data/quran/translations/tr/translation.json`:** Exact 1-to-1 ordered `(chapter, verse)` match (`0` missing, `0` extra, `0` duplicate, `0` reordered)
- **Empty / null / whitespace-only entries:** `0`
- **Encoding & sanitization audit:** Valid UTF-8; `0` HTML tags, `0` backslash escapes, `0` control characters, `0` embedded newlines, `0` leading/trailing whitespace artifacts, `0` replacement characters (`U+FFFD`)