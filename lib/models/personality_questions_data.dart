import 'personality_test.dart';

final List<PersonalityQuestion> hundredQuestions = [
  // PARTIE 1 : ÉNERGIE ET DYNAMIQUE SOCIALE
  PersonalityQuestion(
    id: 1,
    question: "Lors d'un événement où vous ne connaissez personne, vous avez tendance à :",
    options: [
      "Aborder spontanément des groupes pour vous présenter.",
      "Attendre près du buffet ou du bar que quelqu'un vous parle.",
      "Trouver une seule personne isolée et discuter longuement avec elle.",
      "Écourter votre présence car l'exercice vous draine rapidement."
    ],
    localizedQuestion: {
      'en': "At an event where you don't know anyone, you tend to:",
      'es': "En un evento donde no conoces a nadie, sueles:",
      'de': "Bei einer Veranstaltung, bei der du niemanden kennst, neigst du dazu:",
      'ar': "في حدث لا تعرف فيه أحدا، تميل إلى:"
    },
    localizedOptions: {
      'en': [
        "Spontaneously approach groups to introduce yourself.",
        "Wait near the buffet or bar for someone to talk to you.",
        "Find a single isolated person and talk for a long time.",
        "Shorten your presence because the exercise drains you quickly."
      ],
      'es': [
        "Acercarte espontáneamente a los grupos para presentarte.",
        "Esperar cerca del buffet o la barra a que alguien te hable.",
        "Encontrar a una sola persona aislada y conversar largo tiempo.",
        "Acortar tu presencia porque el ejercicio te agota rápidamente."
      ],
      'de': [
        "Spontan auf Gruppen zugehen, um dich vorzustellen.",
        "In der Nähe des Buffets oder der Bar warten, bis dich jemand anspricht.",
        "Eine einzelne isolierte Person finden und lange mit ihr plaudern.",
        "Deinen Aufenthalt verkürzen, da dich die Übung schnell auslaugt."
      ],
      'ar': [
        "الاقتراب تلقائيا من المجموعات لتقديم نفسك.",
        "الانتظار بالقرب من البوفيه أو البار حتى يتحدث إليك شخص ما.",
        "البحث عن شخص معزول والتحدث معه لفترة طويلة.",
        "تقصير مدة حضورك لأن التمرين يستنزفك بسرعة."
      ]
    },
    weights: {
      '0': {'E': 2.0, 'BF_E': 2.0, 'X': 2.0},
      '1': {'I': 1.0, 'BF_E': -1.0, 'X': -1.0},
      '2': {'I': 1.0, 'F': 1.0, 'BF_E': -0.5, 'BF_A': 1.0, 'X': -0.5},
      '3': {'I': 2.0, 'BF_E': -2.0, 'X': -2.0}
    }
  ),
  PersonalityQuestion(
    id: 2,
    question: "Comment préférez-vous recharger vos batteries après une semaine épuisante ?",
    options: [
      "En sortant dans un endroit très animé avec beaucoup d'amis.",
      "En organisant un petit dîner calme avec 2 ou 3 proches.",
      "En restant seul chez vous avec un bon livre, film ou jeu vidéo.",
      "En faisant une activité sportive solitaire en pleine nature."
    ],
    localizedQuestion: {
      'en': "How do you prefer to recharge your batteries after an exhausting week?",
      'es': "¿Cómo prefieres recargar pilas tras una semana agotadora?",
      'de': "Wie lädst du deine Batterien nach einer anstrengenden Woche am liebsten wieder auf?",
      'ar': "كيف تفضل شحن طاقاتك بعد أسبوع مرهق؟"
    },
    localizedOptions: {
      'en': [
        "By going out to a very lively place with many friends.",
        "By organizing a small quiet dinner with 2 or 3 loved ones.",
        "By staying home alone with a good book, movie, or game.",
        "By doing a solitary sport in nature."
      ],
      'es': [
        "Saliendo a un lugar muy animado con muchos amigos.",
        "Organizando una cena pequeña y tranquila con 2 o 3 allegados.",
        "Quedándote solo en casa con un buen libro, película o videojuego.",
        "Haciendo una actividad deportiva en solitario en plena naturaleza."
      ],
      'de': [
        "Indem du an einen lebhaften Ort mit vielen Freunden gehst.",
        "Indem du ein kleines, ruhiges Abendessen mit 2-3 engen Freunden organisierst.",
        "Indem du allein zu Hause bleibst mit einem guten Buch, Film oder Videospiel.",
        "Indem du eine einsame sportliche Aktivität in der Natur ausübst."
      ],
      'ar': [
        "بالخروج إلى مكان حيوي للغاية مع الكثير من الأصدقاء.",
        "بتنظيم عشاء هادئ صغير مع 2 أو 3 من المقربين.",
        "بالبقاء بمفردك في المنزل مع كتاب جيد، فيلم أو لعبة فيديو.",
        "بالقيام بنشاط رياضي منفرد في الطبيعة."
      ]
    },
    weights: {
      '0': {'E': 2.0, 'BF_E': 2.0, 'X': 2.0},
      '1': {'I': 0.5, 'E': 0.5, 'BF_E': 0.5, 'X': 0.5},
      '2': {'I': 2.0, 'BF_E': -2.0, 'X': -2.0},
      '3': {'I': 1.5, 'S': 1.0, 'BF_E': -1.5, 'X': -1.0}
    }
  ),
  PersonalityQuestion(
    id: 3,
    question: "Dans une conversation de groupe, quel est votre rôle naturel ?",
    options: [
      "Je mène la discussion et je lance les sujets.",
      "J'anime par des blagues et des anecdotes.",
      "J'écoute activement et n'interviens que si j'ai une expertise.",
      "J'observe silencieusement la dynamique des autres."
    ],
    localizedQuestion: {
      'en': "In a group conversation, what is your natural role?",
      'es': "En una conversación de grupo, ¿cuál es tu papel natural?",
      'de': "Welche Rolle nimmst du natürlicherweise in einer Gruppengespräch ein?",
      'ar': "في محادثة جماعية، ما هو دورك الطبيعي؟"
    },
    localizedOptions: {
      'en': [
        "I lead the discussion and start subjects.",
        "I entertain with jokes and anecdotes.",
        "I listen actively and only intervene if I have expertise.",
        "I silently observe the dynamics of others."
      ],
      'es': [
        "Lidero la discusión y planteo los temas.",
        "Animo con bromas y anécdotas.",
        "Escucho activamente y solo intervengo si tengo conocimientos.",
        "Observo silenciosamente la dinámica de los demás."
      ],
      'de': [
        "Ich leite die Diskussion und bringe Themen ein.",
        "Ich unterhalte mit Witzen und Anekdoten.",
        "Ich höre aktiv zu und greife nur ein, wenn ich Fachwissen habe.",
        "Ich beobachte schweigend die Gruppendynamik."
      ],
      'ar': [
        "أقود المناقشة وأطرح المواضيع.",
        "أقوم بالترفيه من خلال النكات والقصص.",
        "أستمع بنشاط ولا أتدخل إلا إذا كان لدي خبرة.",
        "أراقب بصمت ديناميكيات الآخرين."
      ]
    },
    weights: {
      '0': {'E': 1.5, 'J': 0.5, 'BF_E': 1.5, 'X': 1.5},
      '1': {'E': 2.0, 'P': 1.0, 'BF_E': 2.0, 'X': 1.5},
      '2': {'I': 1.0, 'T': 1.0, 'BF_E': -1.0, 'BF_C': 1.0, 'X': -1.0},
      '3': {'I': 2.0, 'BF_E': -2.0, 'X': -2.0}
    }
  ),
  PersonalityQuestion(
    id: 4,
    question: "Face à un silence prolongé dans une conversation avec une connaissance :",
    options: [
      "Je me sens mal à l'aise et je meuble avec n'importe quel sujet.",
      "Je pose une question ouverte pour relancer.",
      "J'apprécie ce silence s'il est confortable.",
      "Je n'y prête même pas attention, perdu dans mes pensées."
    ],
    localizedQuestion: {
      'en': "When faced with a prolonged silence in a conversation with an acquaintance:",
      'es': "Ante un silencio prolongado en una conversación con un conocido:",
      'de': "Bei längerem Schweigen in einem Gespräch mit einem Bekannten:",
      'ar': "عند مواجهة صمت طويل في محادثة مع أحد المعارف:"
    },
    localizedOptions: {
      'en': [
        "I feel uncomfortable and fill it with any topic.",
        "I ask an open question to restart the conversation.",
        "I appreciate this silence if it is comfortable.",
        "I don't even pay attention, lost in my thoughts."
      ],
      'es': [
        "Me siento incómodo y relleno con cualquier tema.",
        "Hago una pregunta abierta para reiniciar.",
        "Aprecio este silencio si es cómodo.",
        "Ni siquiera le presto atención, perdido en mis pensamientos."
      ],
      'de': [
        "Ich fühle mich unwohl und fülle es mit irgendeinem Thema.",
        "Ich stelle eine offene Frage, um das Gespräch wieder in Gang zu bringen.",
        "Ich genieße dieses Schweigen, wenn es angenehm ist.",
        "Ich achte gar nicht darauf, verloren in meinen Gedanken."
      ],
      'ar': [
        "أشعر بعدم الارتياح وأملأه بأي موضوع.",
        "أطرح سؤالاً مفتوحاً لاستئناف الحديث.",
        "أقدر هذا الصمت إذا كان مريحاً.",
        "لا أعيره اهتماماً، غارقاً في أفكاري."
      ]
    },
    weights: {
      '0': {'E': 1.0, 'BF_E': 1.0, 'BF_N': 1.0, 'X': 1.0, 'HX_E': 1.0},
      '1': {'E': 1.0, 'J': 1.0, 'BF_E': 1.0, 'BF_A': 0.5, 'X': 1.0},
      '2': {'I': 1.5, 'BF_E': -1.0, 'X': -1.0},
      '3': {'I': 1.5, 'N': 1.0, 'BF_E': -1.0, 'BF_O': 1.0, 'X': -1.0}
    }
  ),
  PersonalityQuestion(
    id: 5,
    question: "Votre téléphone sonne et c'est un numéro inconnu :",
    options: [
      "Je décroche immédiatement, curieux de savoir qui c'est.",
      "Je réponds de manière professionnelle.",
      "Je laisse sonner pour voir s'ils laissent un message vocal.",
      "Je rejette l'appel ou je mets en silencieux, je déteste être interrompu."
    ],
    localizedQuestion: {
      'en': "Your phone rings and it's an unknown number:",
      'es': "Suena tu teléfono y es un número desconocido:",
      'de': "Dein Telefon klingelt und es ist eine unbekannte Nummer:",
      'ar': "يرن هاتفك وهو رقم غير معروف:"
    },
    localizedOptions: {
      'en': [
        "I pick up immediately, curious to know who it is.",
        "I answer professionally.",
        "I let it ring to see if they leave a voicemail.",
        "I reject the call or silence it, I hate being interrupted."
      ],
      'es': [
        "Respondo de inmediato, curioso por saber quién es.",
        "Respondo profesionalmente.",
        "Dejo que suene para ver si dejan un mensaje de voz.",
        "Rechazo la llamada o silencio, odio ser interrumpido."
      ],
      'de': [
        "Ich nehme sofort ab, neugierig, wer es ist.",
        "Ich antworte professionell.",
        "Ich lasse es klingeln, um zu sehen, ob eine Nachricht hinterlassen wird.",
        "Ich weise den Anruf ab oder schalte auf lautlos, ich hasse Unterbrechungen."
      ],
      'ar': [
        "أرد فوراً، فضولاً لمعرفة من المتصل.",
        "أجيب بطريقة احترافية.",
        "أتركه يرن لأرى ما إذا كانوا سيتركون رسالة صوتية.",
        "أرفض المكالمة أو أصمتها، أكره أن يتم مقاطعتي."
      ]
    },
    weights: {
      '0': {'E': 1.0, 'P': 1.0, 'BF_E': 1.0, 'BF_O': 0.5, 'X': 1.0},
      '1': {'J': 1.0, 'T': 1.0, 'BF_C': 1.0, 'HX_C': 1.0},
      '2': {'I': 1.0, 'J': 1.0, 'BF_C': 0.5, 'BF_N': 0.5, 'HX_E': 0.5},
      '3': {'I': 2.0, 'BF_E': -1.5, 'BF_A': -1.0, 'X': -1.5}
    }
  ),
  PersonalityQuestion(
    id: 6,
    question: "Lorsqu'il s'agit de travailler en espace ouvert (Open Space) :",
    options: [
      "J'adore, l'énergie des autres me stimule.",
      "C'est pratique pour collaborer, mais je mets parfois un casque.",
      "Je tolère, mais je suis souvent distrait et épuisé.",
      "Je déteste, mon efficacité chute drastiquement sans mon propre espace."
    ],
    localizedQuestion: {
      'en': "When it comes to working in an open space (Open Office):",
      'es': "Cuando se trata de trabajar en un espacio abierto (Open Office):",
      'de': "Was die Arbeit im Großraumbüro (Open Space) betrifft:",
      'ar': "عندما يتعلق الأمر بالعمل في مساحة مفتوحة (مكتب مفتوح):"
    },
    localizedOptions: {
      'en': [
        "I love it, the energy of others stimulates me.",
        "It's practical for collaborating, but I sometimes wear headphones.",
        "I tolerate it, but I'm often distracted and exhausted.",
        "I hate it, my efficiency drops drastically without my own space."
      ],
      'es': [
        "Me encanta, la energía de los demás me estimula.",
        "Es práctico para colaborar, pero a veces me pongo auriculares.",
        "Lo tolero, pero a menudo me distraigo y me agoto.",
        "Lo detesto, mi eficiencia cae drásticamente sin mi propio espacio."
      ],
      'de': [
        "Ich liebe es, die Energie der anderen stimuliert mich.",
        "Es ist praktisch für die Zusammenarbeit, aber ich trage manchmal Kopfhörer.",
        "Ich toleriere es, bin aber oft abgelenkt und erschöpft.",
        "Ich hasse es, meine Effizienz sinkt ohne meinen eigenen Raum drastisch."
      ],
      'ar': [
        "أحبه، فطاقة الآخرين تحفزني.",
        "إنه عملي للتعاون، لكني أحياناً أضع سماعات الرأس.",
        "أتحمله، لكني غالباً ما أكون متشتتاً ومرهقاً.",
        "أكرهه، فكفاءتي تنخفض بشكل كبير بدون مساحتي الخاصة."
      ]
    },
    weights: {
      '0': {'E': 2.0, 'BF_E': 2.0, 'X': 2.0},
      '1': {'E': 0.5, 'I': 0.5, 'BF_E': 0.5, 'X': 0.5},
      '2': {'I': 1.0, 'N': 1.0, 'BF_E': -1.0, 'BF_N': 1.0, 'X': -1.0, 'HX_E': 1.0},
      '3': {'I': 2.0, 'BF_E': -2.0, 'BF_C': 1.0, 'X': -2.0}
    }
  ),
  PersonalityQuestion(
    id: 7,
    question: "Comment célébrez-vous une grande réussite personnelle ?",
    options: [
      "J'organise une grande fête avec tout mon entourage.",
      "J'offre un verre ou un resto à mes meilleurs amis.",
      "Je me fais un beau cadeau à moi-même en privé.",
      "Je passe simplement à l'objectif suivant avec satisfaction intérieure."
    ],
    localizedQuestion: {
      'en': "How do you celebrate a major personal achievement?",
      'es': "¿Cómo celebras un gran logro personal?",
      'de': "Wie feierst du einen großen persönlichen Erfolg?",
      'ar': "كيف تحتفل بإنجاز شخصي كبير؟"
    },
    localizedOptions: {
      'en': [
        "I organize a big party with everyone I know.",
        "I treat my best friends to a drink or restaurant.",
        "I give myself a nice gift in private.",
        "I simply move on to the next goal with inner satisfaction."
      ],
      'es': [
        "Organizo una gran fiesta con todos mis conocidos.",
        "Invito a mis mejores amigos a una copa o un restaurante.",
        "Me hago un buen regalo a mí mismo en privado.",
        "Simplemente paso al siguiente objetivo con satisfacción interior."
      ],
      'de': [
        "Ich organisiere eine große Party mit meinem ganzen Umfeld.",
        "Ich lade meine besten Freunde zu einem Drink oder ins Restaurant ein.",
        "Ich mache mir privat selbst ein schönes Geschenk.",
        "Ich gehe einfach mit innerer Zufriedenheit zum nächsten Ziel über."
      ],
      'ar': [
        "أنظم حفلة كبيرة مع كل من أعرفهم.",
        "أدعو أصدقائي المقربين لتناول مشروب أو في مطعم.",
        "أقدم لنفسي هدية جميلة على انفراد.",
        "أنتقل ببساطة إلى الهدف التالي برضا داخلي."
      ]
    },
    weights: {
      '0': {'E': 2.0, 'BF_E': 2.0, 'X': 2.0},
      '1': {'E': 1.0, 'F': 1.0, 'BF_E': 1.0, 'BF_A': 1.0, 'X': 1.0},
      '2': {'I': 1.0, 'S': 1.0, 'BF_E': -1.0, 'X': -1.0},
      '3': {'I': 1.5, 'T': 1.0, 'J': 1.0, 'BF_C': 1.5, 'BF_E': -1.0, 'HX_C': 1.5}
    }
  ),
  PersonalityQuestion(
    id: 8,
    question: "Si vous deviez passer un mois entier sans interactions sociales physiques :",
    options: [
      "Je deviendrais fou ou profondément déprimé.",
      "Ce serait dur, je passerais mes journées en appel vidéo.",
      "J'en profiterais pour avancer sur mes projets personnels.",
      "Ce serait le paradis, j'adore la tranquillité absolue."
    ],
    localizedQuestion: {
      'en': "If you had to spend an entire month without physical social interactions:",
      'es': "Si tuvieras que pasar un mes entero sin interacciones sociales físicas:",
      'de': "Wenn du einen ganzen Monat ohne physische soziale Interaktionen verbringen müsstest:",
      'ar': "إذا كان عليك قضاء شهر كامل دون تفاعلات اجتماعية جسدية:"
    },
    localizedOptions: {
      'en': [
        "I would go crazy or become deeply depressed.",
        "It would be hard, I would spend my days on video calls.",
        "I would take advantage of it to advance my personal projects.",
        "It would be heaven, I love absolute tranquility."
      ],
      'es': [
        "Me volvería loco o me deprimiría profundamente.",
        "Sería duro, pasaría mis días en videollamadas.",
        "Aprovecharía para avanzar en mis proyectos personales.",
        "Sería el paraíso, adoro la tranquilidad absoluta."
      ],
      'de': [
        "Ich würde verrückt oder zutiefst deprimiert werden.",
        "Es wäre hart, ich würde meine Tage mit Videoanrufen verbringen.",
        "Ich würde es nutzen, um an meinen persönlichen Projekten zu arbeiten.",
        "Es wäre das Paradies, ich liebe absolute Ruhe."
      ],
      'ar': [
        "سأصاب بالجنون أو الاكتئاب الشديد.",
        "سيكون الأمر صعباً، سأقضي أيامي في مكالمات الفيديو.",
        "سأستغل ذلك للتقدم في مشاريعي الشخصية.",
        "سيكون الأمر بمثابة الجنة، فأنا أعشق الهدوء المطلق."
      ]
    },
    weights: {
      '0': {'E': 2.0, 'BF_E': 2.0, 'BF_N': 1.0, 'X': 2.0, 'HX_E': 1.0},
      '1': {'E': 1.5, 'BF_E': 1.5, 'X': 1.5},
      '2': {'I': 1.0, 'T': 1.0, 'BF_E': -1.0, 'BF_C': 1.0, 'X': -1.0, 'HX_C': 1.0},
      '3': {'I': 2.0, 'BF_E': -2.0, 'X': -2.0}
    }
  ),
  PersonalityQuestion(
    id: 9,
    question: "Le concept de \"réseautage\" (Networking) professionnel vous évoque :",
    options: [
      "Une opportunité excitante de découvrir de nouvelles personnes.",
      "Un mal nécessaire que j'exécute de façon stratégique.",
      "Un exercice superficiel que je trouve malaisant.",
      "Une épreuve épuisante que j'évite à tout prix."
    ],
    localizedQuestion: {
      'en': "The concept of professional \"networking\" evokes for you:",
      'es': "El concepto de \"networking\" profesional te evoca:",
      'de': "Das Konzept des beruflichen \"Networking\" erinnert dich an:",
      'ar': "مفهوم \"التواصل\" (Networking) المهني يثير بالنسبة لك:"
    },
    localizedOptions: {
      'en': [
        "An exciting opportunity to discover new people.",
        "A necessary evil that I execute strategically.",
        "A superficial exercise that I find awkward.",
        "An exhausting ordeal that I avoid at all costs."
      ],
      'es': [
        "Una oportunidad emocionante de descubrir gente nueva.",
        "Un mal necesario que ejecuto estratégicamente.",
        "Un ejercicio superficial que me resulta incómodo.",
        "Una prueba agotadora que evito a toda costa."
      ],
      'de': [
        "Eine spannende Gelegenheit, neue Leute kennenzulernen.",
        "Ein notwendiges Übel, das ich strategisch angehe.",
        "Eine oberflächliche Übung, die ich unangenehm finde.",
        "Eine erschöpfende Qual, die ich um jeden Preis vermeide."
      ],
      'ar': [
        "فرصة مثيرة لاكتشاف أشخاص جدد.",
        "شر لا بد منه أنفذه بشكل استراتيجي.",
        "تمرين سطحي أجد أنه محرج.",
        "محنة مرهقة أتجنبها بأي ثمن."
      ]
    },
    weights: {
      '0': {'E': 1.5, 'N': 1.0, 'BF_E': 1.5, 'BF_O': 1.0, 'X': 1.5},
      '1': {'T': 1.0, 'J': 1.0, 'BF_C': 1.0, 'HX_C': 1.0},
      '2': {'I': 1.5, 'F': 1.0, 'BF_E': -1.0, 'BF_A': 0.5, 'H': 1.0, 'X': -1.0},
      '3': {'I': 2.0, 'BF_E': -2.0, 'X': -2.0}
    }
  ),
  PersonalityQuestion(
    id: 10,
    question: "Face à une personne très bavarde et envahissante :",
    options: [
      "J'entre dans son jeu et parle autant qu'elle.",
      "Je l'écoute poliment en hochant la tête, sans l'interrompre.",
      "Je recadre poliment mais fermement la discussion.",
      "Je cherche une excuse immédiate pour m'échapper."
    ],
    localizedQuestion: {
      'en': "When faced with a very talkative and invasive person:",
      'es': "Frente a una persona muy habladora e invasiva:",
      'de': "Gegenüber einer sehr gesprächigen und aufdringlichen Person:",
      'ar': "عند مواجهة شخص كثير الكلام واقتحامي:"
    },
    localizedOptions: {
      'en': [
        "I join in and talk as much as they do.",
        "I listen politely, nodding, without interrupting.",
        "I politely but firmly refocus the discussion.",
        "I look for an immediate excuse to escape."
      ],
      'es': [
        "Entro en su juego y hablo tanto como ella.",
        "Escucho educadamente asintiendo, sin interrumpir.",
        "Reencuadro educada pero firmemente la discusión.",
        "Busco una excusa inmediata para escapar."
      ],
      'de': [
        "Ich lasse mich darauf ein und rede genauso viel wie sie.",
        "Ich höre höflich zu und nicke, ohne zu unterbrechen.",
        "Ich lenke das Gespräch höflich, aber bestimmt um.",
        "Ich suche nach einer sofortigen Entschuldigung, um zu entkommen."
      ],
      'ar': [
        "أدخل في لعبتها وأتحدث بقدر ما تتحدث هي.",
        "أستمع بأدب واكتفي بالإيماء برأسي، دون مقاطعة.",
        "أعيد صياغة النقاش بأدب ولكن بحزم.",
        "أبحث عن عذر فوري للهروب."
      ]
    },
    weights: {
      '0': {'E': 1.5, 'BF_E': 1.5, 'X': 1.5},
      '1': {'I': 1.0, 'F': 1.0, 'BF_A': 1.5, 'HX_A': 1.5},
      '2': {'T': 1.5, 'J': 1.0, 'BF_A': -1.0, 'BF_C': 1.0, 'HX_A': -1.0},
      '3': {'I': 1.5, 'BF_E': -1.0, 'BF_A': -0.5, 'X': -1.0}
    }
  ),
  // PARTIE 2 : TRAITEMENT DE L'INFORMATION ET OUVERTURE
  PersonalityQuestion(
    id: 11,
    question: "Quand vous apprenez à utiliser un nouveau logiciel complexe :",
    options: [
      "Je lis attentivement le manuel ou le tutoriel complet avant de cliquer.",
      "Je suis les étapes pas-à-pas en même temps que je pratique.",
      "Je clique partout pour comprendre intuitivement l'interface.",
      "Je cherche un moyen de le détourner pour un usage inédit."
    ],
    localizedQuestion: {
      'en': "When you learn to use a new complex software:",
      'es': "Cuando aprendes a usar un nuevo software complejo:",
      'de': "Wenn du lernst, eine neue komplexe Software zu bedienen:",
      'ar': "عندما تتعلم استخدام برنامج معقد جديد:"
    },
    localizedOptions: {
      'en': [
        "I carefully read the full manual or tutorial before clicking.",
        "I follow the steps one by one while practicing.",
        "I click everywhere to intuitively understand the interface.",
        "I look for a way to use it in an unconventional way."
      ],
      'es': [
        "Leo atentamente el manual o el tutorial completo antes de hacer clic.",
        "Sigo los pasos uno a uno mientras practico.",
        "Hago clic en todas partes para entender intuitivamente la interfaz.",
        "Busco una manera de darle un uso inédito."
      ],
      'de': [
        "Ich lese sorgfältig das Handbuch oder das Tutorial, bevor ich klicke.",
        "Ich folge den Schritten nacheinander, während ich übe.",
        "Ich klicke überall hin, um die Benutzeroberfläche intuitiv zu verstehen.",
        "Ich suche nach einem Weg, es für einen völlig neuen Zweck zu nutzen."
      ],
      'ar': [
        "أقرأ بعناية الدليل الكامل أو البرنامج التعليمي قبل النقر.",
        "أتبع الخطوات واحدة تلو الأخرى أثناء التدريب.",
        "أنقر في كل مكان لفهم الواجهة بشكل حدسي.",
        "أبحث عن طريقة لاستخدامه بشكل غير تقليدي."
      ]
    },
    weights: {
      '0': {'S': 1.5, 'J': 1.0, 'BF_C': 1.5, 'HX_C': 1.5},
      '1': {'S': 1.0, 'BF_C': 1.0, 'HX_C': 1.0},
      '2': {'N': 1.5, 'P': 1.0, 'BF_O': 1.5, 'HX_O': 1.5},
      '3': {'N': 2.0, 'P': 1.0, 'BF_O': 2.0, 'HX_O': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 12,
    question: "Ce qui vous fascine le plus dans l'univers :",
    options: [
      "La beauté visuelle des étoiles et des planètes réelles.",
      "Les lois mathématiques précises qui régissent les orbites.",
      "L'immensité des possibilités et les théories sur les multivers.",
      "Ce que cela nous apprend sur la signification de l'existence humaine."
    ],
    localizedQuestion: {
      'en': "What fascinates you most about the universe:",
      'es': "Lo que más te fascina del universo:",
      'de': "Was dich am Universum am meisten fasziniert:",
      'ar': "أكثر ما يذهلك في الكون:"
    },
    localizedOptions: {
      'en': [
        "The visual beauty of real stars and planets.",
        "The precise mathematical laws governing orbits.",
        "The immensity of possibilities and theories on multiverses.",
        "What it teaches us about the meaning of human existence."
      ],
      'es': [
        "La belleza visual de las estrellas y los planetas reales.",
        "Las leyes matemáticas precisas que rigen las órbitas.",
        "La inmensidad de las posibilidades y teorías sobre los multiversos.",
        "Lo que nos enseña sobre el significado de la existencia humana."
      ],
      'de': [
        "Die visuelle Schönheit der echten Sterne und Planeten.",
        "Die präzisen mathematischen Gesetze, die die Umlaufbahnen regeln.",
        "Die Unermesslichkeit der Möglichkeiten und Theorien über Multiversen.",
        "Was es uns über die Bedeutung der menschlichen Existenz lehrt."
      ],
      'ar': [
        "الجمال البصري للنجوم والكواكب الحقيقية.",
        "القوانين الرياضية الدقيقة التي تحكم المدارات.",
        "ضخامة الاحتمالات والنظريات حول الأكوان المتعددة.",
        "ما يعلمه لنا عن معنى الوجود الإنساني."
      ]
    },
    weights: {
      '0': {'S': 1.5, 'F': 0.5, 'BF_O': 0.5, 'HX_O': 0.5},
      '1': {'S': 1.0, 'T': 1.0, 'BF_C': 1.0, 'HX_C': 1.0},
      '2': {'N': 2.0, 'BF_O': 2.0, 'HX_O': 2.0},
      '3': {'N': 1.5, 'F': 1.5, 'BF_O': 1.5, 'BF_A': 0.5, 'HX_O': 1.5}
    }
  ),
  PersonalityQuestion(
    id: 13,
    question: "Si vous deviez décrire une pomme à quelqu'un :",
    options: [
      "Fruit rond, rouge ou vert, croquant, légèrement acide.",
      "Un fruit commun contenant des pépins, souvent utilisé en tarte.",
      "Le symbole d'Isaac Newton ou du péché originel.",
      "Une explosion de saveur automnale qui rappelle l'enfance."
    ],
    localizedQuestion: {
      'en': "If you had to describe an apple to someone:",
      'es': "Si tuvieras que describir una manzana a alguien:",
      'de': "Wenn du jemandem einen Apfel beschreiben müsstest:",
      'ar': "إذا كان عليك وصف تفاحة لشخص ما:"
    },
    localizedOptions: {
      'en': [
        "Round fruit, red or green, crunchy, slightly acidic.",
        "A common fruit containing seeds, often used in pies.",
        "The symbol of Isaac Newton or original sin.",
        "An explosion of autumnal flavor that recalls childhood."
      ],
      'es': [
        "Fruto redondo, rojo o verde, crujiente, ligeramente ácido.",
        "Una fruta común que contiene pepitas, a menudo usada en tartas.",
        "El símbolo de Isaac Newton o del pecado original.",
        "Una explosión de sabor otoñal que recuerda a la infancia."
      ],
      'de': [
        "Runde Frucht, rot oder grün, knackig, leicht säuerlich.",
        "Eine gewöhnliche Frucht mit Kernen, oft für Kuchen verwendet.",
        "Das Symbol von Isaac Newton oder der Erbsünde.",
        "Eine herbstliche Geschmacksexplosion, die an die Kindheit erinnert."
      ],
      'ar': [
        "فاكهة مستديرة، حمراء أو خضراء، مقرمشة، حمضية قليلاً.",
        "فاكهة شائعة تحتوي على بذور، غالباً ما تستخدم في الفطائر.",
        "رمز إسحاق نيوتن أو الخطيئة الأصلية.",
        "انفجار من نكهة الخريف التي تذكر بالطفولة."
      ]
    },
    weights: {
      '0': {'S': 2.0, 'BF_O': -1.0, 'HX_O': -1.0},
      '1': {'S': 1.0, 'BF_O': -0.5, 'HX_O': -0.5},
      '2': {'N': 1.5, 'BF_O': 1.5, 'HX_O': 1.5},
      '3': {'N': 1.0, 'F': 1.0, 'BF_O': 1.0, 'BF_A': 0.5, 'HX_E': 0.5}
    }
  ),
  PersonalityQuestion(
    id: 14,
    question: "Quel type de livre ou de film vous attire le plus ?",
    options: [
      "Les documentaires historiques ou biographiques basés sur des faits.",
      "Les thrillers réalistes avec une logique implacable.",
      "La science-fiction ou la fantasy avec des mondes imaginaires complexes.",
      "Les drames psychologiques profonds et métaphoriques."
    ],
    localizedQuestion: {
      'en': "What type of book or movie attracts you most?",
      'es': "¿Qué tipo de libro o película te atrae más?",
      'de': "Welche Art von Buch oder Film zieht dich am meisten an?",
      'ar': "أي نوع من الكتب أو الأفلام يجذبك أكثر؟"
    },
    localizedOptions: {
      'en': [
        "Historical or biographical documentaries based on facts.",
        "Realistic thrillers with relentless logic.",
        "Science fiction or fantasy with complex imaginary worlds.",
        "Deep and metaphorical psychological dramas."
      ],
      'es': [
        "Documentales históricos o biográficos basados en hechos.",
        "Thrillers realistas con una lógica implacable.",
        "Ciencia ficción o fantasía con mundos imaginarios complejos.",
        "Dramas psicológicos profundos y metafóricos."
      ],
      'de': [
        "Historische oder biografische Dokumentationen basierend auf Fakten.",
        "Realistische Thriller mit unerbittlicher Logik.",
        "Science-Fiction oder Fantasy mit komplexen imaginären Welten.",
        "Tiefe und metaphorische psychologische Dramen."
      ],
      'ar': [
        "الأفلام الوثائقية التاريخية أو السير الذاتية القائمة على الحقائق.",
        "أفلام الإثارة الواقعية ذات المنطق القاسي.",
        "الخيال العلمي أو الفانتازيا مع عوالم خيالية معقدة.",
        "الدراما النفسية العميقة والمجازية."
      ]
    },
    weights: {
      '0': {'S': 1.5, 'BF_O': -0.5, 'HX_O': -0.5},
      '1': {'S': 1.0, 'T': 1.0, 'BF_C': 0.5, 'HX_C': 0.5},
      '2': {'N': 2.0, 'BF_O': 2.0, 'HX_O': 2.0},
      '3': {'N': 1.5, 'F': 1.0, 'BF_O': 1.5, 'BF_N': 0.5, 'HX_E': 1.0}
    }
  ),
  PersonalityQuestion(
    id: 15,
    question: "Face à un meuble en kit à assembler :",
    options: [
      "Je compte chaque vis et je suis le plan à la lettre.",
      "Je regarde vaguement le plan et j'y vais par logique.",
      "J'assemble les pièces au feeling sans regarder la notice.",
      "J'utilise les pièces pour construire un meuble totalement différent."
    ],
    localizedQuestion: {
      'en': "When faced with flat-pack furniture to assemble:",
      'es': "Frente a un mueble en kit para montar:",
      'de': "Gegenüber einem zerlegten Möbelstück zum Zusammenbauen:",
      'ar': "عند مواجهة أثاث يحتاج إلى تجميع:"
    },
    localizedOptions: {
      'en': [
        "I count every screw and follow the plan to the letter.",
        "I vaguely look at the plan and go by logic.",
        "I assemble the pieces by feeling without looking at the notice.",
        "I use the pieces to build a totally different piece of furniture."
      ],
      'es': [
        "Cuento cada tornillo y sigo el plano al pie de la letra.",
        "Miro vagamente el plano y voy por lógica.",
        "Monto las piezas por intuición sin mirar las instrucciones.",
        "Uso las piezas para construir un mueble totalmente diferente."
      ],
      'de': [
        "Ich zähle jede Schraube und folge dem Plan buchstabengetreu.",
        "Ich schaue mir den Plan vage an und gehe nach Logik vor.",
        "Ich baue die Teile nach Gefühl zusammen, ohne in die Anleitung zu schauen.",
        "Ich benutze die Teile, um ein völlig anderes Möbelstück zu bauen."
      ],
      'ar': [
        "أعد كل مسمار وأتبع المخطط بالحرف.",
        "أنظر بشكل غامض إلى المخطط وأتبع المنطق.",
        "أقوم بتجميع القطع بالشعور دون النظر إلى التعليمات.",
        "أستخدم القطع لبناء قطعة أثاث مختلفة تماماً."
      ]
    },
    weights: {
      '0': {'S': 2.0, 'J': 1.0, 'BF_C': 2.0, 'HX_C': 2.0},
      '1': {'S': 0.5, 'T': 1.0, 'BF_C': 0.5, 'HX_C': 0.5},
      '2': {'N': 1.5, 'P': 1.0, 'BF_O': 1.0, 'BF_C': -1.0, 'HX_C': -1.0},
      '3': {'N': 2.0, 'P': 2.0, 'BF_O': 2.0, 'BF_C': -1.5, 'HX_O': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 16,
    question: "Quand on vous explique une nouvelle idée abstraite :",
    options: [
      "J'ai besoin d'un exemple concret et réel pour la comprendre.",
      "Je l'évalue en fonction de son utilité pratique.",
      "Je la comprends rapidement et la relie à d'autres concepts.",
      "Je m'emballe pour l'idée même si elle est totalement irréalisable."
    ],
    weights: {
      '0': {'S': 2.0, 'BF_O': -1.5, 'HX_O': -1.5},
      '1': {'S': 1.0, 'T': 1.0, 'BF_O': -0.5, 'HX_O': -0.5},
      '2': {'N': 1.5, 'BF_O': 1.5, 'HX_O': 1.5},
      '3': {'N': 2.0, 'P': 1.0, 'BF_O': 2.0, 'HX_O': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 17,
    question: "En voyage, votre approche est plutôt :",
    options: [
      "Un itinéraire précis, tout est réservé à l'avance.",
      "Une liste d'incontournables, mais avec des temps libres.",
      "Arriver sur place et décider au jour le jour selon l'envie.",
      "Partir sans billet de retour à l'aventure totale."
    ],
    weights: {
      '0': {'J': 2.0, 'S': 1.0, 'BF_C': 2.0, 'HX_C': 2.0},
      '1': {'J': 1.0, 'P': 0.5, 'BF_C': 1.0, 'HX_C': 1.0},
      '2': {'P': 1.5, 'N': 1.0, 'BF_C': -1.5, 'BF_O': 1.0, 'HX_C': -1.5},
      '3': {'P': 2.0, 'N': 1.5, 'BF_O': 2.0, 'BF_C': -2.0, 'HX_O': 2.0, 'HX_C': -2.0}
    }
  ),
  PersonalityQuestion(
    id: 18,
    question: "Que pensez-vous de l'art contemporain extrêmement abstrait ?",
    options: [
      "C'est souvent n'importe quoi, je préfère l'art classique ou réaliste.",
      "Je respecte le travail, mais ça ne me touche pas particulièrement.",
      "C'est intéressant d'essayer d'y trouver un sens caché.",
      "C'est fascinant, l'absence de règles libère l'imagination."
    ],
    weights: {
      '0': {'S': 2.0, 'BF_O': -2.0, 'HX_O': -2.0},
      '1': {'S': 1.0, 'BF_O': -0.5, 'HX_O': -0.5},
      '2': {'N': 1.0, 'BF_O': 1.0, 'HX_O': 1.0},
      '3': {'N': 2.0, 'P': 1.0, 'BF_O': 2.0, 'HX_O': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 19,
    question: "Face à un texte contenant des métaphores complexes :",
    options: [
      "Je préférerais que l'auteur dise les choses directement et simplement.",
      "Je traduis mentalement en faits concrets pour comprendre.",
      "J'apprécie l'élégance poétique de l'image.",
      "Je m'inspire de ces métaphores pour créer mes propres interprétations."
    ],
    weights: {
      '0': {'S': 2.0, 'T': 1.0, 'BF_O': -1.5, 'HX_O': -1.5},
      '1': {'S': 1.0, 'BF_O': -0.5, 'HX_O': -0.5},
      '2': {'N': 1.0, 'F': 1.0, 'BF_O': 1.0, 'HX_O': 1.0},
      '3': {'N': 2.0, 'BF_O': 2.0, 'HX_O': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 20,
    question: "Votre mémoire fonctionne principalement par :",
    options: [
      "Souvenirs visuels précis ou faits chronologiques.",
      "Noms, dates et chiffres.",
      "Impressions globales et émotions ressenties.",
      "Concepts, idées ou schémas logiques."
    ],
    weights: {
      '0': {'S': 2.0, 'BF_O': -1.0, 'HX_O': -1.0},
      '1': {'S': 1.5, 'T': 1.0, 'BF_C': 1.0, 'HX_C': 1.0},
      '2': {'N': 1.0, 'F': 1.5, 'BF_O': 1.0, 'BF_N': 0.5, 'HX_E': 1.0},
      '3': {'N': 1.5, 'T': 1.0, 'BF_O': 1.5, 'HX_O': 1.5}
    }
  ),
  // PARTIE 3 : PRISE DE DÉCISION ET JUGEMENT
  PersonalityQuestion(
    id: 21,
    question: "Vous devez trancher un litige entre deux amis. Vous choisissez :",
    options: [
      "La personne qui a logiquement et factuellement raison.",
      "Un compromis où aucun des deux ne perd la face.",
      "Je refuse de m'en mêler pour préserver mes relations.",
      "Je pointe les torts des deux avec une objectivité stricte."
    ],
    weights: {
      '0': {'T': 2.0, 'BF_A': -1.0, 'HX_A': -1.0},
      '1': {'F': 1.5, 'BF_A': 1.5, 'HX_A': 1.5},
      '2': {'I': 1.0, 'F': 1.0, 'BF_N': 1.0, 'BF_A': 0.5, 'HX_E': 1.0},
      '3': {'T': 2.0, 'J': 1.0, 'BF_A': -1.5, 'HX_A': -1.5}
    }
  ),
  PersonalityQuestion(
    id: 22,
    question: "Au travail, on vous propose de licencier quelqu'un pour sauver l'entreprise :",
    options: [
      "Je le fais froidement, c'est nécessaire pour la survie globale.",
      "Je regarde les chiffres d'abord pour m'assurer qu'il n'y a pas d'autre issue.",
      "J'essaie de trouver un reclassement, même si ça coûte cher.",
      "Je suis incapable de le faire moi-même, je délègue cette tâche."
    ],
    weights: {
      '0': {'T': 2.0, 'BF_A': -1.5, 'HX_A': -1.5},
      '1': {'T': 1.0, 'J': 1.0, 'BF_C': 1.0, 'HX_C': 1.0},
      '2': {'F': 1.5, 'BF_A': 1.5, 'HX_A': 1.5},
      '3': {'F': 2.0, 'P': 1.0, 'BF_N': 1.5, 'BF_A': 1.0, 'HX_E': 1.5}
    }
  ),
  PersonalityQuestion(
    id: 23,
    question: "Quel est pour vous le pire défaut chez un leader ?",
    options: [
      "L'incompétence et le manque de rationalité.",
      "Le manque de vision à long terme.",
      "Le manque d'empathie et d'humanité.",
      "L'incapacité à prendre des décisions fermes."
    ],
    weights: {
      '0': {'T': 2.0, 'BF_C': 1.0, 'BF_A': -0.5, 'HX_C': 1.0},
      '1': {'N': 2.0, 'J': 1.0, 'BF_O': 1.5, 'HX_O': 1.5},
      '2': {'F': 2.0, 'BF_A': 2.0, 'HX_A': 2.0},
      '3': {'J': 2.0, 'T': 1.0, 'BF_C': 1.5, 'HX_C': 1.5}
    }
  ),
  PersonalityQuestion(
    id: 24,
    question: "Face à un débat philosophique passionné, votre but est de :",
    options: [
      "Prouver que vos arguments sont factuellement les meilleurs.",
      "Explorer de nouvelles perspectives intellectuelles.",
      "Trouver un terrain d'entente qui rassemble tout le monde.",
      "Vous assurer que tout le monde ait pu exprimer son ressenti sans être jugé."
    ],
    weights: {
      '0': {'T': 1.5, 'J': 1.0, 'BF_A': -1.0, 'HX_A': -1.0},
      '1': {'N': 1.5, 'P': 1.0, 'BF_O': 2.0, 'HX_O': 2.0},
      '2': {'F': 1.5, 'BF_A': 1.5, 'HX_A': 1.5},
      '3': {'F': 2.0, 'BF_A': 2.0, 'HX_A': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 25,
    question: "Si vous voyez quelqu'un pleurer dans les transports :",
    options: [
      "Je me demande logiquement ce qui a bien pu causer cela.",
      "Je détourne le regard pour respecter sa vie privée.",
      "Je ressens un pincement au cœur par contagion émotionnelle.",
      "Je m'approche doucement pour lui proposer un mouchoir ou de l'aide."
    ],
    weights: {
      '0': {'T': 1.5, 'BF_A': -0.5, 'HX_E': -1.0},
      '1': {'I': 1.0, 'T': 0.5, 'BF_A': 0.5, 'HX_E': -0.5},
      '2': {'F': 1.5, 'BF_N': 1.0, 'BF_A': 1.0, 'HX_E': 1.5},
      '3': {'F': 2.0, 'E': 1.0, 'BF_A': 2.0, 'BF_E': 1.0, 'HX_A': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 26,
    question: "Acheter un cadeau pour un ami proche :",
    options: [
      "Je lui demande directement ce dont il a besoin d'utile.",
      "J'analyse ses habitudes pour déduire un cadeau pratique.",
      "Je fabrique ou choisis quelque chose qui a une signification sentimentale forte.",
      "Je flâne dans les magasins jusqu'à avoir un coup de cœur."
    ],
    weights: {
      '0': {'S': 1.0, 'T': 1.5, 'BF_A': -0.5, 'HX_C': 0.5},
      '1': {'T': 1.0, 'J': 1.0, 'BF_C': 1.0, 'HX_C': 1.0},
      '2': {'F': 2.0, 'N': 1.0, 'BF_A': 1.5, 'BF_O': 1.0, 'HX_E': 1.0},
      '3': {'P': 1.5, 'F': 1.0, 'BF_O': 1.0, 'HX_O': 1.0}
    }
  ),
  PersonalityQuestion(
    id: 27,
    question: "Un bon règlement devrait être :",
    options: [
      "Appliqué strictement et également pour tous, sans exception.",
      "Modifié s'il n'est plus logiquement pertinent.",
      "Interprété avec souplesse selon les circonstances individuelles.",
      "Ignoré s'il blesse émotionnellement quelqu'un."
    ],
    weights: {
      '0': {'T': 2.0, 'J': 1.0, 'BF_C': 1.5, 'BF_A': -1.0, 'HX_C': 1.5},
      '1': {'T': 1.0, 'N': 1.0, 'BF_O': 1.0, 'HX_O': 1.0},
      '2': {'F': 1.5, 'P': 1.0, 'BF_A': 1.5, 'HX_A': 1.5},
      '3': {'F': 2.0, 'P': 1.5, 'BF_A': 2.0, 'BF_C': -1.0, 'HX_A': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 28,
    question: "Si on vous dit \"Vous êtes très rationnel(le)\", vous le prenez comme :",
    options: [
      "Le plus grand des compliments.",
      "Un compliment, mais qui oublie une partie de ma personnalité.",
      "Une critique subtile sur mon manque de chaleur.",
      "Une insulte absolue, je suis un être de cœur !"
    ],
    weights: {
      '0': {'T': 2.0, 'BF_A': -1.0, 'HX_E': -1.0},
      '1': {'T': 1.0, 'F': 1.0, 'BF_O': 0.5, 'HX_E': 0.5},
      '2': {'F': 1.5, 'BF_N': 0.5, 'BF_A': 1.0, 'HX_E': 1.0},
      '3': {'F': 2.0, 'BF_A': 1.5, 'BF_N': 1.0, 'HX_E': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 29,
    question: "Quand vous recevez une critique justifiée mais formulée très durement :",
    options: [
      "J'ignore la forme et je corrige le problème évoqué.",
      "J'argumente factuellement pour défendre ma position.",
      "Je suis profondément blessé par le ton, même si c'est vrai.",
      "Je m'excuse immédiatement et me sens coupable pendant des jours."
    ],
    weights: {
      '0': {'T': 2.0, 'BF_N': -1.5, 'BF_C': 1.0, 'HX_E': -1.5},
      '1': {'T': 1.5, 'E': 1.0, 'BF_A': -1.0, 'HX_A': -1.0},
      '2': {'F': 1.5, 'BF_N': 1.5, 'HX_E': 1.5},
      '3': {'F': 2.0, 'I': 1.0, 'BF_N': 2.0, 'BF_A': 1.0, 'HX_E': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 30,
    question: "Dans un projet, préférez-vous être reconnu pour :",
    options: [
      "L'ingéniosité technique et la logique de votre solution.",
      "La rigueur et la perfection de l'exécution.",
      "L'harmonie que vous avez maintenue dans l'équipe.",
      "L'impact positif et émotionnel sur le client final."
    ],
    weights: {
      '0': {'T': 2.0, 'N': 1.0, 'BF_O': 1.0, 'HX_O': 1.0},
      '1': {'S': 1.0, 'J': 2.0, 'BF_C': 2.0, 'HX_C': 2.0},
      '2': {'F': 2.0, 'BF_A': 2.0, 'HX_A': 2.0},
      '3': {'F': 1.5, 'N': 1.0, 'BF_A': 1.5, 'HX_E': 1.0}
    }
  ),
  // PARTIE 4 : ORGANISATION ET STYLE DE VIE
  PersonalityQuestion(
    id: 31,
    question: "Comment gérez-vous vos e-mails ou messages ?",
    options: [
      "Boîte de réception à zéro, tout est classé dans des dossiers.",
      "Je réponds aux urgences, le reste s'accumule un peu.",
      "J'ai 4000 messages non lus, je fais des recherches quand j'en ai besoin.",
      "Je ne regarde que quand j'y pense, la technologie ne me dicte pas ma vie."
    ],
    weights: {
      '0': {'J': 2.0, 'BF_C': 2.0, 'HX_C': 2.0},
      '1': {'J': 0.5, 'P': 0.5, 'BF_C': 0.5, 'HX_C': 0.5},
      '2': {'P': 1.5, 'BF_C': -1.5, 'HX_C': -1.5},
      '3': {'P': 2.0, 'I': 1.0, 'BF_C': -2.0, 'HX_C': -2.0}
    }
  ),
  PersonalityQuestion(
    id: 32,
    question: "Votre philosophie face à l'imprévu :",
    options: [
      "Je déteste ça, j'essaie de tout anticiper avec des plans B et C.",
      "C'est gênant, mais je m'adapte rapidement.",
      "J'aime bien, ça casse la routine monotone.",
      "C'est le piment de la vie ! Je vis uniquement dans l'improvisation."
    ],
    weights: {
      '0': {'J': 2.0, 'BF_C': 1.5, 'BF_N': 1.0, 'HX_C': 1.5, 'HX_E': 1.0},
      '1': {'J': 1.0, 'P': 1.0, 'BF_C': 0.5, 'BF_N': -0.5, 'HX_C': 0.5},
      '2': {'P': 1.5, 'N': 1.0, 'BF_O': 1.0, 'BF_C': -1.0, 'HX_O': 1.0},
      '3': {'P': 2.0, 'BF_C': -2.0, 'BF_O': 1.5, 'HX_C': -2.0}
    }
  ),
  PersonalityQuestion(
    id: 33,
    question: "Lorsque vous commencez un gros projet :",
    options: [
      "Je crée un rétroplanning détaillé avant de faire la moindre action.",
      "Je définis les grandes étapes et je m'y mets.",
      "Je plonge dans la partie qui m'inspire le plus tout de suite.",
      "J'attends le pic d'adrénaline de la deadline pour commencer."
    ],
    weights: {
      '0': {'J': 2.0, 'T': 1.0, 'BF_C': 2.0, 'HX_C': 2.0},
      '1': {'J': 1.0, 'BF_C': 1.0, 'HX_C': 1.0},
      '2': {'P': 1.5, 'F': 1.0, 'BF_C': -1.0, 'BF_O': 1.0, 'HX_C': -1.0},
      '3': {'P': 2.0, 'BF_C': -2.0, 'BF_N': 1.0, 'HX_C': -2.0}
    }
  ),
  PersonalityQuestion(
    id: 34,
    question: "Les \"To-Do lists\" (listes de tâches) pour vous :",
    options: [
      "Sont ma religion, je ne vis pas sans.",
      "Sont utiles quand je suis débordé.",
      "Je les fais mais je les perds ou je ne les regarde plus.",
      "Sont une contrainte insupportable pour ma liberté."
    ],
    weights: {
      '0': {'J': 2.0, 'BF_C': 2.0, 'HX_C': 2.0},
      '1': {'J': 1.0, 'BF_C': 1.0, 'HX_C': 1.0},
      '2': {'P': 1.5, 'BF_C': -1.0, 'HX_C': -1.0},
      '3': {'P': 2.0, 'BF_C': -2.0, 'HX_C': -2.0}
    }
  ),
  PersonalityQuestion(
    id: 35,
    question: "Vous avez terminé 80% d'une tâche mais la fin est répétitive :",
    options: [
      "Je la finis parfaitement, c'est une question de principe.",
      "Je la termine rapidement pour m'en débarrasser, tant pis pour les détails.",
      "Je la mette de côté et je commence un nouveau projet plus excitant.",
      "Je délègue ou j'abandonne, le gros du travail est fait."
    ],
    weights: {
      '0': {'J': 2.0, 'S': 1.0, 'BF_C': 2.0, 'HX_C': 2.0},
      '1': {'J': 1.0, 'N': 1.0, 'BF_C': 0.5, 'HX_C': 0.5},
      '2': {'P': 2.0, 'N': 1.5, 'BF_C': -1.5, 'BF_O': 1.5, 'HX_C': -1.5},
      '3': {'P': 1.5, 'BF_C': -1.5, 'HX_C': -1.5}
    }
  ),
  PersonalityQuestion(
    id: 36,
    question: "Le dimanche soir, vous pensez à la semaine qui arrive :",
    options: [
      "Mon emploi du temps est calé, je suis prêt.",
      "Je fais un point mental rapide sur ce qui m'attend.",
      "Je ressens une boule au ventre (angoisse de la routine).",
      "Je n'y pense pas, lundi est un autre jour !"
    ],
    weights: {
      '0': {'J': 2.0, 'BF_C': 1.5, 'BF_N': -0.5, 'HX_C': 1.5},
      '1': {'J': 1.0, 'BF_C': 1.0, 'HX_C': 1.0},
      '2': {'P': 1.0, 'F': 1.0, 'BF_N': 1.5, 'HX_E': 1.5},
      '3': {'P': 2.0, 'BF_N': -1.5, 'BF_C': -1.0, 'HX_C': -1.5}
    }
  ),
  PersonalityQuestion(
    id: 37,
    question: "Face au rangement de votre domicile :",
    options: [
      "Chaque objet a une place définie, le désordre m'angoisse.",
      "Je range à fond une fois par semaine.",
      "Je fonctionne par piles (livres, vêtements) qui ont un sens pour moi.",
      "Je laisse traîner jusqu'à ce que je ne retrouve plus mes clés."
    ],
    weights: {
      '0': {'J': 2.0, 'S': 1.0, 'BF_C': 2.0, 'HX_C': 2.0},
      '1': {'J': 1.0, 'BF_C': 1.0, 'HX_C': 1.0},
      '2': {'P': 1.5, 'BF_C': -1.0, 'HX_C': -1.0},
      '3': {'P': 2.0, 'BF_C': -2.0, 'HX_C': -2.0}
    }
  ),
  PersonalityQuestion(
    id: 38,
    question: "Votre ponctualité :",
    options: [
      "Je suis toujours en avance de 10 minutes.",
      "Je suis à l'heure exacte.",
      "J'ai souvent 5 à 10 minutes de retard (optimisme sur le temps).",
      "L'heure est un concept abstrait, je suis notoirement en retard."
    ],
    weights: {
      '0': {'J': 2.0, 'BF_C': 2.0, 'HX_C': 2.0},
      '1': {'J': 1.0, 'BF_C': 1.0, 'HX_C': 1.0},
      '2': {'P': 1.5, 'BF_C': -1.0, 'HX_C': -1.0},
      '3': {'P': 2.0, 'BF_C': -2.0, 'HX_C': -2.0}
    }
  ),
  PersonalityQuestion(
    id: 39,
    question: "Face à des règles établies dans un jeu ou au travail :",
    options: [
      "Je les respecte à la lettre pour que ce soit juste.",
      "Je les suis globalement, mais je cherche les failles utiles.",
      "Je propose de changer les règles si elles sont ennuyeuses.",
      "Je les ignore délibérément si je les trouve stupides."
    ],
    weights: {
      '0': {'J': 1.5, 'S': 1.0, 'BF_C': 1.5, 'BF_A': 1.0, 'HX_C': 1.5, 'H': 1.0},
      '1': {'P': 1, 'T': 1, 'BF_C': -0.5, 'H': -1.0},
      '2': {'N': 1.5, 'P': 1.0, 'BF_O': 1.5, 'HX_O': 1.5},
      '3': {'P': 2.0, 'T': 1.0, 'BF_A': -1.5, 'BF_C': -1.5, 'HX_A': -1.5}
    }
  ),
  PersonalityQuestion(
    id: 40,
    question: "Comment choisissez-vous un vêtement le matin ?",
    options: [
      "Je le prépare la veille au soir.",
      "Je prends ce qui correspond à mon agenda du jour.",
      "Je choisis selon mon humeur et mon inspiration de l'instant.",
      "Je prends le premier truc propre qui me tombe sous la main."
    ],
    weights: {
      '0': {'J': 2.0, 'BF_C': 2.0, 'HX_C': 2.0},
      '1': {'J': 1.0, 'T': 1.0, 'BF_C': 1.0, 'HX_C': 1.0},
      '2': {'P': 1.5, 'F': 1.0, 'BF_O': 1.0, 'HX_O': 1.0},
      '3': {'P': 2.0, 'S': 1.0, 'BF_C': -1.5, 'HX_C': -1.5}
    }
  ),
  // PARTIE 5 : HONNÊTETÉ, HUMILITÉ ET ÉTHIQUE
  PersonalityQuestion(
    id: 41,
    question: "Une caissière vous rend 20€ en trop. Que faites-vous ?",
    options: [
      "Je les lui signale et les rends immédiatement.",
      "J'hésite, mais par peur des conséquences pour elle, je les rends.",
      "Je me dis que c'est une grande chaîne de magasins et je garde l'argent.",
      "Je les garde avec joie, c'est mon jour de chance !"
    ],
    weights: {
      '0': {'J': 1.0, 'BF_A': 1.0, 'BF_C': 1.0, 'H': 2.0},
      '1': {'F': 1.0, 'BF_N': 1.0, 'H': 1.0, 'HX_E': 1.0},
      '2': {'P': 1.0, 'BF_A': -1.0, 'H': -1.5},
      '3': {'P': 1.5, 'BF_C': -1.0, 'H': -2.0}
    }
  ),
  PersonalityQuestion(
    id: 42,
    question: "Un collègue a fait 90% du travail, mais c'est vous qui présentez le projet au patron. Le patron vous félicite chaudement :",
    options: [
      "Je corrige immédiatement et attribue le mérite au collègue.",
      "Je remercie et précise brièvement que c'était un travail d'équipe.",
      "J'accepte le compliment sans rien dire, le résultat compte.",
      "J'en profite pour demander une promotion sur la base de ce succès."
    ],
    weights: {
      '0': {'F': 1.0, 'BF_A': 1.5, 'H': 2.0},
      '1': {'T': 0.5, 'BF_A': 0.5, 'H': 1.0},
      '2': {'T': 1.5, 'BF_A': -1.0, 'H': -1.0},
      '3': {'T': 2.0, 'E': 1.0, 'BF_A': -1.5, 'H': -2.0}
    }
  ),
  PersonalityQuestion(
    id: 43,
    question: "Que pensez-vous du statut social (voitures de luxe, vêtements de marque) ?",
    options: [
      "C'est superficiel et sans intérêt.",
      "J'apprécie la qualité, mais je ne cherche pas à l'afficher.",
      "C'est un marqueur de succès important dans notre société.",
      "J'adore exhiber mes réussites pour forcer le respect."
    ],
    weights: {
      '0': {'I': 1.0, 'N': 1.0, 'BF_O': 1.0, 'H': 2.0},
      '1': {'S': 1.0, 'BF_C': 0.5, 'H': 1.0},
      '2': {'S': 1.0, 'E': 1.0, 'BF_O': -0.5, 'H': -1.0},
      '3': {'E': 2.0, 'S': 1.0, 'BF_A': -1.0, 'H': -2.0, 'X': 1.0}
    }
  ),
  PersonalityQuestion(
    id: 44,
    question: "Si vous faites une grosse erreur au travail qui pourrait passer inaperçue :",
    options: [
      "Je la dénonce moi-même à mon supérieur immédiatement.",
      "J'essaie de la réparer discrètement sans en parler.",
      "Je ne dis rien et je prie pour que personne ne le voie.",
      "Je prépare des arguments pour accuser une faille du système ou quelqu'un d'autre."
    ],
    weights: {
      '0': {'J': 1.0, 'BF_C': 1.5, 'H': 2.0},
      '1': {'P': 1.0, 'BF_N': 1.0, 'H': 0.5, 'HX_C': 0.5},
      '2': {'P': 1.5, 'BF_N': 1.5, 'BF_C': -1.0, 'H': -1.0, 'HX_E': 1.0},
      '3': {'T': 1.0, 'BF_A': -1.5, 'BF_C': -1.0, 'H': -2.0}
    }
  ),
  PersonalityQuestion(
    id: 45,
    question: "Seriez-vous prêt(e) à flatter un patron que vous détestez pour obtenir une augmentation ?",
    options: [
      "Jamais, mon intégrité vaut plus que l'argent.",
      "Je resterais poli(e), mais sans hypocrisie.",
      "Oui, c'est le jeu de l'entreprise, il faut savoir être malin.",
      "Absolument, je suis prêt(e) à dire n'importe quoi pour avancer."
    ],
    weights: {
      '0': {'F': 1.5, 'BF_A': 1.0, 'H': 2.0},
      '1': {'T': 1.0, 'BF_C': 1.0, 'H': 1.0},
      '2': {'T': 1.5, 'BF_A': -0.5, 'H': -1.0},
      '3': {'T': 2.0, 'E': 1.0, 'BF_A': -1.5, 'H': -2.0}
    }
  ),
  PersonalityQuestion(
    id: 46,
    question: "Vous arrive-t-il de vous sentir intrinsèquement supérieur(e) à la majorité des gens ?",
    options: [
      "Jamais, chaque être humain a la même valeur fondamentale.",
      "Rarement, chacun a ses propres talents.",
      "Parfois, surtout sur le plan intellectuel ou de l'efficacité.",
      "Fréquemment, la plupart des gens me semblent lents ou ignorants."
    ],
    weights: {
      '0': {'F': 2.0, 'BF_A': 2.0, 'H': 2.0, 'BF_A': 1.0},
      '1': {'F': 1.0, 'BF_A': 1.0, 'H': 1.0},
      '2': {'T': 1.5, 'BF_A': -1.0, 'H': -1.0},
      '3': {'T': 2.0, 'J': 1.0, 'BF_A': -2.0, 'H': -2.0}
    }
  ),
  PersonalityQuestion(
    id: 47,
    question: "Comment réagissez-vous si quelqu'un a une opinion extrêmement naïve sur un sujet que vous maîtrisez ?",
    options: [
      "J'écoute sans juger, puis j'explique avec douceur.",
      "Je corrige factuellement ses erreurs point par point.",
      "Je lève les yeux au ciel intérieurement et je change de sujet.",
      "Je le ridiculise subtilement pour lui montrer son ignorance."
    ],
    weights: {
      '0': {'F': 1.5, 'BF_A': 1.5, 'H': 1.0, 'BF_A': 1.0},
      '1': {'T': 1.5, 'BF_C': 1.0, 'H': 0.5},
      '2': {'I': 1.0, 'T': 1.0, 'BF_A': -0.5, 'H': -0.5},
      '3': {'E': 1.0, 'T': 2.0, 'BF_A': -2.0, 'H': -2.0, 'BF_A': -2.0}
    }
  ),
  PersonalityQuestion(
    id: 48,
    question: "Pour convaincre quelqu'un d'acheter quelque chose, vous pourriez mentir sur un détail :",
    options: [
      "C'est hors de question.",
      "Seulement si c'est \"un mensonge par omission\" sans gravité.",
      "Oui, si c'est un argument de vente standard dans le métier.",
      "Bien sûr, le but est de vendre, le reste est secondaire."
    ],
    weights: {
      '0': {'J': 1.0, 'BF_C': 1.0, 'BF_A': 1.0, 'H': 2.0},
      '1': {'P': 0.5, 'BF_C': -0.5, 'H': 0.5},
      '2': {'T': 1.0, 'BF_A': -0.5, 'H': -1.0},
      '3': {'T': 2.0, 'P': 1.0, 'BF_C': -1.0, 'BF_A': -1.0, 'H': -2.0}
    }
  ),
  PersonalityQuestion(
    id: 49,
    question: "Face aux règles douanières ou fiscales :",
    options: [
      "Je déclare tout au centime près.",
      "Je suis les grandes lignes pour éviter les ennuis.",
      "Je cherche toutes les failles légales possibles pour payer moins.",
      "Je fraude si je suis presque certain(e) de ne pas être attrapé(e)."
    ],
    weights: {
      '0': {'J': 2.0, 'S': 1.0, 'BF_C': 2.0, 'H': 2.0, 'HX_C': 1.0},
      '1': {'J': 1.0, 'BF_C': 1.0, 'H': 1.0},
      '2': {'N': 1.0, 'T': 1.0, 'BF_O': 1.0, 'H': -1.0},
      '3': {'P': 2.0, 'T': 1.0, 'BF_C': -2.0, 'BF_A': -1.0, 'H': -2.0}
    }
  ),
  PersonalityQuestion(
    id: 50,
    question: "Accepteriez-vous un privilège (comme passer coupe-file) offert injustement parce que vous \"connaissez quelqu'un\" ?",
    options: [
      "Non, j'attends comme tout le monde par principe.",
      "Je me sentirais coupable, mais je l'accepterais.",
      "Oui, c'est comme ça que le monde fonctionne.",
      "Absolument, et j'en serais très fier/fière devant la file."
    ],
    weights: {
      '0': {'J': 1.0, 'F': 1.0, 'BF_A': 1.0, 'BF_C': 1.0, 'H': 2.0},
      '1': {'P': 1.0, 'F': 1.0, 'BF_N': 1.0, 'H': 0.5},
      '2': {'T': 1.0, 'BF_A': -0.5, 'H': -1.0},
      '3': {'E': 1.0, 'T': 1.0, 'BF_A': -1.5, 'H': -2.0}
    }
  ),
  // PARTIE 6 : STABILITÉ ÉMOTIONNELLE ET STRESS
  PersonalityQuestion(
    id: 51,
    question: "Vous passez un entretien d'embauche crucial dans 10 minutes :",
    options: [
      "Je respire calmement, je suis concentré(e) et serein(e).",
      "J'ai un léger trac normal, mais je gère.",
      "J'ai les mains moites et mon cœur bat très fort.",
      "Je panique totalement, j'ai envie de fuir en courant."
    ],
    weights: {
      '0': {'T': 1.0, 'BF_N': -2.0, 'HX_E': -2.0},
      '1': {'F': 0.5, 'BF_N': -0.5, 'HX_E': -0.5},
      '2': {'F': 1.0, 'I': 1.0, 'BF_N': 1.5, 'HX_E': 1.5},
      '3': {'P': 1.0, 'F': 1.5, 'BF_N': 2.0, 'HX_E': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 52,
    question: "Face à un diagnostic médical incertain (en attente de résultats) :",
    options: [
      "Je n'y pense pas, ça ne sert à rien de s'inquiéter avant de savoir.",
      "Je m'occupe l'esprit pour éviter d'y penser.",
      "Je cherche obsessionnellement tous les symptômes sur internet.",
      "Je suis incapable de dormir ou de manger à cause de l'angoisse."
    ],
    weights: {
      '0': {'T': 1.5, 'S': 1.0, 'BF_N': -2.0, 'HX_E': -2.0},
      '1': {'P': 1.0, 'BF_N': -0.5, 'HX_E': -0.5},
      '2': {'N': 1.5, 'J': 1.0, 'BF_N': 1.5, 'HX_E': 1.5},
      '3': {'F': 1.5, 'BF_N': 2.0, 'HX_E': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 53,
    question: "Lorsqu'on vous fait un compliment inattendu sur votre travail :",
    options: [
      "Je le prends avec fierté et je l'assume.",
      "Je remercie poliment avec le sourire.",
      "Je minimise l'effort (\"ce n'était rien\").",
      "Je me demande ce que la personne me veut ou si elle est ironique."
    ],
    weights: {
      '0': {'E': 1.0, 'T': 1.0, 'BF_N': -1.5, 'HX_E': -1.0},
      '1': {'F': 1.0, 'BF_N': -0.5, 'HX_E': -0.5},
      '2': {'I': 1.0, 'BF_N': 1.0, 'H': 1.0},
      '3': {'N': 1.0, 'T': 1.0, 'BF_N': 2.0, 'HX_E': 1.5, 'BF_A': -1.0}
    }
  ),
  PersonalityQuestion(
    id: 54,
    question: "Après une grosse dispute avec un proche :",
    options: [
      "Je passe à autre chose rapidement, le problème est réglé.",
      "Je reste contrarié(e) quelques heures.",
      "Je rumine la conversation toute la nuit en imaginant d'autres répliques.",
      "Je suis complètement dévasté(e) émotionnellement pendant des jours."
    ],
    weights: {
      '0': {'T': 2.0, 'P': 1.0, 'BF_N': -2.0, 'BF_A': -0.5, 'HX_E': -2.0},
      '1': {'J': 1.0, 'BF_N': -0.5, 'HX_E': -0.5},
      '2': {'I': 1.5, 'N': 1.0, 'BF_N': 1.5, 'HX_E': 1.5},
      '3': {'F': 2.0, 'BF_N': 2.0, 'HX_E': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 55,
    question: "La vue de sang, d'une blessure ou d'une aiguille médicale :",
    options: [
      "Ne me fait absolument rien, je pourrais être chirurgien.",
      "Me dérange un peu mais je regarde ailleurs.",
      "Me donne des nausées ou des vertiges.",
      "Me fait m'évanouir ou paniquer totalement."
    ],
    weights: {
      '0': {'T': 1.5, 'BF_N': -2.0, 'HX_E': -2.0},
      '1': {'S': 0.5, 'BF_N': -0.5, 'HX_E': -0.5},
      '2': {'F': 1.0, 'BF_N': 1.5, 'HX_E': 1.5},
      '3': {'F': 1.5, 'BF_N': 2.0, 'HX_E': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 56,
    question: "Comment réagissez-vous face à la douleur physique (ex: une brûlure légère) ?",
    options: [
      "J'ignore la douleur et je continue ce que je fais.",
      "Je traite la blessure rationnellement.",
      "Je me plains beaucoup et j'ai besoin de réconfort.",
      "Je suis terrorisé(e) à l'idée que ça puisse s'infecter ou s'aggraver."
    ],
    weights: {
      '0': {'T': 2.0, 'S': 1.0, 'BF_N': -2.0, 'HX_E': -2.0},
      '1': {'T': 1.0, 'J': 1.0, 'BF_N': -1.0, 'HX_E': -1.0},
      '2': {'F': 1.5, 'E': 1.0, 'BF_N': 1.5, 'HX_E': 1.5},
      '3': {'N': 1.0, 'F': 1.0, 'BF_N': 2.0, 'HX_E': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 57,
    question: "Votre humeur au cours d'une journée normale :",
    options: [
      "Est d'une stabilité absolue, comme un lac sans vent.",
      "Varie légèrement selon les événements concrets.",
      "Passent souvent de l'enthousiasme à la mélancolie sans raison évidente.",
      "Est une montagne russe émotionnelle intense et épuisante."
    ],
    weights: {
      '0': {'T': 2.0, 'J': 1.0, 'BF_N': -2.0, 'HX_E': -2.0},
      '1': {'S': 1.0, 'BF_N': -0.5, 'HX_E': -0.5},
      '2': {'N': 1.0, 'F': 1.0, 'BF_N': 1.5, 'HX_E': 1.5},
      '3': {'F': 2.0, 'P': 1.0, 'BF_N': 2.0, 'HX_E': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 58,
    question: "Lorsque vous devez prendre un avion et qu'il y a de fortes turbulences :",
    options: [
      "Je continue de lire ou de dormir calmement.",
      "Je suis un peu tendu(e) mais je rationalise (l'avion est sûr).",
      "Je m'agrippe aux accoudoirs et je prie intérieurement.",
      "Je fais une crise de panique ou j'imagine le crash en détail."
    ],
    weights: {
      '0': {'T': 1.5, 'S': 1.0, 'BF_N': -2.0, 'HX_E': -2.0},
      '1': {'T': 1.0, 'BF_N': -0.5, 'HX_E': -0.5},
      '2': {'F': 1.0, 'BF_N': 1.5, 'HX_E': 1.5},
      '3': {'N': 1.5, 'F': 1.0, 'BF_N': 2.0, 'HX_E': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 59,
    question: "Face à une petite critique sur votre apparence physique :",
    options: [
      "Je m'en fiche royalement, l'avis des autres n'a pas d'importance.",
      "Je le prends avec humour ou auto-dérision.",
      "Ça me vexe sur le moment, j'essaie de me changer.",
      "Ça détruit complètement ma confiance en moi pour la semaine."
    ],
    weights: {
      '0': {'T': 2.0, 'I': 1.0, 'BF_N': -2.0, 'BF_A': -0.5, 'HX_E': -2.0},
      '1': {'E': 1.0, 'P': 1.0, 'BF_N': -1.0, 'HX_E': -1.0},
      '2': {'J': 1.0, 'F': 1.0, 'BF_N': 1.5, 'HX_E': 1.5},
      '3': {'F': 2.0, 'BF_N': 2.0, 'HX_E': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 60,
    question: "Avez-vous besoin qu'on vous dise \"Je t'aime\" ou qu'on vous rassure souvent ?",
    options: [
      "Pas du tout, les actes prouvent les sentiments une fois pour toutes.",
      "C'est agréable de temps en temps, mais je suis sûr(e) de moi.",
      "J'en ressens le besoin régulier pour me sécurité.",
      "J'ai une peur constante d'être abandonné(e) sans ces réassurances."
    ],
    weights: {
      '0': {'T': 2.0, 'S': 1.0, 'BF_N': -2.0, 'BF_A': -0.5, 'HX_E': -2.0},
      '1': {'T': 1.0, 'BF_N': -1.0, 'HX_E': -1.0},
      '2': {'F': 1.5, 'BF_N': 1.5, 'HX_E': 1.5},
      '3': {'F': 2.0, 'N': 1.0, 'BF_N': 2.0, 'HX_E': 2.0}
    }
  ),
  // PARTIE 7 : AGRÉABILITÉ ET EMPATHIE
  PersonalityQuestion(
    id: 61,
    question: "Quelqu'un vous bouscule violemment dans la rue sans s'excuser :",
    options: [
      "Je l'insulte ou je le confronte physiquement/verbalement.",
      "Je lui fais une remarque sarcastique à voix haute.",
      "Je râle intérieurement mais je continue mon chemin.",
      "Je me dis qu'il devait être dans une urgence grave et je lui pardonne."
    ],
    weights: {
      '0': {'E': 1.5, 'T': 1.0, 'BF_A': -2.0, 'BF_N': 1.0, 'HX_A': -2.0, 'HX_E': 1.0},
      '1': {'E': 1.0, 'T': 1.0, 'BF_A': -1.0, 'HX_A': -1.0},
      '2': {'I': 1.0, 'J': 1.0, 'BF_A': 0.5, 'HX_A': 0.5},
      '3': {'F': 2.0, 'N': 1.0, 'BF_A': 2.0, 'HX_A': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 62,
    question: "En travaillant en groupe, si un membre est beaucoup plus lent que les autres :",
    options: [
      "Je le recadre publiquement pour qu'il accélère, l'efficacité prime.",
      "Je prends sa charge de travail pour finir plus vite.",
      "Je l'aide doucement à comprendre sans le presser.",
      "J'adapte le rythme de tout le groupe à sa vitesse pour qu'il se sente bien."
    ],
    weights: {
      '0': {'T': 2.0, 'J': 2.0, 'BF_A': -2.0, 'BF_C': 1.0, 'HX_A': -2.0},
      '1': {'T': 1.0, 'J': 1.0, 'BF_A': -0.5, 'BF_C': 1.0, 'HX_A': -0.5},
      '2': {'F': 1.5, 'J': 0.5, 'BF_A': 1.5, 'HX_A': 1.5},
      '3': {'F': 2.0, 'P': 1.0, 'BF_A': 2.0, 'BF_C': -1.0, 'HX_A': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 63,
    question: "Quelle est votre attitude face aux compromis ?",
    options: [
      "C'est une faiblesse ; la meilleure idée doit l'emporter (souvent la mienne).",
      "C'est utile stratégiquement, je cède sur les détails pour garder l'essentiel.",
      "C'est nécessaire pour avancer ensemble pacifiquement.",
      "Je cède presque toujours pour éviter tout conflit ou tension."
    ],
    weights: {
      '0': {'T': 2.0, 'J': 1.0, 'BF_A': -2.0, 'HX_A': -2.0},
      '1': {'T': 1.0, 'N': 1.0, 'BF_A': -0.5, 'HX_A': -0.5},
      '2': {'F': 1.0, 'BF_A': 1.5, 'HX_A': 1.5},
      '3': {'F': 2.0, 'I': 1.0, 'BF_A': 2.0, 'BF_N': 1.0, 'HX_A': 2.0, 'HX_E': 1.0}
    }
  ),
  PersonalityQuestion(
    id: 64,
    question: "Lorsqu'on vous raconte une histoire triste concernant un inconnu :",
    options: [
      "Je cherche les causes factuelles du problème.",
      "Je ressens de la pitié mais sans grande émotion.",
      "J'éprouve une forte compassion et l'envie d'aider.",
      "Je pleure et je ressens sa tristesse comme si c'était la mienne."
    ],
    weights: {
      '0': {'T': 2.0, 'S': 1.0, 'BF_A': -1.0, 'BF_N': -1.0, 'HX_E': -1.0},
      '1': {'T': 1.0, 'BF_A': 0.5, 'HX_E': -0.5},
      '2': {'F': 1.5, 'BF_A': 1.5, 'HX_A': 1.5, 'HX_E': 1.0},
      '3': {'F': 2.0, 'N': 1.0, 'BF_A': 2.0, 'BF_N': 1.5, 'HX_E': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 65,
    question: "Face à quelqu'un qui a des opinions politiques radicalement opposées aux vôtres :",
    options: [
      "Je le considère comme intellectuellement inférieur ou dangereux.",
      "Je débats âprement pour démontrer les failles de sa logique.",
      "J'écoute poliment tout en gardant mes distances.",
      "J'essaie sincèrement de comprendre les émotions qui motivent ses croyances."
    ],
    weights: {
      '0': {'T': 1.5, 'J': 1.5, 'BF_A': -2.0, 'BF_O': -1.0, 'HX_A': -2.0},
      '1': {'T': 2.0, 'E': 1.0, 'BF_A': -1.0, 'HX_A': -1.0},
      '2': {'I': 1.0, 'F': 1.0, 'BF_A': 1.0, 'HX_A': 1.0},
      '3': {'N': 1.5, 'F': 1.5, 'BF_A': 2.0, 'BF_O': 1.5, 'HX_A': 2.0, 'HX_O': 1.0}
    }
  ),
  PersonalityQuestion(
    id: 66,
    question: "Si quelqu'un vous trahit (ex: révèle un secret) :",
    options: [
      "C'est terminé à vie, je le raye de ma liste sans appel.",
      "Je me venge subtilement ou professionnellement.",
      "Je suis blessé mais je peux pardonner après de longues excuses.",
      "Je cherche à comprendre pourquoi il l'a fait et je lui pardonne rapidement."
    ],
    weights: {
      '0': {'J': 2.0, 'T': 1.0, 'BF_A': -2.0, 'HX_A': -2.0},
      '1': {'T': 1.5, 'P': 1.0, 'BF_A': -2.0, 'BF_N': 1.0, 'HX_A': -2.0, 'H': -1.0},
      '2': {'F': 1.5, 'J': 1.0, 'BF_A': 1.0, 'HX_A': 1.0},
      '3': {'F': 2.0, 'P': 1.0, 'BF_A': 2.0, 'HX_A': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 67,
    question: "Comment réagissez-vous face aux gens autoritaires ou agressifs ?",
    options: [
      "Je deviens encore plus autoritaire et agressif pour les mater.",
      "Je réponds froidement et refuse de me soumettre.",
      "J'essaie de désamorcer avec de l'humour ou de la douceur.",
      "Je suis tétanisé(e), j'acquiesce et je fuis."
    ],
    weights: {
      '0': {'E': 2.0, 'T': 2.0, 'BF_A': -2.0, 'BF_N': -1.0, 'HX_A': -2.0, 'X': 1.0},
      '1': {'I': 1.0, 'T': 2.0, 'BF_A': -1.0, 'HX_A': -1.0},
      '2': {'F': 1.5, 'E': 1.0, 'BF_A': 1.5, 'HX_A': 1.5},
      '3': {'I': 2.0, 'F': 1.5, 'BF_A': 1.0, 'BF_N': 2.0, 'HX_E': 2.0, 'X': -1.0}
    }
  ),
  PersonalityQuestion(
    id: 68,
    question: "Votre attitude a priori envers les inconnus est :",
    options: [
      "La méfiance totale, les gens ont souvent des arrière-pensées.",
      "La neutralité prudente, ils doivent faire leurs preuves.",
      "L'ouverture polie, je suppose qu'ils sont corrects.",
      "Une confiance aveugle, je vois le bon en chacun."
    ],
    weights: {
      '0': {'I': 1.0, 'T': 1.5, 'BF_A': -2.0, 'BF_N': 1.0, 'HX_A': -2.0},
      '1': {'T': 1.0, 'J': 1.0, 'BF_A': -0.5, 'HX_A': -0.5},
      '2': {'F': 1.0, 'BF_A': 1.0, 'HX_A': 1.0},
      '3': {'F': 2.0, 'P': 1.0, 'BF_A': 2.0, 'BF_O': 1.0, 'HX_A': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 69,
    question: "Dans un jeu de société compétitif :",
    options: [
      "Je joue pour écraser mes adversaires, la victoire est tout.",
      "Je joue sérieusement pour gagner, mais dans les règles.",
      "Je joue pour l'ambiance, gagner ou perdre m'importe peu.",
      "J'aide parfois mes adversaires s'ils sont en difficulté."
    ],
    weights: {
      '0': {'T': 2.0, 'E': 1.0, 'BF_A': -2.0, 'BF_C': 1.0, 'HX_A': -2.0},
      '1': {'T': 1.0, 'J': 1.0, 'BF_A': -0.5, 'BF_C': 1.0, 'HX_C': 1.0},
      '2': {'F': 1.5, 'P': 1.0, 'BF_A': 1.5, 'HX_A': 1.5},
      '3': {'F': 2.0, 'BF_A': 2.0, 'HX_A': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 70,
    question: "Si vous êtes manager, comment motivez-vous votre équipe ?",
    options: [
      "Par la peur des sanctions et des objectifs stricts.",
      "Par des primes financières et de la compétition interne.",
      "Par des encouragements constants et la valorisation du travail.",
      "En créant un esprit de famille où tout le monde s'aime."
    ],
    weights: {
      '0': {'T': 2.0, 'J': 2.0, 'BF_A': -2.0, 'BF_C': 1.0, 'HX_A': -2.0},
      '1': {'T': 1.5, 'E': 1.0, 'BF_A': -1.0, 'H': -0.5},
      '2': {'F': 1.5, 'J': 1.0, 'BF_A': 1.5, 'HX_A': 1.5},
      '3': {'F': 2.0, 'E': 1.0, 'BF_A': 2.0, 'HX_A': 2.0, 'X': 1.0}
    }
  ),
  // PARTIE 8 : OUVERTURE À L'EXPÉRIENCE ET IMAGINATION
  PersonalityQuestion(
    id: 71,
    question: "Concernant vos croyances (politiques, religieuses, philosophiques) :",
    options: [
      "Elles sont immuables, basées sur la tradition ou la raison stricte.",
      "Elles sont solides, je ne les change que face à des preuves massives.",
      "Elles évoluent au fil de mes lectures et rencontres.",
      "Je remets tout en question constamment, aucune vérité n'est absolue."
    ],
    weights: {
      '0': {'S': 2.0, 'J': 2.0, 'BF_O': -2.0, 'HX_O': -2.0},
      '1': {'S': 1.0, 'T': 1.0, 'BF_O': -1.0, 'HX_O': -1.0},
      '2': {'N': 1.0, 'P': 1.0, 'BF_O': 1.5, 'HX_O': 1.5},
      '3': {'N': 2.0, 'P': 2.0, 'BF_O': 2.0, 'HX_O': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 72,
    question: "Face au menu d'un restaurant gastronomique étranger :",
    options: [
      "Je demande s'ils ont un steak-frites ou quelque chose de basique.",
      "Je choisis la viande ou le poisson cuisiné de manière classique.",
      "Je choisis un plat avec 2 ou 3 ingrédients que je ne connais pas.",
      "Je demande au chef de me servir son plat le plus étrange et expérimental."
    ],
    weights: {
      '0': {'S': 2.0, 'BF_O': -2.0, 'HX_O': -2.0},
      '1': {'S': 1.0, 'BF_O': -1.0, 'HX_O': -1.0},
      '2': {'N': 1.0, 'P': 1.0, 'BF_O': 1.0, 'HX_O': 1.0},
      '3': {'N': 2.0, 'P': 2.0, 'BF_O': 2.0, 'HX_O': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 73,
    question: "Que pensez-vous de la poésie ?",
    options: [
      "C'est inutile, pourquoi ne pas dire les choses clairement ?",
      "C'est joli pour les cartes de vœux, mais je n'en lis jamais.",
      "J'apprécie la beauté des mots et des rimes de temps en temps.",
      "C'est une forme supérieure de vérité, j'en lis ou j'en écris souvent."
    ],
    weights: {
      '0': {'S': 2.0, 'T': 1.5, 'BF_O': -2.0, 'HX_O': -2.0},
      '1': {'S': 1.0, 'BF_O': -1.0, 'HX_O': -1.0},
      '2': {'F': 1.0, 'N': 1.0, 'BF_O': 1.0, 'HX_O': 1.0},
      '3': {'N': 2.0, 'F': 2.0, 'BF_O': 2.0, 'HX_O': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 74,
    question: "Un samedi après-midi libre, vous préférez :",
    options: [
      "Regarder le même sport ou la même série que tous les week-ends.",
      "Faire du bricolage ou du jardinage.",
      "Visiter un musée, une galerie d'art ou assister à une conférence.",
      "Créer (peindre, écrire, composer) sans aucun but précis."
    ],
    weights: {
      '0': {'S': 2.0, 'J': 1.0, 'BF_O': -2.0, 'BF_C': 1.0, 'HX_O': -2.0},
      '1': {'S': 1.0, 'T': 1.0, 'BF_O': -0.5, 'HX_O': -0.5},
      '2': {'N': 1.5, 'BF_O': 1.5, 'HX_O': 1.5},
      '3': {'N': 2.0, 'P': 2.0, 'BF_O': 2.0, 'HX_O': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 75,
    question: "Dans une conversation, qu'est-ce qui vous ennuie le plus ?",
    options: [
      "Les discussions théoriques sur des choses qui n'arriveront jamais.",
      "Les gens qui ne vont pas droit au but.",
      "Les détails techniques pointilleux et les chiffres.",
      "La banalité absolue (parler de la pluie, du beau temps, du quotidien)."
    ],
    weights: {
      '0': {'S': 2.0, 'BF_O': -2.0, 'HX_O': -2.0},
      '1': {'T': 1.5, 'J': 1.0, 'BF_A': -0.5, 'HX_C': 0.5},
      '2': {'N': 1.5, 'F': 1.0, 'BF_O': 1.0, 'HX_O': 1.0},
      '3': {'N': 2.0, 'BF_O': 2.0, 'HX_O': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 76,
    question: "Face à une nouvelle technologie (IA, Réalité Virtuelle) :",
    options: [
      "Je suis méfiant(e), on était mieux avant.",
      "Je l'adopterai quand tout le monde le fera et que ce sera prouvé.",
      "Je trouve ça fascinant et j'essaie de comprendre comment ça marche.",
      "Je suis le premier à l'adopter et à imaginer comment ça va changer l'humanité."
    ],
    weights: {
      '0': {'S': 1.5, 'J': 1.0, 'BF_O': -1.5, 'HX_O': -1.5},
      '1': {'S': 1.0, 'BF_O': -0.5, 'HX_O': -0.5},
      '2': {'N': 1.0, 'T': 1.0, 'BF_O': 1.5, 'HX_O': 1.5},
      '3': {'N': 2.0, 'P': 1.0, 'BF_O': 2.0, 'HX_O': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 77,
    question: "Vos rêves nocturnes sont généralement :",
    options: [
      "Je ne m'en souviens jamais ou ce sont des scènes très banales.",
      "Liés à mes préoccupations concrètes de la veille (travail, famille).",
      "Parfois étranges mais avec une trame compréhensible.",
      "Des épopées surréalistes, fantastiques et hautement symboliques."
    ],
    weights: {
      '0': {'S': 2.0, 'BF_O': -1.5, 'HX_O': -1.5},
      '1': {'S': 1.0, 'J': 1.0, 'BF_O': -0.5, 'HX_O': -0.5},
      '2': {'N': 1.0, 'BF_O': 1.0, 'HX_O': 1.0},
      '3': {'N': 2.0, 'P': 1.0, 'BF_O': 2.0, 'HX_O': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 78,
    question: "Si vous deviez redécorer votre salon, le style serait :",
    options: [
      "Very traditionnel, fonctionnel et classique (ex: meubles en chêne massif).",
      "Moderne, épuré, catalogue IKEA classique.",
      "Éclectique, avec des objets ramenés de voyages.",
      "Totalement avant-gardiste, couleurs vives, œuvres d'art incompréhensibles."
    ],
    weights: {
      '0': {'S': 2.0, 'J': 1.0, 'BF_O': -2.0, 'HX_O': -2.0},
      '1': {'S': 1.0, 'BF_O': -0.5, 'HX_O': -0.5},
      '2': {'N': 1.0, 'P': 1.0, 'BF_O': 1.5, 'HX_O': 1.5},
      '3': {'N': 2.0, 'P': 2.0, 'BF_O': 2.0, 'HX_O': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 79,
    question: "Quel mot vous décrit le mieux ?",
    options: [
      "Pragmatique.",
      "Fiable.",
      "Curieux/Curieuse.",
      "Visionnaire / Rêveur(se)."
    ],
    weights: {
      '0': {'S': 2.0, 'T': 1.0, 'BF_O': -1.5, 'BF_C': 1.0, 'HX_O': -1.5},
      '1': {'J': 1.5, 'S': 1.0, 'BF_C': 1.5, 'HX_C': 1.5},
      '2': {'N': 1.5, 'P': 1.0, 'BF_O': 1.5, 'HX_O': 1.5},
      '3': {'N': 2.0, 'F': 1.0, 'BF_O': 2.0, 'HX_O': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 80,
    question: "Que pensez-vous de la routine ?",
    options: [
      "C'est le fondement d'une vie saine et productive.",
      "C'est nécessaire mais je m'accorde des pauses le week-end.",
      "J'en ai une par obligation, mais je la fuis dès que possible.",
      "C'est la mort de l'âme, chaque jour doit être totalement différent."
    ],
    weights: {
      '0': {'S': 2.0, 'J': 2.0, 'BF_O': -2.0, 'BF_C': 2.0, 'HX_O': -2.0, 'HX_C': 2.0},
      '1': {'S': 1.0, 'J': 1.0, 'BF_O': -0.5, 'BF_C': 1.0, 'HX_C': 1.0},
      '2': {'N': 1.0, 'P': 1.5, 'BF_O': 1.5, 'BF_C': -1.5, 'HX_O': 1.0, 'HX_C': -1.0},
      '3': {'N': 2.0, 'P': 2.0, 'BF_O': 2.0, 'BF_C': -2.0, 'HX_O': 2.0, 'HX_C': -2.0}
    }
  ),
  // PARTIE 9 : RELATION À L'ARGENT ET AU TRAVAIL
  PersonalityQuestion(
    id: 81,
    question: "Si vous gagnez 10 millions d'euros au loto demain :",
    options: [
      "Je place tout sur des comptes sécurisés et je continue de vivre modestement.",
      "J'achète une belle maison et j'assure l'avenir de ma famille.",
      "Je quitte mon job et je pars faire le tour du monde sans luxe.",
      "Je dépense sans compter dans des fêtes, des voitures et du luxe."
    ],
    weights: {
      '0': {'S': 2.0, 'J': 2.0, 'BF_C': 2.0, 'H': 1.5, 'HX_C': 2.0},
      '1': {'F': 1.0, 'J': 1.0, 'BF_C': 1.0, 'HX_A': 1.0},
      '2': {'N': 1.5, 'P': 1.5, 'BF_O': 1.5, 'BF_C': -1.0, 'HX_O': 1.5},
      '3': {'E': 2.0, 'P': 1.0, 'BF_A': -1.0, 'BF_C': -2.0, 'H': -2.0}
    }
  ),
  PersonalityQuestion(
    id: 82,
    question: "Votre compte en banque est à découvert. Quelle est votre réaction ?",
    options: [
      "Angoisse totale, je ne dors plus tant que ce n'est pas réglé.",
      "Je fais mes comptes immédiatement pour comprendre et corriger.",
      "Je me dis que ça ira mieux le mois prochain, pas de stress.",
      "Je continue de dépenser, on ne vit qu'une fois."
    ],
    weights: {
      '0': {'J': 1.0, 'BF_N': 2.0, 'HX_E': 2.0},
      '1': {'T': 1.5, 'J': 2.0, 'BF_C': 2.0, 'HX_C': 2.0},
      '2': {'P': 1.5, 'BF_N': -1.0, 'BF_C': -1.0, 'HX_E': -1.0},
      '3': {'P': 2.0, 'BF_C': -2.0, 'BF_N': -2.0, 'HX_C': -2.0}
    }
  ),
  PersonalityQuestion(
    id: 83,
    question: "Préférez-vous un travail :",
    options: [
      "Très bien payé mais ennuyeux et répétitif.",
      "Stable, avec des horaires fixes et peu de responsabilités.",
      "Passionnant et créatif, même si le salaire est incertain.",
      "Risqué, mais qui peut vous rendre extrêmement riche et puissant."
    ],
    weights: {
      '0': {'S': 1.5, 'J': 2.0, 'BF_C': 1.5, 'HX_C': 1.5},
      '1': {'I': 1.0, 'S': 2.0, 'BF_E': -1.0, 'BF_N': -1.0, 'X': -1.0},
      '2': {'N': 2.0, 'P': 2.0, 'BF_O': 2.0, 'BF_C': -1.0, 'HX_O': 2.0},
      '3': {'E': 1.5, 'T': 1.0, 'BF_E': 1.5, 'BF_A': -1.0, 'H': -1.5, 'X': 1.5}
    }
  ),
  PersonalityQuestion(
    id: 84,
    question: "Face à une promotion, vous visez :",
    options: [
      "La sécurité de l'emploi et les avantages sociaux.",
      "La reconnaissance de votre expertise technique.",
      "Le pouvoir de diriger et d'influencer les autres.",
      "La liberté totale d'organiser votre temps."
    ],
    weights: {
      '0': {'S': 2.0, 'J': 1.0, 'BF_C': 1.0, 'HX_C': 1.0},
      '1': {'T': 2.0, 'I': 1.0, 'BF_C': 1.5, 'HX_C': 1.5},
      '2': {'E': 2.0, 'J': 1.0, 'BF_E': 2.0, 'BF_A': -1.0, 'H': -1.0, 'X': 1.0},
      '3': {'P': 2.0, 'N': 1.0, 'BF_O': 1.5, 'BF_C': -1.0, 'HX_O': 1.5}
    }
  ),
  PersonalityQuestion(
    id: 85,
    question: "Qu'est-ce qui est le plus important dans un métier ?",
    options: [
      "La rigueur et le sens du devoir.",
      "Le fait de se sentir utile à la société.",
      "L'épanouissement intellectuel permanent.",
      "Le prestige et l'admiration des autres."
    ],
    weights: {
      '0': {'J': 2.0, 'S': 1.0, 'BF_C': 2.0, 'HX_C': 2.0},
      '1': {'F': 2.0, 'BF_A': 2.0, 'H': 1.0, 'HX_A': 1.0},
      '2': {'N': 2.0, 'T': 1.0, 'BF_O': 2.0, 'HX_O': 2.0},
      '3': {'E': 2.0, 'S': 1.0, 'BF_E': 2.0, 'H': -2.0, 'X': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 86,
    question: "En réunion, si vous avez une idée qui contredit le grand patron :",
    options: [
      "Je me tais pour ne pas risquer ma place.",
      "Je demande un rendez-vous privé pour en parler calmement.",
      "Je l'exprime courageusement devant tout le monde.",
      "Je critique l'idée du patron de manière cinglante pour montrer qu'il a tort."
    ],
    weights: {
      '0': {'I': 1.5, 'J': 1.0, 'BF_E': -1.5, 'BF_A': 0.5, 'HX_E': 1.0, 'X': -1.0},
      '1': {'I': 1.0, 'F': 1.0, 'BF_A': 1.0, 'H': 1.0, 'HX_A': 1.0},
      '2': {'E': 1.5, 'N': 1.0, 'BF_E': 1.5, 'BF_O': 1.0, 'X': 1.0},
      '3': {'E': 1.0, 'T': 2.0, 'BF_A': -2.0, 'BF_N': -1.0, 'H': -1.0, 'X': 1.0}
    }
  ),
  PersonalityQuestion(
    id: 87,
    question: "Face à une tâche très difficile, votre premier réflexe :",
    options: [
      "Prudence, j'analyse les risques avant de commencer.",
      "Méthode, je décompose en petites étapes logiques.",
      "Action, je me lance dedans pour voir ce que ça donne.",
      "Délégation, je cherche qui pourrait le faire mieux que moi."
    ],
    weights: {
      '0': {'S': 1.5, 'J': 1.5, 'BF_C': 1.0, 'BF_N': 1.0, 'HX_C': 1.0},
      '1': {'T': 1.5, 'J': 2.0, 'BF_C': 2.0, 'HX_C': 2.0},
      '2': {'E': 1.0, 'P': 1.5, 'BF_E': 1.0, 'BF_O': 1.0, 'X': 1.0},
      '3': {'P': 1.5, 'E': 0.5, 'BF_A': -0.5, 'BF_C': -1.0}
    }
  ),
  PersonalityQuestion(
    id: 88,
    question: "Le télétravail pour vous, c'est :",
    options: [
      "Insupportable, j'ai besoin de voir mes collègues pour être efficace.",
      "Un mélange gérable, mais j'aime aller au bureau 2 jours.",
      "L'idéal, je suis beaucoup plus concentré(e) seul(e) chez moi.",
      "Le paradis, je peux travailler en pyjama et gérer mon temps comme je veux."
    ],
    weights: {
      '0': {'E': 2.0, 'BF_E': 2.0, 'X': 2.0},
      '1': {'E': 0.5, 'I': 0.5, 'BF_E': 0.5, 'X': 0.5},
      '2': {'I': 2.0, 'BF_E': -1.5, 'BF_C': 1.0, 'X': -1.5},
      '3': {'I': 1.5, 'P': 2.0, 'BF_E': -2.0, 'BF_O': 1.0, 'X': -2.0}
    }
  ),
  PersonalityQuestion(
    id: 89,
    question: "Si vous trouvez un portefeuille avec l'adresse du propriétaire mais sans argent dedans :",
    options: [
      "Je le ramène ou je l'envoie par la poste, c'est normal.",
      "Je l'amène à la police pour ne pas être accusé du vol de l'argent.",
      "Je le laisse par terre, je ne veux pas d'ennuis.",
      "Je garde le portefeuille s'il est de marque."
    ],
    weights: {
      '0': {'F': 1.0, 'BF_A': 1.5, 'H': 2.0},
      '1': {'J': 1.0, 'BF_N': 1.0, 'BF_C': 1.0, 'H': 1.0},
      '2': {'I': 1.5, 'BF_A': -1.0, 'BF_N': 0.5, 'H': -0.5, 'HX_E': 0.5},
      '3': {'T': 1.0, 'BF_A': -1.5, 'H': -2.0, 'HX_A': -1.5}
    }
  ),
  PersonalityQuestion(
    id: 90,
    question: "Consommer des produits de contrebande (contrefaçons, streaming illégal) :",
    options: [
      "Je refuse catégoriquement par principe éthique.",
      "C'est mal, mais je le fais parfois si c'est trop cher.",
      "Tout le monde le fait, ça ne fait de mal à personne.",
      "C'est une fierté de ne pas payer le \"système\"."
    ],
    weights: {
      '0': {'J': 1.5, 'BF_C': 1.5, 'H': 2.0, 'HX_C': 1.0},
      '1': {'P': 0.5, 'BF_C': -0.5, 'H': 0.5},
      '2': {'P': 1.0, 'T': 0.5, 'BF_A': -0.5, 'H': -1.0},
      '3': {'N': 1.0, 'P': 2.0, 'BF_O': 1.5, 'BF_A': -1.5, 'H': -2.0}
    }
  ),
  // PARTIE 10 : ÉNERGIE GLOBALE ET CONCLUSION
  PersonalityQuestion(
    id: 91,
    question: "Votre niveau d'énergie physique moyen :",
    options: [
      "Inépuisable, je bouge tout le temps.",
      "Bon, je fais mes journées sans fatigue excessive.",
      "Moyen, j'ai souvent besoin de siestes ou de café.",
      "Faible, la moindre activité me fatigue vite."
    ],
    weights: {
      '0': {'S': 1.0, 'E': 2.0, 'BF_E': 2.0, 'X': 2.0},
      '1': {'S': 1.0, 'BF_E': 0.5, 'X': 0.5},
      '2': {'I': 1.0, 'BF_E': -1.0, 'BF_N': 0.5, 'X': -1.0},
      '3': {'I': 1.5, 'BF_E': -2.0, 'BF_N': 1.5, 'HX_E': 1.5, 'X': -2.0}
    }
  ),
  PersonalityQuestion(
    id: 92,
    question: "Face au changement de vie radical (ex: déménager à l'étranger) :",
    options: [
      "Une terreur insurmontable.",
      "Un stress important mais une adaptation possible.",
      "Une excitation stimulante.",
      "Un besoin vital de renouveau régulier."
    ],
    weights: {
      '0': {'S': 2.0, 'J': 1.5, 'BF_O': -2.0, 'BF_N': 1.5, 'HX_E': 1.5},
      '1': {'S': 1.0, 'BF_O': -0.5, 'HX_O': -0.5},
      '2': {'N': 1.0, 'P': 1.0, 'BF_O': 1.5, 'BF_E': 1.0, 'HX_O': 1.5},
      '3': {'N': 2.0, 'P': 2.0, 'BF_O': 2.0, 'BF_E': 1.5, 'HX_O': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 93,
    question: "Vous préférez être entouré(e) de gens :",
    options: [
      "Sérieux, travailleurs et fiables.",
      "Chaleureux, bienveillants et joyeux.",
      "Intelligents, originaux et décalés.",
      "Ambitieux, puissants et influents."
    ],
    weights: {
      '0': {'S': 2.0, 'J': 2.0, 'BF_C': 2.0, 'HX_C': 2.0},
      '1': {'F': 2.0, 'E': 1.0, 'BF_A': 1.5, 'BF_E': 1.0, 'X': 1.0},
      '2': {'N': 2.0, 'P': 1.0, 'BF_O': 2.0, 'HX_O': 2.0},
      '3': {'E': 1.5, 'T': 1.0, 'BF_E': 1.5, 'H': -2.0, 'X': 1.5}
    }
  ),
  PersonalityQuestion(
    id: 94,
    question: "Quelle est votre plus grande peur ?",
    options: [
      "L'échec et le jugement social.",
      "La solitude et l'abandon.",
      "L'ennui et le manque de sens.",
      "La perte de contrôle et de liberté."
    ],
    weights: {
      '0': {'J': 1.0, 'S': 1.0, 'BF_N': 1.5, 'HX_E': 1.0},
      '1': {'F': 1.5, 'E': 1.0, 'BF_N': 1.5, 'BF_A': 1.0, 'HX_E': 2.0},
      '2': {'N': 2.0, 'P': 1.0, 'BF_O': 1.5, 'HX_O': 1.5},
      '3': {'T': 1.0, 'P': 2.0, 'BF_A': -1.0, 'BF_C': -1.0}
    }
  ),
  PersonalityQuestion(
    id: 95,
    question: "Si vous pouviez voyager dans le temps, vous iriez :",
    options: [
      "Dans le passé pour corriger mes erreurs personnelles.",
      "À une époque historique glorieuse pour vivre la tradition.",
      "Dans un futur proche pour voir les innovations technologiques.",
      "Dans un futur très lointain pour découvrir le destin de l'univers."
    ],
    weights: {
      '0': {'I': 1.0, 'F': 1.0, 'BF_N': 1.5, 'HX_E': 1.5},
      '1': {'S': 2.0, 'J': 1.0, 'BF_O': -1.5, 'HX_O': -1.5},
      '2': {'N': 1.0, 'T': 1.0, 'BF_O': 1.5, 'HX_O': 1.5},
      '3': {'N': 2.0, 'P': 1.0, 'BF_O': 2.0, 'HX_O': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 96,
    question: "Votre rapport à la parole :",
    options: [
      "Je pèse chaque mot avant de parler.",
      "Je parle quand c'est nécessaire.",
      "Je parle beaucoup, j'ai besoin d'exprimer mes idées par la voix.",
      "Je parle souvent plus vite que je ne réfléchis."
    ],
    weights: {
      '0': {'I': 2.0, 'J': 1.5, 'BF_E': -2.0, 'BF_C': 1.0, 'X': -2.0},
      '1': {'I': 1.0, 'T': 1.0, 'BF_E': -0.5, 'X': -0.5},
      '2': {'E': 1.5, 'P': 1.0, 'BF_E': 1.5, 'X': 1.5},
      '3': {'E': 2.0, 'P': 2.0, 'BF_E': 2.0, 'BF_N': 0.5, 'X': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 97,
    question: "Face à une menace physique immédiate :",
    options: [
      "Je me bats avec courage (ou rage).",
      "Je cherche une solution de fuite ou de négociation.",
      "Je reste paralysé(e) par la peur.",
      "Je ne réalise l'événement que bien après."
    ],
    weights: {
      '0': {'E': 1.5, 'T': 1.0, 'BF_E': 1.0, 'BF_N': -1.5, 'HX_E': -1.5, 'X': 1.0},
      '1': {'T': 1.0, 'P': 1.0, 'BF_N': -0.5, 'HX_E': -0.5},
      '2': {'F': 1.0, 'BF_N': 2.0, 'HX_E': 2.0},
      '3': {'I': 1.0, 'N': 1.0, 'BF_N': 1.0, 'HX_E': 1.0}
    }
  ),
  PersonalityQuestion(
    id: 98,
    question: "Quel animal vous ressemble le plus ?",
    options: [
      "La fourmi (travailleur, ordonné).",
      "Le chien (fidèle, affectueux, protecteur).",
      "Le chat (indépendant, curieux, sélectif).",
      "Le lion (dominant, fier, ambitieux)."
    ],
    weights: {
      '0': {'S': 1.0, 'J': 2.0, 'BF_C': 2.0, 'HX_C': 2.0},
      '1': {'F': 2.0, 'E': 0.5, 'BF_A': 2.0, 'BF_E': 1.0, 'HX_A': 2.0, 'X': 1.0},
      '2': {'I': 2.0, 'N': 1.0, 'BF_E': -1.5, 'BF_O': 1.0, 'X': -1.5},
      '3': {'E': 1.5, 'T': 1.0, 'BF_E': 1.5, 'H': -1.5, 'X': 1.5}
    }
  ),
  PersonalityQuestion(
    id: 99,
    question: "Comment voudriez-vous qu'on se souvienne de vous ?",
    options: [
      "Comme d'une personne droite et intègre.",
      "Comme d'une personne qui aimait passionnément les autres.",
      "Comme d'un esprit brillant ayant apporté de nouvelles idées.",
      "Comme d'un gagneur ayant marqué son époque."
    ],
    weights: {
      '0': {'J': 1.5, 'BF_C': 1.0, 'BF_A': 1.0, 'H': 2.0, 'HX_C': 1.0},
      '1': {'F': 2.0, 'E': 1.0, 'BF_A': 2.0, 'HX_A': 2.0, 'HX_E': 1.0},
      '2': {'N': 2.0, 'T': 1.0, 'BF_O': 2.0, 'HX_O': 2.0},
      '3': {'E': 2.0, 'S': 1.0, 'BF_E': 2.0, 'H': -2.0, 'X': 2.0}
    }
  ),
  PersonalityQuestion(
    id: 100,
    question: "Dernière question : la vie est pour vous...",
    options: [
      "Un devoir à accomplir.",
      "Un mystère à chérir.",
      "Une aventure à explorer.",
      "Un défi à remporter."
    ],
    weights: {
      '0': {'S': 1.0, 'J': 2.0, 'BF_C': 2.0, 'HX_C': 2.0},
      '1': {'F': 1.5, 'N': 1.0, 'BF_O': 1.0, 'HX_E': 1.0},
      '2': {'N': 2.0, 'P': 1.5, 'BF_O': 2.0, 'HX_O': 2.0},
      '3': {'T': 1.5, 'E': 1.0, 'BF_E': 1.5, 'H': -1.0, 'X': 1.5}
    }
  ),
];
