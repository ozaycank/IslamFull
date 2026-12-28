# Religious Days Calendar Source Metadata

- **Calendar Authority:** T.C. Diyanet İşleri Başkanlığı — Vakit Hesaplama Şube Müdürlüğü
- **Country Scope:** Türkiye (`TR`)
- **Coverage Range:** `2027-01-01` – `2028-12-31` (`28` verified events: `14` in `2027`, `14` in `2028`)
- **Verification Date:** `2026-12-28`
- **Official Source URLs:**
  - 2027 Dinî Günler Listesi: https://vakithesaplama.diyanet.gov.tr/icerik.php?icerik=154
  - 2028 Dinî Günler Listesi: https://vakithesaplama.diyanet.gov.tr/icerik.php?icerik=185

## Regional Calendar Notice

These dates follow the official **Türkiye (Diyanet İşleri Başkanlığı)** religious calendar. Because moon-sighting criteria and official Hijri calendars can differ by country or jurisdiction, these dates are presented explicitly as the Türkiye Diyanet calendar rather than universal dates for all regions.

## Representation & Data Rules

- Every event date was transcribed directly from the official Diyanet 2027 and 2028 tables and cross-checked against Gregorian weekdays; no dates were computed with Hijri calculation libraries or shifted manually.
- Unnamed Hijri month-start placeholder rows (`..........` / empty event cells) in the Diyanet tables are omitted.
- **Eid holidays (`bayram`):** Multi-day holidays are represented as a single event with `startDate` and `endDate` (`3` days for Ramazan Bayramı, `4` days for Kurban Bayramı).
- **Arefe days (`religious_day`):** Represented separately from Eid holidays (`ramazanBayramiArefesi` and `kurbanBayramiArefesi`).
- **Kandil & Blessed Nights (`kandil`, `isNightEvent: true`):**
  - In the official 2027 table, Diyanet publishes a single date per night (`startDate == endDate`).
  - In the official 2028 table, Diyanet publishes dual-date night spans (e.g., `11/12 Ocak 2028`, `SALI/ÇARŞAMBA`). Both dates are preserved via `startDate` and `endDate` so the UI displays the exact `11/12` notation alongside the evening the night begins (`startDate`).
- **No fabricated future dates:** Events outside `2027-01-01` – `2028-12-31` are not estimated or extrapolated.

## Maintenance & Update Procedure

1. Before `2028-12-31`, verify the next official yearly lists published on https://vakithesaplama.diyanet.gov.tr/ (e.g., 2029 and 2030 lists).
2. Append verified events chronologically in `assets/data/religious_days/religious_days.json`, update `coverageEnd` and `sourceUrls`, and record the new verification date in this file.
3. Run the religious days dataset integrity and resolver unit tests (`test/features/religious_days/`) before releasing the update.
