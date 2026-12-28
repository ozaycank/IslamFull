# Turkish Translation Source Metadata

- **Translation Name (TR):** Türkçe Tercüme - Rowad Tercüme Merkezi
- **Translation Name (EN):** Turkish Translation - Rowwad Translation Center
- **Language:** Turkish (`tr`)
- **Translation Key:** `turkish_rwwad`
- **Version:** `V1.0.4`
- **Source Last Updated:** `2025-09-28` (`17:50:52`, Unix timestamp `1759071052`)
- **Translators / Preparing Team:** Rowad Tercüme Merkezi Ekibi (Rowwad Translation Center Team), in cooperation with Rabwah Dawah Association (Rabwa Davet Derneği), Islamic Content Service Association in Languages (İslami İçerik Hizmet Derneği), and `IslamHouse.com`
- **Publishing Platform:** QuranEnc.com (Kur'an-ı Kerim Ansiklopedisi / Encyclopedia of the Noble Quran)
- **Official Source URL (TR):** https://quranenc.com/tr/browse/turkish_rwwad
- **Official Source URL (EN):** https://quranenc.com/en/browse/turkish_rwwad
- **Official Republishing Policy Reference:** https://github.com/IslamHouse-API/multilingual-quran-hadith-islamic-content-database-api-hub
- **Diyanet Approval Status:** This translation is **not** a Diyanet İşleri Başkanlığı publication and does **not** carry an institutional Diyanet approval certificate. It is an independent Turkish translation prepared by Rowwad Translation Center and published under open republishing terms on QuranEnc.com.

## Acquisition Method & Integrity Hashes

- **Acquisition Date:** `2026-12-28`
- **Primary Source File:** `https://quranenc.com/downloads/sqlite/turkish_rwwad.sqlite`
  - **SHA-256:** `577ab9743a9cfae3235bc2393ed85cf3133c39c29bb32d16c7dc733a4d68d89e`
- **Cross-Verification File:** `https://quranenc.com/downloads/csv/turkish_rwwad_v1.0.4-csv.1.csv`
  - **SHA-256:** `bacef45dea37e88b0f99ef192f6419bc19f04cd243eead143cf7e0f7bcb624cf`
  - **Comparison Result:** `0` differences across all `6,236` verses between the official SQLite and CSV releases, and `5/5` spot-checked verses (`1:1`, `2:255`, `10:55`, `103:3`, `114:6`) matched live `https://quranenc.com/api/v1/translation/aya/turkish_rwwad/{sura}/{aya}` responses verbatim.
- **Bundled JSON Output:** `assets/data/quran/translations/tr/translation.json`
  - **SHA-256:** `f8acfb12646159a420188a5104aa7938119b6d45732fe9a7f58be8affb3568b4`

## License & Republishing Terms

Distributed under the official **QuranEnc.com / IslamHouse** republishing policy, which explicitly permits downloading, republishing, offline storage, use in commercial and non-commercial apps, and file-format conversion without prior written permission provided all of the following conditions are met:

1. **No modification, addition, or deletion** of the translation text.
2. **Clear attribution** to the publisher (`Rowwad Translation Center` / `Rowad Tercüme Merkezi`) and source (`QuranEnc.com`).
3. **Visible version number** (`V1.0.4`) wherever the translation is republished.
4. **Feedback reporting:** Notify `QuranEnc.com` (`info@quranenc.com` or `POST https://quranenc.com/api/v1/translations/note`) of any scholarly or linguistic note on the translation.
5. **Updates:** Update the bundled copy when a newer version is published on `QuranEnc.com`.
6. **No inappropriate advertisements** alongside Quran translations.

- **Store / Institutional Written Confirmation Contact:** `admin@islamhouse.com` (per the official IslamHouse / QuranEnc policy, written confirmation can be requested if an app store or institution requires formal documentation).
- **Legal Note:** Before commercial or paid-tier store release, confirm compliance with the publisher's `Sales and Pricing` clause and store review requirements.

## JSON Conversion Notes

- Extracted `(sura, aya, translation)` rows from the official `turkish_rwwad.sqlite` `translations` table ordered by `(sura ASC, aya ASC)` and serialized them directly as UTF-8 JSON (`{"quran": [{"chapter": int, "verse": int, "text": str}]}`) to match `QuranTranslationLocalDataSource` and `QuranTranslationModel`.
- **Zero textual edits were made:** All `6,236` verse strings match the official `turkish_rwwad` `V1.0.4` text verbatim, including the `[1]` footnote marker present on the `29` Hurûf-u Mukattaa opening verses (`2:1`, `3:1`, `7:1`, `10:1`, `11:1`, `12:1`, `13:1`, `14:1`, `15:1`, `19:1`, `20:1`, `26:1`, `27:1`, `28:1`, `29:1`, `30:1`, `31:1`, `32:1`, `36:1`, `38:1`, `40:1`, `41:1`, `42:2`, `43:1`, `44:1`, `45:1`, `46:1`, `50:1`, `68:1`) and the source line break in `43:14`.

## Data Integrity Verification Results

- **Surah count:** `114` (`1` through `114`, complete and ordered)
- **Total verse count:** `6,236`
- **Alignment with `assets/data/quran/quran.json`:** Exact 1-to-1 ordered `(chapter, verse)` match (`0` missing, `0` extra, `0` duplicate, `0` reordered)
- **Empty / null / whitespace-only entries:** `0`
- **Encoding & sanitization audit:** Valid UTF-8 with full Turkish character preservation; `0` HTML tags, `0` backslash escapes, `0` control characters, `0` leading/trailing whitespace artifacts
