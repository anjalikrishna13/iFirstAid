import 'dart:math';

class QuizQuestion {
  final String questionText;
  final List<String> options;
  final int correctOptionIndex;
  final String explanation;

  const QuizQuestion({
    required this.questionText,
    required this.options,
    required this.correctOptionIndex,
    required this.explanation,
  });
}

final List<QuizQuestion> firstAidQuiz = [
  const QuizQuestion(
    questionText: "What is the first step when responding to an emergency?",
    options: [
      "Check the person's breathing",
      "Call for help immediately",
      "Check the area for any danger to yourself and the victim",
      "Start CPR"
    ],
    correctOptionIndex: 2,
    explanation: "Always check the area for danger first (the 'D' in DRSABCD) to ensure you do not also become a victim.",
  ),
  const QuizQuestion(
    questionText: "What is the correct ratio of chest compressions to rescue breaths in adult CPR?",
    options: [
      "15 compressions to 2 breaths",
      "30 compressions to 2 breaths",
      "5 compressions to 1 breath",
      "100 compressions to 0 breaths"
    ],
    correctOptionIndex: 1,
    explanation: "The standard CPR ratio for adults is 30 chest compressions followed by 2 rescue breaths.",
  ),
  const QuizQuestion(
    questionText: "What should you do for a severe burn?",
    options: [
      "Apply butter or ointment immediately",
      "Pop any blisters that form",
      "Run cool (not freezing) water over the burn for at least 20 minutes",
      "Cover it tightly with a dry bandage"
    ],
    correctOptionIndex: 2,
    explanation: "Cooling the burn with running water for 20 minutes helps stop the burning process and relieves pain.",
  ),
  const QuizQuestion(
    questionText: "If someone is choking and coughing forcefully, what should you do?",
    options: [
      "Perform the Heimlich maneuver immediately",
      "Slap them hard on the back",
      "Give them a glass of water to drink",
      "Encourage them to keep coughing and monitor them"
    ],
    correctOptionIndex: 3,
    explanation: "If they are coughing forcefully, their airway is not completely blocked. Encourage coughing to help them clear it themselves.",
  ),
  const QuizQuestion(
    questionText: "How should you treat a severe bleeding wound?",
    options: [
      "Remove any embedded objects",
      "Apply a tourniquet as your first option",
      "Apply direct continuous pressure with a clean cloth or hands",
      "Wash it thoroughly with soap and water before doing anything else"
    ],
    correctOptionIndex: 2,
    explanation: "Applying firm, direct pressure to the wound is the most effective first step to stop severe bleeding.",
  ),
  const QuizQuestion(
    questionText: "What is the best way to treat a suspected sprain?",
    options: [
      "Apply heat immediately",
      "Keep the person walking on it",
      "Follow RICE: Rest, Ice, Compression, Elevation",
      "Massage the area vigorously"
    ],
    correctOptionIndex: 2,
    explanation: "RICE is the standard first aid treatment for soft tissue injuries like sprains.",
  ),
  const QuizQuestion(
    questionText: "How should you respond to someone having a seizure?",
    options: [
      "Hold them down to stop the shaking",
      "Put something in their mouth so they don't bite their tongue",
      "Clear the area of hard objects and cushion their head",
      "Try to wake them up aggressively"
    ],
    correctOptionIndex: 2,
    explanation: "Never restrain them or put objects in their mouth. Protect their head and let the seizure run its course.",
  ),
  const QuizQuestion(
    questionText: "What is a common sign of a stroke?",
    options: [
      "Sudden sharp chest pain",
      "Facial drooping on one side",
      "High fever and chills",
      "Rash across the chest"
    ],
    correctOptionIndex: 1,
    explanation: "Remember the FAST acronym: Face drooping, Arm weakness, Speech difficulty, Time to call 911.",
  ),
  const QuizQuestion(
    questionText: "What should you do if someone has a nosebleed?",
    options: [
      "Tilt their head back and pinch the bridge of the nose",
      "Tilt their head forward and pinch the soft part of the nose",
      "Have them lie flat on their back",
      "Stuff the nose tightly with tissues"
    ],
    correctOptionIndex: 1,
    explanation: "Tilting the head forward prevents blood from draining down the throat. Pinching the soft part applies direct pressure to the bleeding vessels.",
  ),
  const QuizQuestion(
    questionText: "If a person is experiencing signs of a heart attack, you should:",
    options: [
      "Have them sit down, rest, and call emergency services immediately",
      "Have them perform light exercises to keep the heart pumping",
      "Wait 30 minutes to see if the symptoms pass",
      "Drive them to the hospital yourself immediately"
    ],
    correctOptionIndex: 0,
    explanation: "Rest minimizes the heart's oxygen demand, and emergency services can begin treatment immediately upon arrival. Do not drive them yourself if an ambulance is available.",
  ),
];

List<QuizQuestion> getRandomQuestions({int count = 5}) {
  final random = Random();
  final listCopy = List<QuizQuestion>.from(firstAidQuiz);
  listCopy.shuffle(random);
  return listCopy.take(count).toList();
}
