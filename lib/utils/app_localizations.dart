import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'app_title': 'First Aid',
      'sub_title': 'Your Emergency Guide',
      'find_hospital': 'Find Nearest Hospital',
      'locate_hospital': 'Locate emergency centers near you',
      'emergency_topics': 'Emergency Topics',
      'view_all': 'View All',
      'shop_title': 'First Aid Shop',
      'cpr': 'CPR',
      'bleeding': 'Bleeding',
      'burns': 'Burns',
      'choking': 'Choking',
      'poisons': 'Poisons',
      'fractures': 'Fractures',
      'stroke': 'Stroke',
      'heart_attack': 'Heart Attack',
      'snake_bite': 'Snake Bite',
      'seizures': 'Seizures',
      'electric_shock': 'Electric Shock',
      'heat_stroke': 'Heat Stroke',
      'hypothermia': 'Hypothermia',
      'drowning': 'Drowning',
      'allergic_reaction': 'Allergic Reaction',
      'steps_to_follow': 'Steps to Follow',
      'search_hint': 'Search anything...',
      'no_topics_found': 'No topics found',
      'welcome_back': 'Welcome Back!',
      'home': 'Home',
      'more_topics': 'More Topics',
      'saved': 'Saved',
      'account': 'Account',
      'saved_topics': 'Saved Topics',
      'no_saved_topics': 'No saved topics yet',
      'save_favorite_topics':
          'Save your favorite first aid topics to access them later',
      'error_loading_saved': 'Error loading saved topics',
      'removed_from_saved': 'removed from saved',
      'undo': 'Undo',
      'remove_topic': 'Remove topic?',
      'confirm_remove': 'Are you sure you want to remove',
      'from_saved': 'from saved topics?',
      'cancel': 'Cancel',
      'delete': 'Delete',
      'first_aid_guide': 'First Aid Guide',
      'account_created': 'Account created successfully!',
      'logged_in': 'Logged in successfully!',
      'added_to_saved': 'Added to saved topics',
      'search': 'Search',
      'safety_guide_message':
          'Your safety guide is always here when you need it.',
      'ai_assistant': 'AI Assistant',
      'type_your_message': 'Type your message...',
    },
    'ml': {
      'app_title': 'അടിയന്തര ചികിത്സ',
      'sub_title': 'നിങ്ങളുടെ അടിയന്തര സഹായി',
      'find_hospital': 'അടുത്തുള്ള ആശുപത്രി കണ്ടെത്തുക',
      'locate_hospital': 'അടിയന്തര സേവന കേന്ദ്രങ്ങൾ കണ്ടെത്തുക',
      'emergency_topics': 'അടിയന്തര വിഷയങ്ങൾ',
      'view_all': 'എല്ലാം കാണുക',
      'shop_title': 'ഫസ്റ്റ് എയ്ഡ് ഷോപ്പ്',
      'cpr': 'സിപിആർ',
      'bleeding': 'രക്തസ്രാവം',
      'burns': 'പൊള്ളൽ',
      'choking': 'തൊണ്ടയിൽ കുടുങ്ങുക',
      'poisons': 'വിഷം',
      'fractures': 'എല്ല് പൊട്ടൽ',
      'stroke': 'പക്ഷാഘാതം',
      'heart_attack': 'ഹൃദയാഘാതം',
      'snake_bite': 'പാമ്പ് കടി',
      'seizures': 'അപസ്മാരം',
      'electric_shock': 'വൈദ്യുതാഘാതം',
      'heat_stroke': 'സൂര്യാഘാതം',
      'hypothermia': 'ശരീരതാപം കുറയൽ',
      'drowning': 'മുങ്ങിമരണം',
      'allergic_reaction': 'അലർജി',
      'steps_to_follow': 'പിന്തുടരേണ്ട ഘട്ടങ്ങൾ',
      'search_hint': 'തിരയുക...',
      'no_topics_found': 'വിഷയങ്ങളൊന്നും കണ്ടെത്തിയില്ല',
      'welcome_back': 'സ്വാഗതം!',
      'home': 'ഹോം',
      'more_topics': 'കൂടുതൽ വിഷയങ്ങൾ',
      'saved': 'സംരക്ഷിതം',
      'account': 'അക്കൗണ്ട്',
      'saved_topics': 'സംരക്ഷിത വിഷയങ്ങൾ',
      'no_saved_topics': 'ഇതുവരെ സംരക്ഷിത വിഷയങ്ങൾ ഇല്ല',
      'save_favorite_topics':
          'നിങ്ങളുടെ പ്രിയപ്പെട്ട ഫസ്റ്റ് എയ്ഡ് വിഷയങ്ങൾ സംരക്ഷിക്കുക',
      'error_loading_saved': 'സംരക്ഷിത വിഷയങ്ങൾ ലോഡ് ചെയ്യാൻ പിശക്',
      'removed_from_saved': 'സംരക്ഷിത വിഷയങ്ങളിൽ നിന്ന് നീക്കം ചെയ്തു',
      'undo': 'പിന്നോട്ടുപോകുക',
      'remove_topic': 'വിഷയം നീക്കം ചെയ്യണോ?',
      'confirm_remove': 'നിങ്ങൾ ഖാത്തെ നീക്കം ചെയ്യണമെന്ന് സ്ഥിരീകരിക്കുന്നോ',
      'from_saved': 'സംരക്ഷിത വിഷയങ്ങളിൽ നിന്ന്?',
      'cancel': 'റദ്ദാക്കുക',
      'delete': 'ഇല്ലാതാക്കുക',
      'first_aid_guide': 'ഫസ്റ്റ് എയ്ഡ് ഗൈഡ്',
      'account_created': 'അക്കൗണ്ട് വിജയകരമായി സൃഷ്ടിക്കപ്പെട്ടു!',
      'logged_in': 'വിജയകരമായി പ്രവേശിച്ചു!',
      'added_to_saved': 'സംരക്ഷിത വിഷയങ്ങളിലേക്ക് ചേർത്തു',
      'search': 'തിരയുക',
      'safety_guide_message': 'നിങ്ങളുടെ സുരക്ഷാ സഹായി എപ്പോഴും ഇവിടെയുണ്ട്.',
      'ai_assistant': 'എ.ഐ. സഹായി',
      'type_your_message': 'നിങ്ങളുടെ സന്ദേശം ടൈപ്പ് ചെയ്യുക...',
    },
    'hi': {
      'app_title': 'प्राथमिक चिकित्सा',
      'sub_title': 'आपकी आपातकालीन गाइड',
      'find_hospital': 'निकटतम अस्पताल खोजें',
      'locate_hospital': 'अपने पास के आपातकालीन केंद्र खोजें',
      'emergency_topics': 'आपातकालीन विषय',
      'view_all': 'सभी देखें',
      'shop_title': 'प्राथमिक चिकित्सा दुकान',
      'cpr': 'सीपीआर',
      'bleeding': 'खून बहना',
      'burns': 'जलना',
      'choking': 'दम घुट्ना',
      'poisons': 'ज़हर',
      'fractures': 'हड्डी टूटना',
      'stroke': 'आघात',
      'heart_attack': 'दिल का दौरा',
      'snake_bite': 'सांप का काटना',
      'seizures': 'दौरा',
      'electric_shock': 'बिजली का झटका',
      'heat_stroke': 'लू लगना',
      'hypothermia': 'हाइपोथर्मिया',
      'drowning': 'डूबना',
      'allergic_reaction': 'एलर्जी',
      'steps_to_follow': 'पालन करने के चरण',
      'search_hint': 'खोजें...',
      'no_topics_found': 'कोई विषय नहीं मिला',
      'welcome_back': 'वापसी पर स्वागत है!',
      'home': 'होम',
      'more_topics': 'अधिक विषय',
      'saved': 'सहेजा गया',
      'account': 'खाता',
      'saved_topics': 'सहेजे गए विषय',
      'no_saved_topics': 'अभी तक कोई सहेजा गया विषय नहीं',
      'save_favorite_topics': 'अपने पसंदीदा प्राथमिक चिकित्सा विषयों को सहेजें',
      'error_loading_saved': 'सहेजे गए विषयों को लोड करने में त्रुटि',
      'removed_from_saved': 'सहेजे गए विषयों से हटाया गया',
      'undo': 'पूर्ववत करें',
      'remove_topic': 'विषय हटाएंगे?',
      'confirm_remove': 'क्या आप नीचे दिए गए को हटाना सुनिश्चित हैं',
      'from_saved': 'सहेजे गए विषयों से?',
      'cancel': 'रद्द करें',
      'delete': 'हटाएं',
      'first_aid_guide': 'प्राथमिक चिकित्सा गाइड',
      'account_created': 'खाता सफलतापूर्वक बनाया गया!',
      'logged_in': 'सफलतापूर्वक लॉगिन किया गया!',
      'added_to_saved': 'सहेजे गए विषयों में जोड़ा गया',
      'search': 'खोजें',
      'safety_guide_message': 'आपकी सुरक्षा गाइड हमेशा आपके पास है।',
      'ai_assistant': 'ए.आई. सहायक',
      'type_your_message': 'अपना संदेश टाइप करें...',
    }
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'ml', 'hi'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
