
class PlanetTranslation {
  static const Map<String, String> _names = {
    'Tierra': 'Terra',
    'Freezer No. 79': 'Freeza Nº 79',
    'Kaiō del Norte': 'Planeta do Kaioh do Norte',
    'Otro Mundo': 'Outro Mundo',
    'Planeta de Bills': 'Planeta de Bills',
    'Planeta del Gran Kaio': 'Planeta do Grande Kaioh',
    'Nucleo del Mundo': 'Núcleo do Mundo',
    'Planeta sagrado': 'Planeta Sagrado',
    'Nuevo Planeta Tsufrui': 'Novo Planeta Tsufuru',
    'Templo móvil del Rey de Todo': 'Templo Móvel do Rei de Tudo',
    'Tsufur (Universo 6)': 'Tsufuru (Universo 6)',
    'Desconocido': 'Desconhecido',
  };

  static String translateName(String name) {
    return _names[name.trim()] ?? name;
  }

  static const Map<int, String> _descriptions = {
    1: 'Planeta natal dos Namekuseijins. Foi cenário de batalhas importantes e da busca pelas Esferas do Dragão de Namek.',
    2: 'A Terra, também conhecida como Mundo do Dragão (Dragon World), é o principal planeta onde se desenvolve a história de Dragon Ball. Está localizada no Sistema Solar da Via Láctea das Galáxias do Norte, no Universo 7, sob a supervisão do Kaioh do Norte, e possui um equivalente no Universo 6. É o lar dos terráqueos e dos Guerreiros Z. Já foi atacada diversas vezes por inimigos poderosos.',
    3: 'O Planeta Vegeta, conhecido como Planeta Plant antes do fim da Guerra Saiyajin-Tsufurujin, no ano 730, é um planeta rochoso fictício da série de mangá e anime Dragon Ball. Localizava-se na Via Láctea das Galáxias do Norte, no Universo 7, até ser destruído por Freeza entre os anos 737 e 739. Era o planeta natal dos Saiyajins e foi destruído por Freeza. Anteriormente, era conhecido como Planeta Plant.',
    4: 'Planeta artificial utilizado por Freeza como base de operações e centro de clonagem.',
    5: 'Planeta habitado pelos Kanassanos e conhecido pelo confronto entre Bardock e seus habitantes.',
    6: 'Planeta onde Gohan e Kuririn encontraram as Esferas do Dragão para ressuscitar seus amigos durante a Saga de Namek.',
    7: 'Planeta onde Goku aprendeu a técnica da Transmissão Instantânea durante sua estadia.',
    11: 'O Planeta do Kaioh está localizado no final do longo Caminho da Serpente. É onde vivem o Kaioh do Norte, seu animal de estimação Bubbles, utilizado em seus treinamentos, e Gregory.',
    13: 'Makyo é um planeta que serve como fonte de energia para todos os seres malignos, especialmente Garlic Jr. O planeta aparece apenas durante a Saga de Garlic Jr., em Dragon Ball Z.',
    14: 'Planeta habitado pelos Babari. É um planeta rochoso do Universo 10, onde vivem os babarianos. Fez sua primeira aparição no episódio 54 de Dragon Ball Super. Foi também o local onde Tarble, irmão de Vegeta, buscou refúgio.',
    15: 'Planeta natal dos Tsufurujins, raça à qual pertencia o Dr. Raichi.',
    16: 'Sem informações disponíveis.',
    18: 'O Outro Mundo é o oposto do Mundo dos Vivos e representa, em Dragon Ball, o mundo dos mortos. É para lá que os personagens vão quando morrem e onde também residem as divindades superiores do universo. No episódio 53 do anime, o Outro Mundo foi descrito como a dimensão seguinte. O ato de desejar a ressurreição de uma pessoa morta por meio das Esferas do Dragão é chamado de trazê-la de volta a esta dimensão.',
    19: 'O Planeta de Bills é um corpo celeste localizado no Mundo dos Vivos do Universo 7. Apareceu pela primeira vez no filme Dragon Ball Z: A Batalha dos Deuses.',
    20: 'O Planeta do Grande Kaioh é o local onde acontece o Torneio de Artes Marciais do Outro Mundo, organizado em homenagem à morte do Kaioh do Norte (Kaito), com a participação de guerreiros poderosos.',
    21: 'O Núcleo do Mundo é o planeta natal de toda a espécie dos nucleicos. É de onde surgem os benevolentes Kaiohs e Kaiohshins, assim como os malignos Makaioh, Makaiohshins e Deuses Demoníacos.',
    22: 'O Planeta Sagrado está localizado no Reino dos Kaiohshins, onde residem os Kaiohshins do Universo 7. Não deve ser confundido com o Núcleo do Mundo. O Reino dos Kaiohshins, onde o planeta está localizado, é um território especial completamente separado do macrocosmo do Universo 7, ou seja, está separado do Outro Mundo, do Mundo dos Vivos e do Reino Demoníaco das Trevas.',
    23: 'O Novo Planeta Planta, também conhecido como Novo Planeta Tsufuru, é o nome dado ao novo lar dos Tsufurujins controlados por Baby Vegeta. Ele surgiu após um desejo concedido pelas Esferas do Dragão Definitivas, que restaurou o Planeta Plant em órbita da Terra.',
    24: 'O Templo Móvel do Rei de Tudo, também conhecido como sala do trono, é uma estrutura móvel onde ficam os tronos dos dois Reis de Tudo, no Local de Sobrevivência de Dragon Ball Super.',
    25: 'O Universo 11 é, como o próprio nome indica, o décimo primeiro dos doze universos existentes atualmente no mundo de Dragon Ball. É o universo gêmeo do Universo 2 e o local de origem das Tropas do Orgulho.',
  };

  static String translateDescription(int id, String? original) {
    return _descriptions[id] ?? original ?? 'Descrição não disponível.';
  }
}
