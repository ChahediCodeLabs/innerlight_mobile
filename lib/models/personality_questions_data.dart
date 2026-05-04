import 'personality_test.dart';

final List<PersonalityQuestion> hundredQuestions = [
  // --- Axe 1 : Mode de pensée et prise de décision ---
  PersonalityQuestion(
    id: 1,
    question:
        "Lorsque vous faites face à un problème nouveau et complexe, quelle est la première chose que vous faites généralement ?",
    options: [
      "Rechercher des règles et des étapes claires",
      "Réfléchir à l’idée générale et aux différentes possibilités de solution",
      "Demander aux autres leurs expériences",
      "Essayer une solution rapide puis l’ajuster ensuite",
    ],
    weights: {
      "Rechercher des règles et des étapes claires": {
        'S': 2.0,
        'J': 1.0,
        'BF_C': 1.0,
        'HX_C': 1.0,
      },
      "Réfléchir à l’idée générale et aux différentes possibilités de solution":
          {'N': 2.0, 'P': 1.0, 'BF_O': 1.0, 'HX_O': 1.0},
      "Demander aux autres leurs expériences": {
        'E': 1.0,
        'F': 1.0,
        'BF_E': 1.0,
        'X': 1.0,
      },
      "Essayer une solution rapide puis l’ajuster ensuite": {
        'P': 2.0,
        'S': 1.0,
      },
    },
  ),
  PersonalityQuestion(
    id: 2,
    question:
        "Lors de la prise d’une décision importante, qu’est-ce qui vous influence le plus ?",
    options: [
      "La logique et les résultats concrets",
      "Les émotions des personnes concernées",
      "Les principes et valeurs personnelles",
      "Le facteur temps et la pression",
    ],
    weights: {
      "La logique et les résultats concrets": {'T': 2.0, 'J': 1.0},
      "Les émotions des personnes concernées": {
        'F': 2.0,
        'BF_A': 1.0,
        'HX_A': 1.0,
      },
      "Les principes et valeurs personnelles": {'F': 1.0, 'J': 1.0, 'H': 1.0},
      "Le facteur temps et la pression": {'P': 1.0, 'BF_N': 1.0, 'HX_E': 1.0},
    },
  ),
  PersonalityQuestion(
    id: 3,
    question:
        "Lorsque vous êtes en désaccord avec quelqu’un, vous avez tendance à :",
    options: [
      "Défendre votre opinion avec des arguments",
      "Préserver la relation même en faisant des concessions",
      "Reconsidérer votre point de vue calmement",
      "Vous retirer pour éviter les tensions",
    ],
    weights: {
      "Défendre votre opinion avec des arguments": {'T': 2.0, 'E': 1.0},
      "Préserver la relation même en faisant des concessions": {
        'F': 2.0,
        'BF_A': 2.0,
        'HX_A': 2.0,
      },
      "Reconsidérer votre point de vue calmement": {
        'N': 1.0,
        'BF_O': 1.0,
        'HX_O': 1.0,
        'BF_A': 1.0,
      },
      "Vous retirer pour éviter les tensions": {
        'I': 2.0,
        'BF_N': 1.0,
        'HX_E': 1.0,
      },
    },
  ),

  // --- Axe 2 : Interaction sociale et extraversion ---
  PersonalityQuestion(
    id: 4,
    question:
        "Après une longue journée, vous vous sentez plus à l’aise lorsque :",
    options: [
      "Vous restez seul(e) au calme",
      "Vous parlez avec une personne proche",
      "Vous sortez dans un endroit animé",
      "Vous faites une activité individuelle (lecture, téléphone…)",
    ],
    weights: {
      "Vous restez seul(e) au calme": {'I': 2.0},
      "Vous parlez avec une personne proche": {'I': 1.0, 'F': 1.0},
      "Vous sortez dans un endroit animé": {'E': 2.0, 'BF_E': 2.0, 'X': 2.0},
      "Vous faites une activité individuelle (lecture, téléphone…)": {
        'I': 2.0,
        'S': 1.0,
      },
    },
  ),
  PersonalityQuestion(
    id: 5,
    question: "Dans un travail de groupe, vous êtes généralement :",
    options: [
      "Le coordinateur / organisateur",
      "Celui qui propose des idées",
      "L’exécutant discret",
      "Le soutien des autres",
    ],
    weights: {
      "Le coordinateur / organisateur": {
        'E': 1.0,
        'J': 2.0,
        'BF_C': 1.0,
        'HX_C': 1.0,
      },
      "Celui qui propose des idées": {
        'N': 2.0,
        'E': 1.0,
        'BF_O': 1.0,
        'HX_O': 1.0,
      },
      "L’exécutant discret": {'I': 2.0, 'S': 1.0},
      "Le soutien des autres": {'F': 2.0, 'BF_A': 2.0, 'HX_A': 2.0},
    },
  ),
  PersonalityQuestion(
    id: 6,
    question: "Comment vous sentez-vous en parlant devant un groupe ?",
    options: [
      "Enthousiaste et confiant(e)",
      "Stressé(e) au début puis à l’aise",
      "Je préfère éviter",
      "Cela ne me dérange pas si c’est nécessaire",
    ],
    weights: {
      "Enthousiaste et confiant(e)": {'E': 2.0, 'BF_E': 2.0, 'X': 2.0},
      "Stressé(e) au début puis à l’aise": {'I': 1.0, 'BF_N': 1.0, 'HX_E': 1.0},
      "Je préfère éviter": {'I': 2.0, 'BF_N': 2.0, 'HX_E': 2.0},
      "Cela ne me dérange pas si c’est nécessaire": {'T': 1.0, 'S': 1.0},
    },
  ),

  // --- Axe 3 : Organisation et autodiscipline ---
  PersonalityQuestion(
    id: 7,
    question: "Comment gérez-vous les rendez-vous ?",
    options: [
      "Je les respecte avec précision",
      "Je les respecte généralement avec quelques exceptions",
      "J’arrive parfois en retard sans le vouloir",
      "Je ne les considère pas comme très stricts",
    ],
    weights: {
      "Je les respecte avec précision": {'J': 2.0, 'BF_C': 2.0, 'HX_C': 2.0},
      "Je les respecte généralement avec quelques exceptions": {
        'J': 1.0,
        'BF_C': 1.0,
        'HX_C': 1.0,
      },
      "J’arrive parfois en retard sans le vouloir": {'P': 1.0},
      "Je ne les considère pas comme très stricts": {'P': 2.0, 'BF_N': 1.0},
    },
  ),
  PersonalityQuestion(
    id: 8,
    question: "Lorsque vous avez un objectif à long terme :",
    options: [
      "Vous établissez un plan clair et vous vous y tenez",
      "Vous commencez avec enthousiasme puis perdez en régularité",
      "Vous travaillez selon votre humeur",
      "Vous avez besoin de quelqu’un pour vous motiver",
    ],
    weights: {
      "Vous établissez un plan clair et vous vous y tenez": {
        'J': 2.0,
        'BF_C': 2.0,
        'HX_C': 2.0,
      },
      "Vous commencez avec enthousiasme puis perdez en régularité": {
        'P': 2.0,
        'N': 1.0,
      },
      "Vous travaillez selon votre humeur": {
        'P': 2.0,
        'F': 1.0,
        'BF_N': 1.0,
        'HX_E': 1.0,
      },
      "Vous avez besoin de quelqu’un pour vous motiver": {'E': 1.0, 'P': 1.0},
    },
  ),
  PersonalityQuestion(
    id: 9,
    question: "Comment réagissez-vous face au désordre ?",
    options: [
      "Cela me dérange et j’essaie d’y remédier",
      "Je le tolère s’il n’a pas d’impact",
      "Je ne le remarque pas vraiment",
      "Cela me gêne mais je n’agis pas",
    ],
    weights: {
      "Cela me dérange et j’essaie d’y remédier": {
        'J': 2.0,
        'S': 1.0,
        'BF_C': 2.0,
        'HX_C': 2.0,
      },
      "Je le tolère s’il n’a pas d’impact": {'P': 1.0, 'T': 1.0},
      "Je ne le remarque pas vraiment": {'N': 2.0, 'P': 2.0},
      "Cela me gêne mais je n’agis pas": {'P': 1.0, 'BF_N': 1.0},
    },
  ),

  // --- Axe 4 : Ouverture et flexibilité mentale ---
  PersonalityQuestion(
    id: 10,
    question: "Lorsque vous entendez une idée qui contredit vos croyances :",
    options: [
      "Je la rejette directement",
      "J’écoute puis j’évalue",
      "Je suis curieux(se) d’en connaître les détails",
      "Je l’accepte facilement",
    ],
    weights: {
      "Je la rejette directement": {'S': 2.0, 'J': 2.0},
      "J’écoute puis j’évalue": {'T': 2.0, 'BF_O': 1.0, 'HX_O': 1.0},
      "Je suis curieux(se) d’en connaître les détails": {
        'N': 2.0,
        'BF_O': 2.0,
        'HX_O': 2.0,
      },
      "Je l’accepte facilement": {'F': 1.0, 'P': 1.0, 'BF_A': 1.0, 'HX_A': 1.0},
    },
  ),
  PersonalityQuestion(
    id: 11,
    question: "Vous penchez plutôt vers :",
    options: [
      "La routine et la stabilité",
      "Le changement réfléchi",
      "L’expérimentation et l’aventure",
      "La diversité selon la situation",
    ],
    weights: {
      "La routine et la stabilité": {'S': 2.0, 'J': 2.0},
      "Le changement réfléchi": {'N': 1.0, 'J': 1.0, 'T': 1.0},
      "L’expérimentation et l’aventure": {
        'N': 2.0,
        'P': 2.0,
        'BF_O': 2.0,
        'HX_O': 2.0,
      },
      "La diversité selon la situation": {'P': 2.0, 'E': 1.0},
    },
  ),

  // --- Axe 5 : Amabilité et empathie ---
  PersonalityQuestion(
    id: 12,
    question: "Si quelqu’un vous fait du tort, que faites-vous ?",
    options: [
      "Je le confronte directement",
      "Je pardonne rapidement",
      "J’ignore mais je n’oublie pas",
      "Je m’éloigne",
    ],
    weights: {
      "Je le confronte directement": {'T': 2.0, 'E': 2.0},
      "Je pardonne rapidement": {'F': 2.0, 'BF_A': 2.0, 'HX_A': 2.0},
      "J’ignore mais je n’oublie pas": {'I': 2.0, 'T': 1.0},
      "Je m’éloigne": {'I': 2.0, 'F': 1.0},
    },
  ),
  PersonalityQuestion(
    id: 13,
    question: "Lorsqu’une personne a besoin d’aide :",
    options: [
      "J’aide immédiatement même si cela me fatigue",
      "J’aide si la demande est raisonnable",
      "J’aide uniquement les proches",
      "Je préfère ne pas intervenir",
    ],
    weights: {
      "J’aide immédiatement même si cela me fatigue": {
        'F': 2.0,
        'BF_A': 2.0,
        'HX_A': 2.0,
      },
      "J’aide si la demande est raisonnable": {'T': 2.0, 'J': 1.0},
      "J’aide uniquement les proches": {'S': 1.0, 'I': 1.0},
      "Je préfère ne pas intervenir": {'T': 2.0, 'I': 1.0},
    },
  ),

  // --- Axe 6 : Honnêteté – Humilité ---
  PersonalityQuestion(
    id: 14,
    question:
        "Si vous avez l’occasion de gagner sans que personne ne le remarque :",
    options: [
      "Je refuse totalement",
      "J’hésite puis je refuse",
      "Je justifie selon les circonstances",
      "J’en profite",
    ],
    weights: {
      "Je refuse totalement": {'H': 2.0, 'J': 1.0, 'BF_C': 1.0, 'HX_C': 1.0},
      "J’hésite puis je refuse": {'H': 1.0, 'F': 1.0},
      "Je justifie selon les circonstances": {'P': 1.0, 'N': 1.0},
      "J’en profite": {'T': 1.0, 'P': 1.0},
    },
  ),
  PersonalityQuestion(
    id: 15,
    question: "Comment vous voyez-vous par rapport aux autres ?",
    options: [
      "Je ne me considère pas supérieur(e)",
      "Je crois que chacun a sa valeur",
      "Je me considère meilleur(e) dans plusieurs aspects",
      "J’aime être en position de supériorité",
    ],
    weights: {
      "Je ne me considère pas supérieur(e)": {
        'H': 2.0,
        'BF_A': 1.0,
        'HX_A': 1.0,
      },
      "Je crois que chacun a sa valeur": {
        'H': 1.0,
        'F': 2.0,
        'BF_A': 2.0,
        'HX_A': 2.0,
      },
      "Je me considère meilleur(e) dans plusieurs aspects": {
        'T': 1.0,
        'E': 1.0,
      },
      "J’aime être en position de supériorité": {'T': 2.0, 'E': 2.0, 'J': 1.0},
    },
  ),
  PersonalityQuestion(
    id: 16,
    question: "Lorsque vous accomplissez une réussite :",
    options: [
      "Je l’attribue au travail collectif",
      "Je ressens de la fierté sans exagération",
      "J’aime que les autres le sachent",
      "Je considère que c’est pleinement mérité",
    ],
    weights: {
      "Je l’attribue au travail collectif": {
        'H': 2.0,
        'F': 2.0,
        'BF_A': 2.0,
        'HX_A': 2.0,
      },
      "Je ressens de la fierté sans exagération": {'H': 1.0, 'T': 1.0},
      "J’aime que les autres le sachent": {'E': 2.0, 'X': 2.0},
      "Je considère que c’est pleinement mérité": {'T': 2.0, 'J': 1.0},
    },
  ),

  // --- Axe 7 : Stabilité émotionnelle et gestion des émotions ---
  PersonalityQuestion(
    id: 17,
    question: "Face au stress :",
    options: [
      "Je reste calme",
      "Je m’inquiète mais je me contrôle",
      "Je me stresse rapidement",
      "Cela se reflète dans mon comportement",
    ],
    weights: {
      "Je reste calme": {'T': 2.0},
      "Je m’inquiète mais je me contrôle": {'J': 2.0},
      "Je me stresse rapidement": {'F': 1.0, 'BF_N': 2.0, 'HX_E': 2.0},
      "Cela se reflète dans mon comportement": {
        'P': 1.0,
        'BF_N': 2.0,
        'HX_E': 2.0,
      },
    },
  ),
  PersonalityQuestion(
    id: 18,
    question: "Comment gérez-vous l’échec ?",
    options: [
      "J’en tire immédiatement des leçons",
      "J’ai besoin de temps puis je repars",
      "Je me blâme beaucoup",
      "Je perds la motivation",
    ],
    weights: {
      "J’en tire immédiatement des leçons": {
        'T': 2.0,
        'J': 2.0,
        'BF_C': 1.0,
        'HX_C': 1.0,
      },
      "J’ai besoin de temps puis je repars": {'F': 1.0, 'I': 1.0},
      "Je me blâme beaucoup": {'BF_N': 2.0, 'HX_E': 2.0},
      "Je perds la motivation": {'P': 1.0, 'BF_N': 2.0, 'HX_E': 2.0},
    },
  ),

  // --- Question 19 : Rapport au contrôle et à la responsabilité ---
  PersonalityQuestion(
    id: 19,
    question:
        "Si vous êtes dans une situation où la décision finale vous revient et affecte les autres, votre réaction la plus proche est :",
    options: [
      "Je me sens à l’aise et j’assume la responsabilité avec confiance",
      "J’accepte la responsabilité mais avec hésitation",
      "Je préfère partager la décision avec les autres",
      "Je me sens mal à l’aise et j’aurais préféré ne pas être responsable",
    ],
    weights: {
      "Je me sens à l’aise et j’assume la responsabilité avec confiance": {
        'E': 2.0,
        'T': 2.0,
        'J': 1.0,
      },
      "J’accepte la responsabilité mais avec hésitation": {'I': 1.0, 'F': 1.0},
      "Je préfère partager la décision avec les autres": {
        'F': 2.0,
        'BF_A': 1.0,
        'HX_A': 1.0,
      },
      "Je me sens mal à l’aise et j’aurais préféré ne pas être responsable": {
        'I': 2.0,
        'BF_N': 2.0,
        'HX_E': 2.0,
      },
    },
  ),

  // --- Question 20 : Motivation interne principale ---
  PersonalityQuestion(
    id: 20,
    question:
        "Ce qui vous motive le plus à persévérer et à faire des efforts est :",
    options: [
      "Le sentiment d’accomplissement personnel",
      "La reconnaissance des autres",
      "Le respect des valeurs et des principes",
      "Éviter l’échec ou la déception",
    ],
    weights: {
      "Le sentiment d’accomplissement personnel": {
        'I': 1.0,
        'T': 1.0,
        'BF_C': 1.0,
        'HX_C': 1.0,
      },
      "La reconnaissance des autres": {'E': 2.0, 'X': 2.0, 'F': 1.0},
      "Le respect des valeurs et des principes": {'J': 2.0, 'H': 2.0, 'F': 1.0},
      "Éviter l’échec ou la déception": {'BF_N': 2.0, 'HX_E': 2.0, 'J': 1.0},
    },
  ),
];
