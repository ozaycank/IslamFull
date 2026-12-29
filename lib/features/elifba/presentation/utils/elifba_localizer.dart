import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/elifba_models.dart';

/// Maps ElifBa domain identifiers to fully localized TR/EN/AR strings from
/// [AppLocalizations]. Keeps all user-facing prose strictly in ARB files.
class ElifbaLocalizer {
  ElifbaLocalizer._();

  static String moduleTitle(ElifbaModuleId id, AppLocalizations l10n) {
    switch (id) {
      case ElifbaModuleId.letters:
        return l10n.elifbaModuleLettersTitle;
      case ElifbaModuleId.forms:
        return l10n.elifbaModuleFormsTitle;
      case ElifbaModuleId.harakat:
        return l10n.elifbaModuleHarakatTitle;
      case ElifbaModuleId.tanwin:
        return l10n.elifbaModuleTanwinTitle;
      case ElifbaModuleId.sukunShaddah:
        return l10n.elifbaModuleSukunShaddahTitle;
      case ElifbaModuleId.madd:
        return l10n.elifbaModuleMaddTitle;
      case ElifbaModuleId.reading:
        return l10n.elifbaModuleReadingTitle;
    }
  }

  static String moduleSubtitle(ElifbaModuleId id, AppLocalizations l10n) {
    switch (id) {
      case ElifbaModuleId.letters:
        return l10n.elifbaModuleLettersDesc;
      case ElifbaModuleId.forms:
        return l10n.elifbaModuleFormsDesc;
      case ElifbaModuleId.harakat:
        return l10n.elifbaModuleHarakatDesc;
      case ElifbaModuleId.tanwin:
        return l10n.elifbaModuleTanwinDesc;
      case ElifbaModuleId.sukunShaddah:
        return l10n.elifbaModuleSukunShaddahDesc;
      case ElifbaModuleId.madd:
        return l10n.elifbaModuleMaddDesc;
      case ElifbaModuleId.reading:
        return l10n.elifbaModuleReadingDesc;
    }
  }

  static String lessonTitle(String lessonId, AppLocalizations l10n) {
    switch (lessonId) {
      case 'letters_alphabet':
        return l10n.elifbaLessonAlphabetTitle;
      case 'letters_similar_groups':
        return l10n.elifbaLessonSimilarTitle;
      case 'letters_articulation':
        return l10n.elifbaLessonArticulationTitle;
      case 'forms_positions':
        return l10n.elifbaLessonPositionsTitle;
      case 'forms_non_connectors':
        return l10n.elifbaLessonNonConnectorsTitle;
      case 'forms_tricky_shapes':
        return l10n.elifbaLessonTrickyShapesTitle;
      case 'harakat_fatha':
        return l10n.elifbaLessonFathaTitle;
      case 'harakat_kasra':
        return l10n.elifbaLessonKasraTitle;
      case 'harakat_damma':
        return l10n.elifbaLessonDammaTitle;
      case 'harakat_syllables':
        return l10n.elifbaLessonHarakatSyllablesTitle;
      case 'tanwin_fathatan':
        return l10n.elifbaLessonFathatanTitle;
      case 'tanwin_kasratan':
        return l10n.elifbaLessonKasratanTitle;
      case 'tanwin_dammatan':
        return l10n.elifbaLessonDammatanTitle;
      case 'sukun_intro':
        return l10n.elifbaLessonSukunTitle;
      case 'shaddah_intro':
        return l10n.elifbaLessonShaddahTitle;
      case 'sukun_shaddah_combo':
        return l10n.elifbaLessonSukunShaddahComboTitle;
      case 'madd_alif':
        return l10n.elifbaLessonMaddAlifTitle;
      case 'madd_waw_ya':
        return l10n.elifbaLessonMaddWawYaTitle;
      case 'madd_contrast':
        return l10n.elifbaLessonMaddContrastTitle;
      case 'reading_word_building':
        return l10n.elifbaLessonWordBuildingTitle;
      case 'reading_short_phrases':
        return l10n.elifbaLessonShortPhrasesTitle;
      default:
        return l10n.elifbaTitle;
    }
  }

  static String lessonExplanation(String lessonId, AppLocalizations l10n) {
    switch (lessonId) {
      case 'letters_alphabet':
        return l10n.elifbaLessonAlphabetBody;
      case 'letters_similar_groups':
        return l10n.elifbaLessonSimilarBody;
      case 'letters_articulation':
        return l10n.elifbaLessonArticulationBody;
      case 'forms_positions':
        return l10n.elifbaLessonPositionsBody;
      case 'forms_non_connectors':
        return l10n.elifbaLessonNonConnectorsBody;
      case 'forms_tricky_shapes':
        return l10n.elifbaLessonTrickyShapesBody;
      case 'harakat_fatha':
        return l10n.elifbaLessonFathaBody;
      case 'harakat_kasra':
        return l10n.elifbaLessonKasraBody;
      case 'harakat_damma':
        return l10n.elifbaLessonDammaBody;
      case 'harakat_syllables':
        return l10n.elifbaLessonHarakatSyllablesBody;
      case 'tanwin_fathatan':
        return l10n.elifbaLessonFathatanBody;
      case 'tanwin_kasratan':
        return l10n.elifbaLessonKasratanBody;
      case 'tanwin_dammatan':
        return l10n.elifbaLessonDammatanBody;
      case 'sukun_intro':
        return l10n.elifbaLessonSukunBody;
      case 'shaddah_intro':
        return l10n.elifbaLessonShaddahBody;
      case 'sukun_shaddah_combo':
        return l10n.elifbaLessonSukunShaddahComboBody;
      case 'madd_alif':
        return l10n.elifbaLessonMaddAlifBody;
      case 'madd_waw_ya':
        return l10n.elifbaLessonMaddWawYaBody;
      case 'madd_contrast':
        return l10n.elifbaLessonMaddContrastBody;
      case 'reading_word_building':
        return l10n.elifbaLessonWordBuildingBody;
      case 'reading_short_phrases':
        return l10n.elifbaLessonShortPhrasesBody;
      default:
        return l10n.elifbaHubSubtitle;
    }
  }

  static String lessonTip(String lessonId, AppLocalizations l10n) {
    switch (lessonId) {
      case 'letters_alphabet':
        return l10n.elifbaLessonAlphabetTip;
      case 'letters_similar_groups':
        return l10n.elifbaLessonSimilarTip;
      case 'letters_articulation':
        return l10n.elifbaLessonArticulationTip;
      case 'forms_positions':
        return l10n.elifbaLessonPositionsTip;
      case 'forms_non_connectors':
        return l10n.elifbaLessonNonConnectorsTip;
      case 'forms_tricky_shapes':
        return l10n.elifbaLessonTrickyShapesTip;
      case 'harakat_fatha':
        return l10n.elifbaLessonFathaTip;
      case 'harakat_kasra':
        return l10n.elifbaLessonKasraTip;
      case 'harakat_damma':
        return l10n.elifbaLessonDammaTip;
      case 'harakat_syllables':
        return l10n.elifbaLessonHarakatSyllablesTip;
      case 'tanwin_fathatan':
        return l10n.elifbaLessonFathatanTip;
      case 'tanwin_kasratan':
        return l10n.elifbaLessonKasratanTip;
      case 'tanwin_dammatan':
        return l10n.elifbaLessonDammatanTip;
      case 'sukun_intro':
        return l10n.elifbaLessonSukunTip;
      case 'shaddah_intro':
        return l10n.elifbaLessonShaddahTip;
      case 'sukun_shaddah_combo':
        return l10n.elifbaLessonSukunShaddahComboTip;
      case 'madd_alif':
        return l10n.elifbaLessonMaddAlifTip;
      case 'madd_waw_ya':
        return l10n.elifbaLessonMaddWawYaTip;
      case 'madd_contrast':
        return l10n.elifbaLessonMaddContrastTip;
      case 'reading_word_building':
        return l10n.elifbaLessonWordBuildingTip;
      case 'reading_short_phrases':
        return l10n.elifbaLessonShortPhrasesTip;
      default:
        return l10n.elifbaScopeNoteBody;
    }
  }

  static String letterName(ElifbaLetterId id, AppLocalizations l10n) {
    switch (id) {
      case ElifbaLetterId.alif:
        return l10n.elifbaLetterAlif;
      case ElifbaLetterId.ba:
        return l10n.elifbaLetterBa;
      case ElifbaLetterId.ta:
        return l10n.elifbaLetterTa;
      case ElifbaLetterId.tha:
        return l10n.elifbaLetterTha;
      case ElifbaLetterId.jim:
        return l10n.elifbaLetterJim;
      case ElifbaLetterId.ha:
        return l10n.elifbaLetterHa;
      case ElifbaLetterId.kha:
        return l10n.elifbaLetterKha;
      case ElifbaLetterId.dal:
        return l10n.elifbaLetterDal;
      case ElifbaLetterId.dhal:
        return l10n.elifbaLetterDhal;
      case ElifbaLetterId.ra:
        return l10n.elifbaLetterRa;
      case ElifbaLetterId.zay:
        return l10n.elifbaLetterZay;
      case ElifbaLetterId.sin:
        return l10n.elifbaLetterSin;
      case ElifbaLetterId.shin:
        return l10n.elifbaLetterShin;
      case ElifbaLetterId.sad:
        return l10n.elifbaLetterSad;
      case ElifbaLetterId.dad:
        return l10n.elifbaLetterDad;
      case ElifbaLetterId.tta:
        return l10n.elifbaLetterTta;
      case ElifbaLetterId.zza:
        return l10n.elifbaLetterZza;
      case ElifbaLetterId.ayn:
        return l10n.elifbaLetterAyn;
      case ElifbaLetterId.ghayn:
        return l10n.elifbaLetterGhayn;
      case ElifbaLetterId.fa:
        return l10n.elifbaLetterFa;
      case ElifbaLetterId.qaf:
        return l10n.elifbaLetterQaf;
      case ElifbaLetterId.kaf:
        return l10n.elifbaLetterKaf;
      case ElifbaLetterId.lam:
        return l10n.elifbaLetterLam;
      case ElifbaLetterId.mim:
        return l10n.elifbaLetterMim;
      case ElifbaLetterId.nun:
        return l10n.elifbaLetterNun;
      case ElifbaLetterId.hah:
        return l10n.elifbaLetterHah;
      case ElifbaLetterId.waw:
        return l10n.elifbaLetterWaw;
      case ElifbaLetterId.ya:
        return l10n.elifbaLetterYa;
    }
  }

  static String letterSoundClue(ElifbaLetterId id, AppLocalizations l10n) {
    switch (id) {
      case ElifbaLetterId.alif:
        return l10n.elifbaSoundAlif;
      case ElifbaLetterId.ba:
        return l10n.elifbaSoundBa;
      case ElifbaLetterId.ta:
        return l10n.elifbaSoundTa;
      case ElifbaLetterId.tha:
        return l10n.elifbaSoundTha;
      case ElifbaLetterId.jim:
        return l10n.elifbaSoundJim;
      case ElifbaLetterId.ha:
        return l10n.elifbaSoundHa;
      case ElifbaLetterId.kha:
        return l10n.elifbaSoundKha;
      case ElifbaLetterId.dal:
        return l10n.elifbaSoundDal;
      case ElifbaLetterId.dhal:
        return l10n.elifbaSoundDhal;
      case ElifbaLetterId.ra:
        return l10n.elifbaSoundRa;
      case ElifbaLetterId.zay:
        return l10n.elifbaSoundZay;
      case ElifbaLetterId.sin:
        return l10n.elifbaSoundSin;
      case ElifbaLetterId.shin:
        return l10n.elifbaSoundShin;
      case ElifbaLetterId.sad:
        return l10n.elifbaSoundSad;
      case ElifbaLetterId.dad:
        return l10n.elifbaSoundDad;
      case ElifbaLetterId.tta:
        return l10n.elifbaSoundTta;
      case ElifbaLetterId.zza:
        return l10n.elifbaSoundZza;
      case ElifbaLetterId.ayn:
        return l10n.elifbaSoundAyn;
      case ElifbaLetterId.ghayn:
        return l10n.elifbaSoundGhayn;
      case ElifbaLetterId.fa:
        return l10n.elifbaSoundFa;
      case ElifbaLetterId.qaf:
        return l10n.elifbaSoundQaf;
      case ElifbaLetterId.kaf:
        return l10n.elifbaSoundKaf;
      case ElifbaLetterId.lam:
        return l10n.elifbaSoundLam;
      case ElifbaLetterId.mim:
        return l10n.elifbaSoundMim;
      case ElifbaLetterId.nun:
        return l10n.elifbaSoundNun;
      case ElifbaLetterId.hah:
        return l10n.elifbaSoundHah;
      case ElifbaLetterId.waw:
        return l10n.elifbaSoundWaw;
      case ElifbaLetterId.ya:
        return l10n.elifbaSoundYa;
    }
  }

  static String comparisonGroupTitle(String groupId, AppLocalizations l10n) {
    switch (groupId) {
      case 'group_ba_ta_tha':
        return l10n.elifbaGroupBaTaTha;
      case 'group_jim_ha_kha':
        return l10n.elifbaGroupJimHaKha;
      case 'group_dal_dhal':
        return l10n.elifbaGroupDalDhal;
      case 'group_ra_zay':
        return l10n.elifbaGroupRaZay;
      case 'group_sin_shin':
        return l10n.elifbaGroupSinShin;
      case 'group_sad_dad':
        return l10n.elifbaGroupSadDad;
      case 'group_tta_zza':
        return l10n.elifbaGroupTtaZza;
      case 'group_ayn_ghayn':
        return l10n.elifbaGroupAynGhayn;
      case 'group_fa_qaf':
        return l10n.elifbaGroupFaQaf;
      case 'articulation_heavy':
        return l10n.elifbaArticulationHeavyTitle;
      case 'articulation_interdental':
        return l10n.elifbaArticulationInterdentalTitle;
      case 'articulation_throat':
        return l10n.elifbaArticulationThroatTitle;
      default:
        return '';
    }
  }

  static String comparisonGroupDesc(String groupId, AppLocalizations l10n) {
    switch (groupId) {
      case 'group_ba_ta_tha':
        return l10n.elifbaGroupBaTaThaDesc;
      case 'group_jim_ha_kha':
        return l10n.elifbaGroupJimHaKhaDesc;
      case 'group_dal_dhal':
        return l10n.elifbaGroupDalDhalDesc;
      case 'group_ra_zay':
        return l10n.elifbaGroupRaZayDesc;
      case 'group_sin_shin':
        return l10n.elifbaGroupSinShinDesc;
      case 'group_sad_dad':
        return l10n.elifbaGroupSadDadDesc;
      case 'group_tta_zza':
        return l10n.elifbaGroupTtaZzaDesc;
      case 'group_ayn_ghayn':
        return l10n.elifbaGroupAynGhaynDesc;
      case 'group_fa_qaf':
        return l10n.elifbaGroupFaQafDesc;
      case 'articulation_heavy':
        return l10n.elifbaArticulationHeavyDesc;
      case 'articulation_interdental':
        return l10n.elifbaArticulationInterdentalDesc;
      case 'articulation_throat':
        return l10n.elifbaArticulationThroatDesc;
      default:
        return '';
    }
  }

  static String positionLabel(
    ElifbaLetterPosition pos,
    AppLocalizations l10n,
  ) {
    switch (pos) {
      case ElifbaLetterPosition.initial:
        return l10n.elifbaFormInitial;
      case ElifbaLetterPosition.medial:
        return l10n.elifbaFormMedial;
      case ElifbaLetterPosition.finalForm:
        return l10n.elifbaFormFinal;
    }
  }

  static String practicePrompt(
    ElifbaPracticeQuestion question,
    AppLocalizations l10n,
  ) {
    switch (question.promptKind) {
      case ElifbaPracticePromptKind.identifyLetterByName:
        return l10n.elifbaPracticePromptByName(
          letterName(question.targetLetterId!, l10n),
        );
      case ElifbaPracticePromptKind.identifyLetterBySound:
        return l10n.elifbaPracticePromptBySound(
          letterSoundClue(question.targetLetterId!, l10n),
        );
      case ElifbaPracticePromptKind.identifyLetterFromForm:
        return l10n.elifbaPracticePromptFromForm(
          positionLabel(question.targetPosition!, l10n),
        );
      case ElifbaPracticePromptKind.identifyNonConnector:
        return l10n.elifbaPracticePromptNonConnector;
      case ElifbaPracticePromptKind.readVoweledArabic:
        return l10n.elifbaPracticePromptReadArabic;
      case ElifbaPracticePromptKind.identifyMarkInArabic:
        return l10n.elifbaPracticePromptIdentifyMark;
      case ElifbaPracticePromptKind.buildWordFromParts:
        return l10n.elifbaPracticePromptBuildWord;
    }
  }

  static String? exampleReadingGuide(
    ElifbaExampleItem item,
    AppLocalizations l10n,
  ) {
    final lang = l10n.localeName;
    if (lang.startsWith('ar')) {
      return null;
    }
    if (lang.startsWith('tr')) {
      return item.readingTr;
    }
    return item.readingEn;
  }

  static String? contrastReadingGuide(
    ElifbaExampleItem item,
    AppLocalizations l10n,
  ) {
    final lang = l10n.localeName;
    if (lang.startsWith('ar')) {
      return null;
    }
    if (lang.startsWith('tr')) {
      return item.contrastReadingTr;
    }
    return item.contrastReadingEn;
  }

  static String markOptionLabel(String labelKey, AppLocalizations l10n) {
    switch (labelKey) {
      case 'fatha':
        return l10n.elifbaMarkFatha;
      case 'kasra':
        return l10n.elifbaMarkKasra;
      case 'damma':
        return l10n.elifbaMarkDamma;
      case 'fathatan':
        return l10n.elifbaMarkFathatan;
      case 'kasratan':
        return l10n.elifbaMarkKasratan;
      case 'dammatan':
        return l10n.elifbaMarkDammatan;
      case 'sukun':
        return l10n.elifbaMarkSukun;
      case 'shaddah':
        return l10n.elifbaMarkShaddah;
      case 'maddAlif':
        return l10n.elifbaMarkMaddAlif;
      case 'maddWaw':
        return l10n.elifbaMarkMaddWaw;
      case 'maddYa':
        return l10n.elifbaMarkMaddYa;
      default:
        return labelKey;
    }
  }

  static String optionSubtitle(
    ElifbaPracticeOption option,
    AppLocalizations l10n,
  ) {
    final lang = l10n.localeName;
    if (option.labelKey != null) {
      final mark = markOptionLabel(option.labelKey!, l10n);
      if (!lang.startsWith('ar')) {
        final reading = lang.startsWith('tr') ? option.readingTr : option.readingEn;
        if (reading != null && reading.isNotEmpty) {
          return '$reading ($mark)';
        }
      }
      return mark;
    }
    if (option.letterId != null) {
      return letterName(option.letterId!, l10n);
    }
    if (lang.startsWith('ar')) {
      return '';
    }
    if (lang.startsWith('tr')) {
      return option.readingTr ?? '';
    }
    return option.readingEn ?? '';
  }
}
