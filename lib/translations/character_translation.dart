class CharacterTranslation {
  // Tradução dos nomes dos personagens.
  static const Map<String, String> _names = {
    'Freezer': 'Freeza',
    'Celula': 'Cell',
    'Krillin': 'Kuririn',
    'Master Roshi': 'Mestre Kame',
    'Launch': 'Lunch',
    'Android 17': 'Androide 17',
    'Android 16': 'Androide 16',
    'Android 19': 'Androide 19',
    'Android 20 (Dr. Gero)': 'Androide 20 (Dr. Gero)',
    'Android 13': 'Androide 13',
    'Android 14': 'Androide 14',
    'Android 15': 'Androide 15',
    'Android 18': 'Androide 18',
    'Kibito-Shin': 'Kibitoshin',
    'Kaio del norte (Kaito)': 'Kaioh do Norte (Kaito)',
    'Kaio del Sur': 'Kaioh do Sul',
    'Kaio del este': 'Kaioh do Leste',
    'Kaio del Oeste': 'Kaioh do Oeste',
    'Gran Kaio': 'Grande Kaioh',
    'Kaio-shin del Este': 'Kaiohshin do Leste',
    'Kaio-shin del Norte': 'Kaiohshin do Norte',
    'Kaio-shin del Sur': 'Kaiohshin do Sul',
    'Kaio-shin del Oeste': 'Kaiohshin do Oeste',
    'Gran Kaio-shin': 'Grande Kaiohshin',
    'Grand Priest': 'Grande Sacerdote',
  };

  static String translateName(String name) {
    final normalizedName = name.trim();
    return _names[normalizedName] ?? normalizedName;
  }

  // Tradução das raças.
  static const Map<String, String> _races = {
    'Saiyan': 'Saiyajin',
    'Namekian': 'Namekuseijin',
    'Human': 'Humano',
    'Frieza Race': 'Raça de Freeza',
    'Android': 'Androide',
    'Majin': 'Majin',
    'God': 'Deus',
    'Angel': 'Anjo',
    'Unknown': 'Desconhecida',
    'Jiren Race': 'Raça de Jiren',
    'Evil': 'Maligno',
    'Nucleico benigno': 'Nucleico benigno',
    'Nucleico': 'Nucleico',
  };

  static String translateRace(String race) {
    return _races[race.trim()] ?? race;
  }

  // Tradução dos gêneros.
  static const Map<String, String> _genders = {
    'Male': 'Masculino',
    'Female': 'Feminino',
  };

  static String translateGender(String gender) {
    return _genders[gender.trim()] ?? gender;
  }

  // Tradução das afiliações.
  static const Map<String, String> _affiliations = {
    'Z Fighter': 'Guerreiro Z',
    'Army of Frieza': 'Exército de Freeza',
    'Freelancer': 'Independente',
    'Other': 'Outros',
    'Villain': 'Vilão',
    'Assistant of Beerus': 'Assistente de Bills',
    'Pride Troopers': 'Tropas do Orgulho',
    'Assistant of Vermoud': 'Assistente de Vermoud',
  };

  static String translateAffiliation(String affiliation) {
    return _affiliations[affiliation.trim()] ?? affiliation;
  }

  // Tradução das descrições, identificadas pelo ID do personagem.
  static const Map<int, String> _descriptions = {
    1: 'O protagonista da série, conhecido por seu grande poder e personalidade amigável. Originalmente, foi enviado à Terra ainda bebê, com a missão de conquistá-la. No entanto, após cair de um barranco e sofrer um forte golpe, que quase o matou, perdeu a memória e seus instintos violentos, passando a crescer com um coração puro e bondoso, mas conservando os poderes de sua raça. Na nova continuidade de Dragon Ball, é estabelecido que ele foi enviado por seus pais à Terra para sobreviver à destruição de seu planeta por Freeza. Mais tarde, Kakarotto, agora conhecido como Son Goku, tornou-se príncipe consorte do Monte Fry-pan e líder dos Guerreiros Z, além de grande defensor da Terra e do Universo 7, protegendo-os da destruição inúmeras vezes, embora não se considere um herói ou salvador.',

    2: 'Príncipe dos Saiyajins, inicialmente um vilão, mas que posteriormente se une aos Guerreiros Z. Apesar de ter desempenhado um papel antagônico no início de Dragon Ball Z, Vegeta decide se rebelar contra o Império de Freeza, tornando-se um aliado importante dos Guerreiros Z. Com o passar do tempo, muda sua maneira de agir e decide permanecer na Terra para lutar ao lado deles contra as adversidades. Junto com Piccolo, é um dos antigos inimigos de Goku que evoluíram de vilões e anti-heróis para heróis ao longo da história, tornando-se o segundo protagonista da série.',

    3: 'É um namekuseijin que surgiu após ser criado nos últimos momentos de vida de seu pai, sendo sua reencarnação atual. Embora inicialmente fosse o grande inimigo de Son Goku, com o passar do tempo tornou-se menos maligno, até se transformar em um ser bondoso e membro dos Guerreiros Z. Também passou a desenvolver carinho por seu discípulo Son Gohan, a quem considerava uma espécie de filho, criando com ele um forte laço de amizade.',

    4: 'Bulma é a protagonista feminina do mangá Dragon Ball e de suas adaptações para anime, incluindo Dragon Ball, Dragon Ball Z, Dragon Ball Super e Dragon Ball GT. É filha do Dr. Brief e de sua esposa Panchy, irmã mais nova de Tights e grande amiga de Son Goku, com quem inicia a busca pelas Esferas do Dragão. Em Dragon Ball Z, teve Trunks, seu filho mais velho com Vegeta, sua filha Bra e também seu filho adulto de uma linha temporal alternativa, Trunks do Futuro.',

    5: 'Freeza é o tirano espacial e o principal antagonista da Saga de Freeza.',

    6: 'Zarbon é um dos subordinados de Freeza e um poderoso lutador.',

    7: 'Dodoria é outro subordinado de Freeza, conhecido por sua brutalidade.',

    8: 'Ginyu é o líder da elite de mercenários de maior prestígio do Exército de Freeza, conhecida como Forças Especiais Ginyu, nome dado em sua homenagem.',

    9: 'Cell é um bioandroide criado pelo computador do Dr. Gero. Veio do futuro da linha temporal 3 com a intenção de se vingar de Goku por ter derrotado o Exército Red Ribbon e destruído o sonho de seu criador: dominar o mundo. É o principal antagonista do Arco dos Androides e Cell.',

    10: 'Gohan é um dos personagens principais de Dragon Ball Z, Dragon Ball Super e Dragon Ball GT. É um híbrido de Saiyajin e humano terráqueo. É o primeiro filho de Son Goku e Chi-Chi, irmão mais velho de Son Goten, marido de Videl e pai de Pan.',

    11: 'Amigo próximo de Goku e guerreiro corajoso, é um personagem do mangá e anime Dragon Ball. É um dos principais discípulos de Kame-Sen’nin, membro dos Guerreiros Z e melhor amigo de Son Goku. Ao lado de Bulma, é um dos principais personagens coadjuvantes de Dragon Ball, Dragon Ball Z e Dragon Ball Super. Também aparece em Dragon Ball GT como personagem secundário. No Arco de Majin Boo, afasta-se das artes marciais e decide formar uma família, tornando-se marido da Androide Número 18 e pai de Marron.',

    12: 'Mestre das artes marciais e membro dos Guerreiros Z. É um personagem que aparece nos mangás e animes Dragon Ball, Dragon Ball Z, Dragon Ball GT e, posteriormente, Dragon Ball Super.',

    13: 'Lutador que costumava ser um bandido do deserto.',

    14: 'Esposa de Goku e mãe de Gohan. É a princesa do Monte Fry-pan, filha da falecida rainha dessa montanha e do Rei Gyuma. Conheceu Son Goku quando ainda era criança e, anos mais tarde, durante a adolescência, tornou-se sua esposa e uma mãe rigorosa, mas amorosa, de Gohan e Goten.',

    15: 'Gotenks é o resultado da Dança da Fusão realizada corretamente por Goten e Trunks.',

    16: 'Filho de Vegeta e Bulma. É um híbrido de humano terráqueo e Saiyajin, nascido na Terra. É apresentado no Arco dos Androides e Cell. Mais tarde, quando jovem, torna-se um lutador de artes marciais, o melhor amigo de Son Goten e irmão mais velho de sua irmã Bra.',

    17: 'Mestre de artes marciais e mentor de Goku. Conhecido pelo nome de Muten Roshi, já foi considerado o terráqueo mais forte da Terra. Muitas pessoas se lembram dele como o Deus das Artes Marciais, mas, antes de conquistar esse título, precisou treinar e estudar artes marciais com seu mestre Mutaito e seu eterno rival Tsuru-Sen’nin.',

    18: 'É um Saiyajin de classe baixa originário do Planeta Vegeta, no Universo 7. Pertence ao Exército Saiyajin, liderado pelo Rei Vegeta, e é o chefe de seu esquadrão durante a anexação do planeta pelas forças coloniais do Império de Freeza. É marido de Gine e pai biológico de Kakarotto e Raditz.',

    19: 'Personagem que sofre mudanças de personalidade ao espirrar. É uma das personagens principais do mangá Dragon Ball e de seu anime homônimo. Lunch é uma garota que apresenta um transtorno de dupla personalidade que, devido a suas reações alérgicas, faz com que alterne entre duas personalidades diferentes. Nenhuma delas se lembra do que a outra fez ou disse.',

    20: 'Lutador humano famoso por receber o crédito pelas vitórias dos Guerreiros Z.',

    21: 'Sucessor de Piccolo como o novo protetor namekuseijin da Terra. É um pequeno namekuseijin que vivia na aldeia de Moori, junto de seu irmão Scargo e de outros membros de sua espécie. É o filho número 108 do Grande Patriarca e, posteriormente, torna-se o Deus da Terra, substituindo o antigo Deus.',

    22: 'Antes de ser sequestrado, era o irmão gêmeo da Androide Número 18. Assim como ela, era um humano comum antes de ambos serem sequestrados pelo Dr. Gero, motivo pelo qual o odeiam. Após sua transformação em androide, recebeu um chip com o objetivo de destruir Son Goku, que havia derrotado o Exército Red Ribbon em sua juventude. Por ser considerado defeituoso, já que não queria ser escravo de ninguém, o Dr. Gero instalou nos dois irmãos um dispositivo de desligamento para interrompê-los em caso de desobediência. Quando o cientista os despertou, o ressentimento e a rebeldia de 17 eram tão grandes que ele destruiu o controle que poderia prendê-lo novamente e, em seguida, matou seu próprio criador. Sua situação se voltou contra ele, pois Cell tinha como missão absorver os androides 17 e 18 para completar seu desenvolvimento e se tornar Cell Perfeito.',

    23: 'Androide 16 é um androide gigante conhecido por seu amor à natureza e à vida.',

    24: 'Androide 19 é um dos androides criados pelo Dr. Gero.',

    25: 'Dr. Gero é o cientista responsável pela criação dos androides 17, 18 e 19.',

    26: 'Androide 13 é um androide perigoso que aparece no filme O Retorno de Cooler.',

    27: 'Androide 14 é outro androide que aparece no mesmo filme que o Androide 13.',

    28: 'Androide 15 é outro androide que aparece no mesmo filme que o Androide 13.',

    29: 'É um namekuseijin, habitante do planeta Namek, que se destaca por fazer parte dos poucos membros da linhagem guerreira e por ser um dos mais poderosos entre eles, ao lado de Piccolo.',

    30: 'É filho de Bardock e Gine e irmão mais velho de Son Goku. É um dos poucos Saiyajins que sobreviveram à destruição do Planeta Vegeta e fazia parte da equipe de Vegeta. É o primeiro antagonista de Dragon Ball Z.',

    31: 'Também conhecido como Bóbidi ou Bábidi, é um poderoso feiticeiro madoshi, filho do grande mago Bibbidi e fundador da família Majin. A letra M que ambos carregam no cinto de suas roupas também aparece na testa daqueles que são possuídos para fazer parte da família Majin.',

    32: 'Também conhecido como Boo original, é a forma original e pura de Majin Boo, além de ser a última forma de Boo apresentada em Dragon Ball Z.',

    33: 'Bills, também conhecido como Beerus ou Beers, é o Deus da Destruição. Foi apresentado no filme Dragon Ball Z: A Batalha dos Deuses, no qual é o principal antagonista, e também aparece no mangá e no anime Dragon Ball Super como personagem principal. Ocupa o posto de Deus da Destruição do Universo 7, onde se desenvolve a história de Dragon Ball.',

    34: 'Whis é um dos filhos do Grande Sacerdote e irmão mais novo de Vados, Korn e Kus. É o anjo guia responsável por auxiliar e servir como mestre ao Deus da Destruição do Universo 7, Beerus.',

    35: 'Zeno é o ser supremo do multiverso e possui um poder avassalador. Também conhecido como Rei de Tudo ou Zen Oo, é o governante e deus absoluto de todos os universos e a autoridade máxima de tudo o que existe em Dragon Ball.',

    37: 'É a fusão entre Shin e Kibito. Os dois foram unidos permanentemente por meio dos lendários brincos Potara. Atualmente, estão separados graças a um desejo concedido pelas Esferas do Dragão de Namek.',

    38: 'Jiren é um poderoso lutador do Universo 11 e um dos adversários mais formidáveis do Torneio do Poder.',

    39: 'Toppo é o líder das Tropas do Orgulho, guerreiros da justiça do Universo 11 que atuam como protetores da paz e super-heróis do bem. Foi treinado pela anja guia Marcarita e tornou-se candidato ao posto de futuro Deus da Destruição de seu universo.',

    40: 'Dyspo é um dos membros da equipe do Universo 11 e um dos soldados mais poderosos das Tropas do Orgulho, ao lado de Jiren e de seu líder, Toppo.',

    42: 'Marcarita é a anja guia do Universo 11, serva e mestra de artes marciais do Deus da Destruição Vermoud. É uma personagem do Arco da Sobrevivência Universal de Dragon Ball Super.',

    43: 'É o indivíduo que atualmente ocupa o cargo de Deus da Destruição do Universo 11, posição que conquistou após deixar sua função como Soldado do Orgulho nas Tropas do Orgulho.',

    44: 'O Grande Sacerdote é o supervisor do torneio e um dos seres mais poderosos. É o ministro dos Reis de Tudo e um anjo que atua como conselheiro próximo e guia de Zenon e do Zenon do Futuro. De tempos em tempos, faz cumprir os decretos divinos dos Zenos e recebe convidados em seu palácio. Também é pai de treze anjos, dos quais doze servem aos Deuses da Destruição. Por sua posição e poder, talvez seja o segundo ser mais forte do multiverso.',

    63: 'É o deus responsável por administrar as Galáxias do Norte, o quadrante norte do Universo 7, e supervisionar os deuses dos planetas dessa região, como Kami na Terra.',

    64: 'É a irmã gêmea do Androide Número 17 e uma androide criada a partir de uma base humana pelo Dr. Gero, com o único objetivo de destruir Goku.',

    65: 'Gogeta é a fusão resultante de Son Goku e Vegeta quando realizam corretamente a Dança da Fusão para enfrentar Broly. Sua voz combina as vozes de Goku e Vegeta. Reunindo o poder dos dois, a astúcia e perspicácia de Vegeta e a extraordinária habilidade de Goku nas artes marciais, é um dos guerreiros mais temíveis de toda a série.',

    66: 'Vegetto é o personagem mais forte do mangá original e um dos mais poderosos de toda a série. Seu poder resulta da combinação do poder máximo de Goku e Vegeta, multiplicando várias vezes sua força. É uma das fusões mais poderosas da franquia.',

    67: 'Janemba é um demônio de pura maldade e grande poder maligno. Foi criado a partir das ações de um jovem ogro chamado Psyche Oni, responsável por vigiar a máquina purificadora de almas. A máquina explode devido à falta de cuidado do ogro, e as almas malignas acabam usando seu corpo como hospedeiro, dando origem a esse demônio.',

    68: 'Broly é um Saiyajin que possui um poder gigantesco e incontrolável, que se manifesta em toda a sua intensidade quando se transforma no Super Saiyajin Lendário. Mesmo quando ainda era bebê, seu nível de poder já alcançava números imensos, provocando espanto e preocupação entre os membros de sua raça.',

    69: 'O Kaioh do Sul é uma das poucas referências que temos aos outros deuses Kaioh no mangá, além do Kaioh do Norte. É o único Kaioh, junto com o Kaioh do Norte, a aparecer no mangá e um dos quatro que aparecem no anime, ao lado do Grande Kaioh.',

    70: 'A Kaioh do Leste é uma Kaioh que aparece somente no anime. Gosta de desafios e de treinar intensamente seus discípulos, que se destacam por serem guerreiros muito velozes, como Chapuchai.',

    71: 'O Kaioh do Oeste é rival do Kaioh do Norte. Como seu nome indica, controla a galáxia do Oeste.',

    72: 'O Grande Kaioh é o Kaioh de maior importância do Outro Mundo e o deus responsável por administrar os demais Kaios, para que cuidem de seus respectivos setores da galáxia. Sua aparência é a de um senhor idoso, com uma longa barba grisalha e óculos escuros que nunca tira. Possui seu próprio planeta, o Planeta do Grande Kaioh, cuja gravidade é dez vezes maior que a da Terra.',

    73: 'É um dos Kaiohshins, os deuses da criação responsáveis por criar vida em todo o Universo 7 e protegê-lo de ameaças supremas. Anteriormente, era responsável por proteger a região leste do universo. Após a morte dos outros Kaiohshins pelas mãos de Majin Boo, tornou-se o principal Kaiohshin do Universo 7.',

    74: 'O Kaiohshin do Norte é outro dos Kaiohshins que viveu ao lado dos demais Kaiohshins e do Dai Kaiohshin há cinco milhões de anos e lutou contra Majin Boo.',

    75: 'O Kaiohshin do Sul foi o governante do quadrante sul do universo e era o mais poderoso entre os Kaiohshins.',

    76: 'A Kaiohshin do Oeste é uma Kaiohshin que viveu ao lado de seus companheiros e foi a primeira a morrer na terrível batalha travada contra Majin Boo há cinco milhões de anos.',

    77: 'O Grande Kaiohshin era o principal Kaiohshin do Universo 7 e supervisor dos outros Kaiohshins desse mesmo universo. Após ser absorvido por Majin Boo, tornou-se a personalidade dominante em Boo Gordo, permanecendo até hoje dentro de seu corpo por meio de seu espírito.',

    78: 'Kibito é o ajudante e guarda-costas do Kaiohshin do Leste. É um combatente experiente e possui alguns poderes curativos e mágicos, de acordo com sua função. Sua técnica mais conhecida é o Kai-Kai.',
  };

  static String translateDescription(int id, String? original) {
    return _descriptions[id] ?? original ?? 'Descrição não disponível.';
  }

  // Tradução das unidades de grandeza dos valores de Ki.
// Tradução das unidades de grandeza dos valores de Ki.
  static const Map<String, String> _kiUnits = {
    'thousand': 'Mil',
    'million': 'Milhões',
    'millions': 'Milhões',
    'billion': 'Bilhões',
    'billions': 'Bilhões',
    'trillion': 'Trilhões',
    'trillions': 'Trilhões',
    'quadrillion': 'Quadrilhões',
    'quadrillions': 'Quadrilhões',
    'quintillion': 'Quintilhões',
    'quintillions': 'Quintilhões',
    'sextillion': 'Sextilhões',
    'sextillions': 'Sextilhões',
    'septillion': 'Septilhões',
    'septllion': 'Septilhões',
    'googolplex': 'Googolplex',
  };

  static String translateKi(String value) {
    final normalizedValue = value.trim();

    // Traduz valores desconhecidos.
    if (normalizedValue.toLowerCase() == 'unknown') {
      return 'Desconhecido';
    }

    final parts = normalizedValue.split(RegExp(r'\s+'));

    if (parts.length < 2) {
      return normalizedValue;
    }

    final number = parts.first;
    final unit = parts.sublist(1).join(' ').toLowerCase();

    final translatedUnit = _kiUnits[unit];

    if (translatedUnit == null) {
      return normalizedValue;
    }

    // Converte o separador decimal para o padrão brasileiro.
    final translatedNumber = RegExp(r'^\d+\.\d+$').hasMatch(number)
        ? number.replaceFirst('.', ',')
        : number;

    return '$translatedNumber $translatedUnit';
  }
}
