# ElifBa Learning Module — Pedagogical Scope, Sources & Licensing

## 1. Module Overview & Scope

- **Module Name:** IslamFull / NoorLife ElifBa Learning Module
- **Target Audience:** Complete beginners learning Arabic letters and preparing to read the Holy Qur'an.
- **Curriculum Scope:** Foundational ElifBa and Qur'an-reading readiness (7 modules, 21 lessons, 35 gentle interactive practice items):
  1. Recognizing the 28 Arabic letters (including explicit clarification that `لا` is a Lam + Alif ligature, dot-based sibling comparisons, and core heavy / interdental / throat sound groups)
  2. Positional written shapes (isolated, initial, medial, final) and the 6 right-joining non-connecting-forward letters (`ا د ذ ر ز و`)
  3. Short vowels / Harakat (Fatha, Kasra, Damma) and simple 3-letter words
  4. Tanwin (Fathatan, Kasratan, Dammatan)
  5. Sukun / Cezm and Shaddah
  6. Natural Madd letters (`ا`, `و`, `ي`) and short-vs-long contrast pairs
  7. Word building and short Qur'anic reading readiness expressions
- **Explicit Pedagogical Boundary:** This module covers basic ElifBa and introductory reading readiness only. It does **not** claim to teach or certify intermediate/advanced tajwid rules (such as secondary madd categories, idgham/ikhfa variations, or full waqf rulings), and encourages learners to practice recitation alongside a qualified teacher.

## 2. Original Authorship & Copyright Compliance

- **Text & Exercises:** All Turkish, English, and Arabic lesson explanations, tips, sound clues, and practice items were authored originally for IslamFull. No copyrighted text, pages, or exercises were copied from external books or websites.
- **Visual Asset:** `assets/illustrations/elifba_hero.png` is an original decorative geometric illustration generated specifically for IslamFull with no third-party artwork or copied graphics. All Arabic letters, diacritics, and reading specimens are rendered natively via Unicode text in RTL directionality.

## 3. Pedagogical References Consulted (Verification Only)

The gradual teaching sequence and fundamental letter/vowel definitions were verified for accuracy against publicly accessible official resources of the Presidency of Religious Affairs of Türkiye (T.C. Diyanet İşleri Başkanlığı):

- **Diyanet Kur'an Portalı — Elif-Bâ:** https://kuran.diyanet.gov.tr/elifba
- **Diyanet Eğitim Hizmetleri Genel Müdürlüğü — Elif-Bâ Kur'an Öğreniyorum (PDF):** https://egitimhizmetleri.diyanet.gov.tr/Documents/ElifBa%20Kur%27an%20%C3%96%C4%9Freniyorum.pdf
- **Diyanet Dijital — Tecvidli Kur'an-ı Kerim Elif-Bâ'sı:** https://dijital.diyanet.gov.tr/Kitaplik/kuran-kursu-kitapligi/tecvidli-kuran-i-kerim-elif-basi?id=445

*(Consulted on 2026-12-29 solely to verify canonical 28-letter ordering, Lam-Alif note, vowel progression, and introductory pedagogical conventions; no text, layout, audio, or graphics were reproduced from these publications.)*

## 4. Audio Policy (v1 — Audio-Ready Architecture)

- No audio recordings or heavy media packages are bundled in v1.
- Unverified third-party recordings and synthetic TTS Arabic letter pronunciations are intentionally excluded to safeguard both copyright compliance and accurate makharij / pronunciation.
- Every `ElifbaLetter` and `ElifbaExampleItem` carries a deterministic `audioAssetKey`, paired with `ElifbaAudioService` (`UnavailableElifbaAudioService` by default), enabling verified, licensed studio recitations to be plugged in seamlessly in a future phase.

## 5. Local Progress Storage

- Completed lessons, last visited module/lesson, and practice completions are stored exclusively on-device using the existing `SecureStorageService` (`sec_key_elifba_progress_v1`).
- No backend, user account, or third-party analytics tracking is used. Learners can reset their local ElifBa progress at any time directly from the ElifBa hub screen.
