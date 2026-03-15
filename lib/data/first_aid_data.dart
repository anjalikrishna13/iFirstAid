import 'package:flutter/material.dart';

class FirstAidTopic {
  final String title;
  final String description;
  final List<String> steps;
  final String imageUrl; // URL or Asset Path

  const FirstAidTopic({
    required this.title,
    required this.description,
    required this.steps,
    this.imageUrl = "https://placehold.co/600x400/png",
  });
}

class Product {
  final String name;
  final String price;
  final String imageUrl;
  final String shopUrl;

  const Product({
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.shopUrl,
  });
}

const List<Product> products = [
  Product(
    name: "Standard First Aid Kit",
    price: "\$25.99",
    imageUrl: "https://placehold.co/150x150/png?text=Kit",
    shopUrl: "https://www.amazon.com/s?k=first+aid+kit",
  ),
  Product(
    name: "Antiseptic Wipes",
    price: "\$8.50",
    imageUrl: "https://placehold.co/150x150/png?text=Wipes",
    shopUrl: "https://www.amazon.com/s?k=antiseptic+wipes",
  ),
  Product(
    name: "Bandages Pack",
    price: "\$5.99",
    imageUrl: "https://placehold.co/150x150/png?text=Bandages",
    shopUrl: "https://www.amazon.com/s?k=bandages",
  ),
  Product(
    name: "Digital Thermometer",
    price: "\$12.99",
    imageUrl: "https://placehold.co/150x150/png?text=Thermometer",
    shopUrl: "https://www.amazon.com/s?k=thermometer",
  ),
];

// Helper to get topics based on locale
List<FirstAidTopic> getFirstAidTopics(Locale locale) {
  switch (locale.languageCode) {
    case 'ml':
      return _mlTopics;
    case 'hi':
      return _hiTopics;
    case 'en':
    default:
      return _enTopics;
  }
}

// ENGLISH DATA
const List<FirstAidTopic> _enTopics = [
  FirstAidTopic(
    title: "CPR",
    imageUrl: "https://placehold.co/600x400/teal/white?text=CPR+Instructions",
    description:
        "Cardiopulmonary resuscitation (CPR) is a lifesaving technique useful in many emergencies.",
    steps: [
      "Check the scene for safety.",
      "Check for responsiveness. Tap the person's shoulder and shout, 'Are you okay?'",
      "Call 911 immediately if there is no response.",
      "Check for breathing. Look for chest motion, listen for breath sounds, and feel for breath on your cheek.",
      "If not breathing, start CPR. Place the heel of one hand over the center of the person's chest.",
      "Place your other hand on top of the first hand and interlock your fingers.",
      "Push hard and fast. Compress the chest at least 2 inches deep and at a rate of 100-120 compressions per minute.",
      "Give rescue breaths if trained. Tilt the head back, lift the chin, and pinch the nose. Give 2 breaths, watching for chest rise.",
      "Continue cycles of 30 compressions and 2 breaths until help arrives or the person recovers."
    ],
  ),
  FirstAidTopic(
    title: "Bleeding",
    imageUrl: "https://placehold.co/600x400/red/white?text=Bleeding+Control",
    description:
        "Severe bleeding can be life-threatening and requires immediate action.",
    steps: [
      "Ensure your own safety. Wear gloves if available.",
      "Expose the wound by removing or cutting clothing if necessary.",
      "Apply direct pressure. Place a sterile bandage or clean cloth over the wound and press firmly.",
      "Maintain pressure until bleeding stops. Do not remove the bandage to check.",
      "If blood soaks through, add another layer of cloth on top. Do not remove the first layer.",
      "If the bleeding is severe and not stopping with pressure, consider using a tourniquet if trained and appropriate.",
      "Keep the injured person calm and warm.",
      "Seek medical attention immediately."
    ],
  ),
  FirstAidTopic(
    title: "Burns",
    imageUrl: "https://placehold.co/600x400/orange/white?text=Burn+Treatment",
    description:
        "Burns require immediate cooling and protection from infection.",
    steps: [
      "Stop the burning process. Extinguish flames or remove the person from the heat source.",
      "Cool the burn. Run cool (not cold) tap water over the burn for 10-20 minutes.",
      "Remove constricting items like rings or watches before swelling occurs.",
      "Do not break blisters.",
      "Cover the burn loosely with a sterile, non-stick bandage or clean cloth.",
      "Do not apply butter, oil, or ointments to a severe burn.",
      "Seek medical help for severe burns, electrical burns, or chemical burns."
    ],
  ),
  FirstAidTopic(
    title: "Choking",
    imageUrl: "https://placehold.co/600x400/blue/white?text=Heimlich+Maneuver",
    description: "Choking occurs when a foreign object blocks the airway.",
    steps: [
      "Verify the person is choking. Ask 'Are you choking?' If they cannot speak, cough, or breathe, act now.",
      "Give 5 back blows. Stand behind the person and give 5 sharp blows between the shoulder blades.",
      "Give 5 abdominal thrusts (Heimlich maneuver). Stand behind the person, wrap arms around waist.",
      "Make a fist above the navel. Grasp fist with other hand and thrust inward and upward.",
      "Alternate between 5 back blows and 5 abdominal thrusts.",
      "If unconscious, lower to ground and start CPR."
    ],
  ),
  FirstAidTopic(
    title: "Poisons",
    imageUrl: "https://placehold.co/600x400/green/white?text=Poison+Control",
    description:
        "Poisoning can happen from swallowing, inhaling, or touching harmful substances.",
    steps: [
      "Assess the situation. Try to identify the poison.",
      "If unconscious or not breathing, call 911.",
      "If awake, call Poison Control (1-800-222-1222).",
      "Do not induce vomiting unless instructed.",
      "If inhaled, move to fresh air.",
      "If on skin/eyes, flush with water for 15-20 minutes."
    ],
  ),
  FirstAidTopic(
    title: "Fractures",
    imageUrl: "https://placehold.co/600x400/grey/white?text=Fracture+First+Aid",
    description: "A loose chip or break in a bone.",
    steps: [
      "Stop any bleeding. Apply pressure to the wound with a sterile bandage.",
      "Immobilize the injured area. Do not try to realign the bone.",
      "Apply ice packs to limit swelling and help relieve pain.",
      "Treat for shock. If the person feels faint or is breathing in short, rapid breaths, lay the person down with the head slightly lower than the trunk.",
      "Seek immediate medical attention."
    ],
  ),
  FirstAidTopic(
    title: "Stroke",
    imageUrl:
        "https://placehold.co/600x400/purple/white?text=FAST+Stroke+Check",
    description:
        "Remember F.A.S.T. checking for Face drooping, Arm weakness, Speech difficulty, Time to call 911.",
    steps: [
      "Face: Ask the person to smile. Does one side of the face droop?",
      "Arms: Ask the person to raise both arms. Does one arm drift downward?",
      "Speech: Ask the person to repeat a simple phrase. Is their speech slurred?",
      "Time: If you observe any of these signs, call 911 immediately.",
      "Note the time when symptoms first appeared."
    ],
  ),
  FirstAidTopic(
    title: "Heart Attack",
    imageUrl: "https://placehold.co/600x400/red/white?text=Heart+Attack",
    description:
        "A medical emergency where your heart muscle begins to die because it isn't getting enough blood flow.",
    steps: [
      "Call 911 immediately.",
      "Chew and swallow an aspirin, unless allergic or told not to by a doctor.",
      "Take nitroglycerin, if prescribed.",
      "Begin CPR if the person is unconscious.",
      "If an automated external defibrillator (AED) is available, use it."
    ],
  ),
  FirstAidTopic(
    title: "Snake Bite",
    imageUrl: "https://placehold.co/600x400/olive/white?text=Snake+Bite",
    description: "Treatment depends on whether the snake is venomous.",
    steps: [
      "Move beyond the snake's striking distance.",
      "Remain still and calm to help slow the spread of venom.",
      "Remove jewelry and tight clothing before swelling starts.",
      "Position closely, if possible, so that the bite is at or below the level of the heart.",
      "Clean the wound with soap and water. Cover it with a clean, dry dressing.",
      "Do NOT cut the wound or attempt to suck out the venom.",
      "Seek medical attention immediately."
    ],
  ),
  FirstAidTopic(
    title: "Seizures",
    imageUrl: "https://placehold.co/600x400/deepPurple/white?text=Seizures",
    description: "Sudden, uncontrolled electrical disturbance in the brain.",
    steps: [
      "Ease the person to the floor.",
      "Turn the person gently onto one side. This will help the person breathe.",
      "Clear the area of anything hard or sharp.",
      "Put something soft and flat, like a folded jacket, under his or her head.",
      "Remove eyeglasses.",
      "Loosen ties or anything around the neck that may make it hard to breathe.",
      "Time the seizure. Call 911 if the seizure lasts longer than 5 minutes."
    ],
  ),
  FirstAidTopic(
    title: "Electric Shock",
    imageUrl: "https://placehold.co/600x400/amber/white?text=Electric+Shock",
    description:
        "Electric shock may cause burns, or it may leave no visible mark on the skin.",
    steps: [
      "Separate the person from the current's source. Turn off power at the fuse box or circuit breaker.",
      "Do not touch the person with your bare hands if they are still in contact with the electrical current.",
      "Call 911.",
      "Check for signs of circulation (breathing, coughing or movement). If absent, begin CPR.",
      "Prevent shock. Lay the person down and, if possible, position the head slightly lower than the trunk with the legs elevated."
    ],
  ),
  FirstAidTopic(
    title: "Heat Stroke",
    imageUrl: "https://placehold.co/600x400/orange/white?text=Heat+Stroke",
    description:
        "A condition caused by your body overheating, usually as a result of prolonged exposure to or physical exertion in high temperatures.",
    steps: [
      "Move the person into the shade or indoors.",
      "Remove excess clothing.",
      "Cool the person with whatever means available - put in a cool tub of water or a cool shower, spray with a garden hose, sponge with cool water.",
      "Ice packs or cold, wet towels placed on the head, neck, armpits and groin.",
      "Call 911."
    ],
  ),
  FirstAidTopic(
    title: "Hypothermia",
    imageUrl: "https://placehold.co/600x400/cyan/white?text=Hypothermia",
    description:
        "A medical emergency that occurs when your body loses heat faster than it can produce it.",
    steps: [
      "Move the person out of the cold.",
      "Remove wet clothing.",
      "Cover the person with blankets. Cover the head.",
      "Monitor breathing. A person with severe hypothermia may appear unconscious, with no apparent signs of a pulse or breathing.",
      "If the person's breathing has stopped or appears dangerously low or shallow, begin CPR.",
      "Warm the person. Apply warm compresses to the center of the body — neck, chest and groin."
    ],
  ),
  FirstAidTopic(
    title: "Drowning",
    imageUrl: "https://placehold.co/600x400/blue/white?text=Drowning+First+Aid",
    description: "Rescue and first aid for drowning victims.",
    steps: [
      "Get help. Notify a lifeguard, if one is close. If not, ask someone to call 911.",
      "Move the person. Take the person out of the water.",
      "Check for breathing. Place your ear next to the person's mouth and nose.",
      "If the person is not breathing, check pulse.",
      "If no pulse, start CPR.",
      "Repeat if the person is still not breathing."
    ],
  ),
  FirstAidTopic(
    title: "Allergic Reaction",
    imageUrl: "https://placehold.co/600x400/red/white?text=Allergic+Reaction",
    description:
        "Anaphylaxis is a severe, potentially life-threatening allergic reaction.",
    steps: [
      "Call 911 immediately.",
      "Ask the person if they are carrying an epinephrine autoinjector (EpiPen) to treat an allergic attack.",
      "If the person says they need to use an autoinjector, ask whether you should help inject the medication.",
      "Have the person lie still on their back.",
      "Loosen tight clothing and cover the person with a blanket.",
      "Don't give anything to drink."
    ],
  ),
];

// MALAYALAM DATA
const List<FirstAidTopic> _mlTopics = [
  FirstAidTopic(
    title: "സിപിആർ",
    imageUrl: "https://placehold.co/600x400/teal/white?text=CPR+Instructions",
    description:
        "അടിയന്തര സാഹചര്യങ്ങളിൽ ജീവൻ രക്ഷിക്കാൻ ഉതകുന്ന ഒരു സാങ്കേതിക വിദ്യയാണ് സിപിആർ.",
    steps: [
      "രംഗം സുരക്ഷിതമാണോ എന്ന് പരിശോധിക്കുക.",
      "പ്രതികരണം ഉണ്ടോ എന്ന് പരിശോധിക്കുക. തോളിൽ തട്ടി 'നിങ്ങൾക്ക് കുഴപ്പമൊന്നുമില്ലല്ലോ?' എന്ന് ചോദിക്കുക.",
      "പ്രതികരണമില്ലെങ്കിൽ ഉടൻ തന്നെ സഹായത്തിനായി വിളിക്കുക (911).",
      "ശ്വാസോച്ഛ്വാസം പരിശോധിക്കുക. നെഞ്ചിന്റെ ചലനം ശ്രദ്ധിക്കുക.",
      "ശ്വാസമില്ലെങ്കിൽ സിപിആർ ആരംഭിക്കുക. കൈപ്പത്തി നെഞ്ചിന്റെ ഒത്ത നടുക്കായി വയ്ക്കുക.",
      "രണ്ടാമത്തെ കൈ ആദ്യത്തെ കൈയുടെ മുകളിൽ വച്ച് വിരലുകൾ കോർക്കുക.",
      "ശക്തമായും വേഗത്തിലും അമർത്തുക. മിനിറ്റിൽ 100-120 തവണ എന്ന നിരക്കിൽ അമർത്തുക.",
      "പരിശീലനം ലഭിച്ചിട്ടുണ്ടെങ്കിൽ ശ്വാസം നൽകുക. 2 ശ്വാസം നൽകുക.",
      "സഹായം ലഭിക്കുന്നത് വരെ 30 തവണ അമർത്തുകയും 2 തവണ ശ്വാസം നൽകുകയും ചെയ്യുന്നത് തുടരുക."
    ],
  ),
  FirstAidTopic(
    title: "രക്തസ്രാവം",
    imageUrl: "https://placehold.co/600x400/red/white?text=Bleeding+Control",
    description:
        "ഗുരുതരമായ രക്തസ്രാവം ജീവന് ഭീഷണിയായേക്കാം, അടിയന്തര ശ്രദ്ധ ആവശ്യമാണ്.",
    steps: [
      "സ്വന്തം സുരക്ഷ ഉറപ്പാക്കുക. കൈയുറകൾ ധരിക്കുക.",
      "മുറിവ് തുറന്നുകാട്ടുക. ആവശ്യമെങ്കിൽ വസ്ത്രം നീക്കം ചെയ്യുക.",
      "നേരിട്ട് സമ്മർദ്ദം ചെലുത്തുക. മുറിവിന് മുകളിൽ വൃത്തിയുള്ള തുണി വച്ച് അമർത്തുക.",
      "രക്തസ്രാവം നിൽക്കുന്നത് വരെ അമർത്തിപ്പിടിക്കുക.",
      "രക്തം തുണിയിൽ കുതിർന്നാൽ, അതിന് മുകളിൽ മറ്റൊരു തുണി കൂടി വയ്ക്കുക.",
      "രക്തസ്രാവം നിൽക്കുന്നില്ലെങ്കിൽ ടൂർണിക്കറ്റ് ഉപയോഗിക്കുന്നത് പരിഗണിക്കുക.",
      "രോഗിയെ ശാന്തനാക്കി വയ്ക്കുക.",
      "ഉടൻ വൈദ്യസഹായം തേടുക."
    ],
  ),
  FirstAidTopic(
    title: "പൊള്ളൽ",
    imageUrl: "https://placehold.co/600x400/orange/white?text=Burn+Treatment",
    description:
        "പൊള്ളലേറ്റാൽ ഉടൻ തണുപ്പിക്കുകയും അണുബാധയേൽക്കാതെ സംരക്ഷിക്കുകയും വേണം.",
    steps: [
      "തീ അണയ്ക്കുക അല്ലെങ്കിൽ ചൂടിൽ നിന്ന് മാറുക.",
      "പൊള്ളലേറ്റ ഭാഗം തണുപ്പിക്കുക. 10-20 മിനിറ്റ് തണുത്ത വെള്ളം ഒഴിക്കുക.",
      "മോതിരമോ വാച്ചോ ഉണ്ടെങ്കിൽ നീക്കം ചെയ്യുക.",
      "കുമിളകൾ പൊട്ടിക്കരുത്.",
      "വൃത്തിയുള്ള തുണി കൊണ്ട് പൊള്ളലേറ്റ ഭാഗം മൂടുക.",
      "വെണ്ണയോ എണ്ണയോ പുരട്ടരുത്.",
      "ഗുരുതരമായ പൊള്ളലിന് വൈദ്യസഹായം തേടുക."
    ],
  ),
  FirstAidTopic(
    title: "തൊണ്ടയിൽ കുടുങ്ങുക",
    imageUrl: "https://placehold.co/600x400/blue/white?text=Heimlich+Maneuver",
    description: "തൊണ്ടയിൽ എന്തെങ്കിലും കുടുങ്ങി ശ്വാസതടസ്സം നേരിടുന്ന അവസ്ഥ.",
    steps: [
      "അയാൾക്ക് ശ്വാസം മുട്ടുന്നുണ്ടോ എന്ന് ചോദിക്കുക.",
      "നടുവിന് പുറകിൽ 5 തവണ തട്ടുക.",
      "ഹ heimlich maneuver (ഹൈംലിക്ക് മ maneuver) ചെയ്യുക. വയറിൽ അമർത്തുക.",
      "5 തവണ പുറത്തും 5 തവണ വയറിലും മാറി മാറി അമർത്തുക.",
      "ബോധം പോയാൽ സിപിആർ ആരംഭിക്കുക."
    ],
  ),
  FirstAidTopic(
    title: "വിഷം",
    imageUrl: "https://placehold.co/600x400/green/white?text=Poison+Control",
    description: "വിഷം ഉള്ളിൽ ചെന്നാലോ ശ്വസിച്ചാലോ ഉണ്ടാകുന്ന അപകടം.",
    steps: [
      "സാഹചര്യം വിലയിരുത്തുക.",
      "ബോധമില്ലെങ്കിൽ ആംബുലൻസ് വിളിക്കുക.",
      "വിഷം തിരിച്ചറിയാൻ ശ്രമിക്കുക.",
      "നിർദ്ദേശമില്ലാതെ ഛർദ്ദിപ്പിക്കരുത്.",
      "ശുദ്ധവായു ലഭിക്കുന്ന സ്ഥലത്തേക്ക് മാറ്റുക.",
      "കണ്ണിലോ തൊലിയിലോ ആയെങ്കിൽ 15 മിനിറ്റ് കഴുകുക."
    ],
  ),
  FirstAidTopic(
    title: "എല്ല് പൊട്ടൽ",
    imageUrl: "https://placehold.co/600x400/grey/white?text=Fracture+First+Aid",
    description: "എല്ലിന് പൊട്ടലോ വിള്ളലോ സംഭവിക്കുന്ന അവസ്ഥ.",
    steps: [
      "രക്തസ്രാവം ഉണ്ടെങ്കിൽ തടയുക.",
      "അനക്കാതെ വയ്ക്കുക. എല്ല് നേരെയാക്കാൻ ശ്രമിക്കരുത്.",
      "ഐസ് വയ്ക്കുക, നീര് കുറയ്ക്കാൻ സഹായിക്കും.",
      "ഷോക്ക് വരാതെ നോക്കുക.",
      "ഉടൻ ആശുപത്രിയിൽ എത്തിക്കുക."
    ],
  ),
  FirstAidTopic(
      title: "പക്ഷാഘാതം",
      imageUrl:
          "https://placehold.co/600x400/purple/white?text=FAST+Stroke+Check",
      description:
          "തലച്ചോറിലേക്കുള്ള രക്തയോട്ടം തടസ്സപ്പെടുന്ന അവസ്ഥ. F.A.S.T ഓർക്കുക.",
      steps: [
        "Face: മുഖം ഒരു വശത്തേക്ക് കോടുന്നുണ്ടോ?",
        "Arms: കൈകൾ ഉയർത്താൻ കഴിയുന്നുണ്ടോ?",
        "Speech: സംസാരം കുഴയുന്നുണ്ടോ?",
        "Time: ഈ ലക്ഷണങ്ങൾ കണ്ടാൽ ഉടൻ സഹായം തേടുക."
      ]),
  FirstAidTopic(
    title: "ഹൃദയാഘാതം",
    imageUrl: "https://placehold.co/600x400/red/white?text=Heart+Attack",
    description: "ഹൃദയപേശികളിലേക്കുള്ള രക്തയോട്ടം തടസ്സപ്പെടുന്ന അവസ്ഥ.",
    steps: [
      "ഉടൻ ആംബുലൻസ് വിളിക്കുക.",
      "ആസ്പിരിൻ ഗുളിക ചവച്ചിറക്കുക (അലർജി ഇല്ലെങ്കിൽ).",
      "നൈട്രോഗ്ലിസറിൻ മരുന്നുണ്ടെങ്കിൽ നൽകുക.",
      "ബോധം പോയാൽ സിപിആർ നൽകുക.",
      "AED ലഭ്യമാണെങ്കിൽ ഉപയോഗിക്കുക."
    ],
  ),
  FirstAidTopic(
    title: "പാമ്പ് കടി",
    imageUrl: "https://placehold.co/600x400/olive/white?text=Snake+Bite",
    description: "പാമ്പിന്റെ വിഷം അനുസരിച്ച് ചികിത്സ വ്യത്യാസപ്പെടാം.",
    steps: [
      "പാമ്പിന്റെ അടുത്തു നിന്നും മാറുക.",
      "അനങ്ങാതെ ഇരിക്കുക.",
      "ആഭരണങ്ങളും മുറുകിയ വസ്ത്രങ്ങളും നീക്കം ചെയ്യുക.",
      "കടിയേറ്റ ഭാഗം ഹൃദയത്തിന് താഴെയായി വയ്ക്കുക.",
      "സോപ്പും വെള്ളവും ഉപയോഗിച്ച് കഴുകുക.",
      "മുറിവ് കീറാനോ വിഷം വായ കൊണ്ട് വലിച്ചെടുക്കാനോ ശ്രമിക്കരുത്.",
      "ഉടൻ തന്നെ വൈദ്യസഹായം തേടുക."
    ],
  ),
  FirstAidTopic(
    title: "Seizures",
    imageUrl: "https://placehold.co/600x400/deepPurple/white?text=Seizures",
    description: "തലച്ചോറിലെ, പെട്ടെന്നുള്ള, അനിയന്ത്രിതമായ വൈദ്യുത തടസ്സം.",
    steps: [
      "വ്യക്തിയെ നിലത്ത് കിടത്തുക.",
      "ഒരു വശത്തേക്ക് ചരിച്ചു കിടത്തുക.",
      "അപകടകരമായ വസ്തുക്കൾ മാറ്റുക.",
      "തലയ്ക്ക് താഴെ മൃദുവായ എന്തെങ്കിലും വയ്ക്കുക.",
      "കണ്ണട നീക്കം ചെയ്യുക.",
      "കഴുത്തിന് ചുറ്റുമുള്ള വസ്ത്രം അയച്ചിടുക.",
      "5 മിനിറ്റിൽ കൂടുതൽ നീണ്ടു നിന്നാൽ സഹായം തേടുക."
    ],
  ),
  FirstAidTopic(
    title: "Electric Shock",
    imageUrl: "https://placehold.co/600x400/amber/white?text=Electric+Shock",
    description: "വൈദ്യുതി ഏൽക്കുന്നത് മൂലമുണ്ടാകുന്ന അപകടം.",
    steps: [
      "വൈദ്യുതി ബന്ധം വിച്ഛേദിക്കുക.",
      "വൈദ്യുതി പ്രവാഹമുള്ളപ്പോൾ തൊടരുത്.",
      "ആംബുലൻസ് വിളിക്കുക.",
      "ശ്വാസമില്ലെങ്കിൽ സിപിആർ നൽകുക.",
      "ഷോക്ക് വരാതെ നോക്കുക."
    ],
  ),
  FirstAidTopic(
    title: "Heat Stroke",
    imageUrl: "https://placehold.co/600x400/orange/white?text=Heat+Stroke",
    description: "ശരീരതാപം അമിതമായി വർദ്ധിക്കുന്ന അവസ്ഥ.",
    steps: [
      "തണലത്തേക്ക് മാറ്റുക.",
      "അധിക വസ്ത്രങ്ങൾ നീക്കം ചെയ്യുക.",
      "ശരീരം തണുപ്പിക്കുക (വെള്ളം ഒഴിക്കുക).",
      "ഐസ് പാക്കുകൾ വയ്ക്കുക.",
      "വൈദ്യസഹായം തേടുക."
    ],
  ),
  FirstAidTopic(
    title: "Hypothermia",
    imageUrl: "https://placehold.co/600x400/cyan/white?text=Hypothermia",
    description: "ശരീരതാപം അപകടകരമായ അളവിൽ താഴുന്ന അവസ്ഥ.",
    steps: [
      "തണുപ്പിൽ നിന്ന് മാറ്റുക.",
      "നനഞ്ഞ വസ്ത്രങ്ങൾ മാറ്റുക.",
      "പുതപ്പ് കൊണ്ട് മൂടുക.",
      "ശ്വാസം പരിശോധിക്കുക.",
      "ആവശ്യമെങ്കിൽ സിപിആർ നൽകുക.",
      "ശരീരം ചൂടാക്കുക."
    ],
  ),
  FirstAidTopic(
    title: "Drowning",
    imageUrl: "https://placehold.co/600x400/blue/white?text=Drowning+First+Aid",
    description: "വെള്ളത്തിൽ മുങ്ങിയുള്ള അപകടം.",
    steps: [
      "സഹായം തേടുക.",
      "വ്യക്തിയെ വെള്ളത്തിൽ നിന്ന് കരയ്ക്ക് കയറ്റുക.",
      "ശ്വാസം പരിശോധിക്കുക.",
      "നാഡിമിടിപ്പ് പരിശോധിക്കുക.",
      "നാഡിമിടിപ്പില്ലെങ്കിൽ സിപിആർ നൽകുക."
    ],
  ),
  FirstAidTopic(
    title: "Allergic Reaction",
    imageUrl: "https://placehold.co/600x400/red/white?text=Allergic+Reaction",
    description: "അലർജി മൂലമുണ്ടാകുന്ന ഗുരുതരമായ അവസ്ഥ (അനാഫൈലക്സിസ്).",
    steps: [
      "ഉടൻ സഹായം തേടുക.",
      "എപിപെൻ (EpiPen) ഉണ്ടോ എന്ന് ചോദിക്കുക.",
      "ആവശ്യമെങ്കിൽ മരുന്ന് കുത്തിവയ്ക്കാൻ സഹായിക്കുക.",
      " മലർത്തി കിടത്തുക.",
      "വസ്ത്രങ്ങൾ അയച്ചിടുക.",
      "കുിക്കാൻ ഒന്നും നൽകരുത്."
    ],
  ),
];

// HINDI DATA
const List<FirstAidTopic> _hiTopics = [
  FirstAidTopic(
    title: "सीपीआर",
    imageUrl: "https://placehold.co/600x400/teal/white?text=CPR+Instructions",
    description:
        "सीपीआर एक जीवन रक्षक तकनीक है जो कई आपात स्थितियों में उपयोगी है।",
    steps: [
      "सुरक्षा की जाँच करें।",
      "प्रतिक्रिया की जाँच करें। कंधे को थपथपाएं और पूछें, 'क्या आप ठीक हैं?'",
      "यदि कोई प्रतिक्रिया न हो तो तुरंत एम्बुलेंस बुलाएं।",
      "सांस की जाँच करें।",
      "सांस न हो तो सीपीआर शुरू करें। हाथ को छाती के बीच में रखें।",
      "दूसरे हाथ को पहले हाथ के ऊपर रखें।",
      "जोर से और तेजी से दबाएं। (मिनट में 100-120 बार)",
      "प्रशिक्षित हैं तो सांस दें।",
      "सहायता आने तक जारी रखें।"
    ],
  ),
  FirstAidTopic(
    title: "खून बहना",
    imageUrl: "https://placehold.co/600x400/red/white?text=Bleeding+Control",
    description: "गंभीर रक्तस्राव जानलेवा हो सकता है।",
    steps: [
      "अपनी सुरक्षा सुनिश्चित करें। दस्ताने पहनें।",
      "घाव को देखें। कपड़े हटाएं।",
      "सीधा दबाव डालें। घाव पर साफ कपड़ा रखकर दबाएं।",
      "खून रुकने तक दबाए रखें।",
      "यदि खून बाहर आ जाए, तो और कपड़े रखें।",
      "यदि खून न रुके तो टूर्निकेट का विचार करें।",
      "घायल को शांत रखें।",
      "तुरंत डॉक्टर को दिखाएं।"
    ],
  ),
  FirstAidTopic(
    title: "जलना",
    imageUrl: "https://placehold.co/600x400/orange/white?text=Burn+Treatment",
    description: "जलने पर तुरंत ठंडा करने की आवश्यकता होती है।",
    steps: [
      "जलने की प्रक्रिया को रोकें। आग बुझाएं।",
      "जली हुई जगह को ठंडा करें। 10-20 मिनट तक ठंडा पानी डालें।",
      "अंगूठी या घड़ी हटा दें।",
      "फफोले न फोड़ें।",
      "साफ कपड़े से ढकें।",
      "मक्खन या तेल न लगाएं।",
      "गंभीर जलने पर डॉक्टर को दिखाएं।"
    ],
  ),
  FirstAidTopic(
    title: "दम घुट्ना",
    imageUrl: "https://placehold.co/600x400/blue/white?text=Heimlich+Maneuver",
    description: "सांस की नली में कुछ फंस जाना।",
    steps: [
      "पूछें 'क्या आपका दम घुट रहा है?'",
      "पीठ पर 5 बार थपथपाएं।",
      "पेट पर 5 बार धक्का दें (हाइमलिच)।",
      "पीठ और पेट पर बारी-बारी से करें।",
      "बेहोश होने पर सीपीआर शुरू करें।"
    ],
  ),
  FirstAidTopic(
    title: "ज़हर",
    imageUrl: "https://placehold.co/600x400/green/white?text=Poison+Control",
    description: "जहर निगलने या सूंघने से होने वाला खतरा।",
    steps: [
      "स्थिति का आकलन करें।",
      "बेहोश हो तो एम्बुलेंस बुलाएं।",
      "जहर की पहचान करें।",
      "उल्टी न कराएं।",
      "ताजी हवा में ले जाएं।",
      "त्वचा/आंखों को 15 मिनट तक धोएं।"
    ],
  ),
  FirstAidTopic(
    title: "हड्डी टूटना",
    imageUrl: "https://placehold.co/600x400/grey/white?text=Fracture+First+Aid",
    description: "हड्डी टूटना।",
    steps: [
      "खून बहना रोकें।",
      "चोट वाले हिस्से को स्थिर रखें। हड्डी सीधी करने की कोशिश न करें।",
      "बर्फ लगाएं।",
      "शॉक का इलाज करें।",
      "तुरंत डॉक्टर को दिखाएं।"
    ],
  ),
  FirstAidTopic(
      title: "आघात",
      imageUrl:
          "https://placehold.co/600x400/purple/white?text=FAST+Stroke+Check",
      description: "मस्तिष्क में रक्त प्रवाह में रुकावट।",
      steps: [
        "Face: क्या चेहरा एक तरफ झुक रहा है?",
        "Arms: क्या एक हाथ नीचे गिर रहा है?",
        "Speech: क्या बोली लड़खड़ा रही है?",
        "Time: तुरंत 911/एम्बुलेंस बुलाएं।"
      ]),
  FirstAidTopic(
    title: "दिल का दौरा",
    imageUrl: "https://placehold.co/600x400/red/white?text=Heart+Attack",
    description: "दिल का दौरा।",
    steps: [
      "तुरंत एम्बुलेंस बुलाएं।",
      "एस्पिरिन चबाएं (अगर एलर्जी न हो)।",
      "नाइट्रोग्लिसरीन लें (यदि डॉक्टर ने दी हो)।",
      "बेहोश होने पर सीपीआर दें।",
      "AED का प्रयोग करें।"
    ],
  ),
  FirstAidTopic(
    title: "सांप का कातना",
    imageUrl: "https://placehold.co/600x400/olive/white?text=Snake+Bite",
    description: "सांप के काटने का इलाज।",
    steps: [
      "सांप से दूर हटें।",
      "शांत रहें और स्थिर रहें।",
      "गहने और तंग कपड़े उतार दें।",
      "काटे हुए स्थान को हृदय के स्तर से नीचे रखें।",
      "घाव को धोएं।",
      "घाव को काटें नहीं और न ही चूसें।",
      "तुरंत डॉक्टर के पास जाएं।"
    ],
  ),
  FirstAidTopic(
    title: "दौरा",
    imageUrl: "https://placehold.co/600x400/deepPurple/white?text=Seizures",
    description: "दौरा पडसिऱी आना।",
    steps: [
      "व्यक्ति को जमीन पर लेटा दें।",
      "एक करवट लिटाएं।",
      "कठोर वस्तुएं हटा दें।",
      "सिर के नीचे कुछ नरम रखें।",
      "चश्मा उतार दें।",
      "गले के पास के कपड़े ढीले करें।",
      "5 मिनट से ज्यादा दौरा पड़ने पर एम्बुलेंस बुलाएं।"
    ],
  ),
  FirstAidTopic(
    title: "बीजली का ठत्का",
    imageUrl: "https://placehold.co/600x400/amber/white?text=Electric+Shock",
    description: "बिजली का झटका।",
    steps: [
      "बिजली बंद करें।",
      "नंगे हाथों से व्यक्ति को न छुएं।",
      "एम्बुलेंस बुलाएं।",
      "सीपीआर शुरू करें।",
      "शॉक से बचाएं।"
    ],
  ),
  FirstAidTopic(
    title: "लू लगना",
    imageUrl: "https://placehold.co/600x400/orange/white?text=Heat+Stroke",
    description: "लू लगना।",
    steps: [
      "छांव में ले जाएं।",
      "कपड़े कम करें।",
      "शरीर को ठंडा करें (पानी डालें)।",
      "बर्फ लगाएं।",
      "एम्बुलेंस बुलाएं।"
    ],
  ),
  FirstAidTopic(
    title: "हाईपोथर्मिया",
    imageUrl: "https://placehold.co/600x400/cyan/white?text=Hypothermia",
    description: "शरीर का तापमान बहुत कम हो जाना।",
    steps: [
      "ठंड से हटाएं।",
      "गीले कपड़े उतारें।",
      "कंबल से ढकें।",
      "सांस की जाँच करें।",
      "सीपीआर दें।",
      "शरीर को गर्म करें।"
    ],
  ),
  FirstAidTopic(
    title: "डूबने से लोग लवाथी अगली सहऺवता",
    imageUrl: "https://placehold.co/600x400/blue/white?text=Drowning+First+Aid",
    description: "डूबना।",
    steps: [
      "मदद बुलाएं।",
      "व्यक्ति को पानी से निकालें।",
      "सांस की जाँच करें।",
      "नाड़ी देखें।",
      "सीपीआर शुरू करें।"
    ],
  ),
  FirstAidTopic(
    title: "एलर्जी",
    imageUrl: "https://placehold.co/600x400/red/white?text=Allergic+Reaction",
    description: "गंभीर एलर्जी (Anaphylaxis)।",
    steps: [
      "तुरंत एम्बुलेंस बुलाएं।",
      "एपिपेन (EpiPen) के बारे में पूछें।",
      "इंजेक्शन लगाने में मदद करें।",
      "सीधा लेटाएं।",
      "कपड़े ढीले करें।",
      "पीने को कुछ न दें।"
    ],
  ),
];
