# Dragon Ball ExploraAPI

<p align="center">
  <img src="assets/images/dragon_ball_exploraapi.png" alt="Dragon Ball ExploraAPI" width="280">
</p>

<p align="center">
  Um aplicativo mobile desenvolvido em Flutter para explorar personagens e planetas do universo Dragon Ball por meio de uma API REST.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-Framework-02569B?logo=flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/Dart-Language-0175C2?logo=dart&logoColor=white" alt="Dart">
  <img src="https://img.shields.io/badge/API-REST-orange" alt="REST API">
  <img src="https://img.shields.io/badge/Status-Concluído-success" alt="Status">
</p>

---

## Sobre o projeto

O **Dragon Ball ExploraAPI** é um aplicativo mobile desenvolvido como parte de uma atividade
acadêmica, com o objetivo de praticar o consumo de APIs REST e a construção de interfaces utilizando
Flutter.

O aplicativo utiliza a [Dragon Ball API](https://web.dragonball-api.com/) para apresentar
informações sobre personagens e planetas do universo Dragon Ball, permitindo que o usuário explore
os dados, consulte detalhes individuais e navegue entre entidades relacionadas.

A aplicação foi desenvolvida considerando boas práticas de organização, separação de
responsabilidades, reutilização de componentes e tratamento dos diferentes estados de uma requisição
HTTP.

## Funcionalidades

### Catálogo de personagens e planetas

- Consulta de personagens e planetas diretamente da API.
- Exibição de imagens, nomes e informações resumidas.
- Alternância entre as categorias de personagens e planetas.
- Paginação dos resultados.

### Pesquisa

- Pesquisa de personagens e planetas por nome.
- Busca considerando os nomes exibidos na aplicação, inclusive os traduzidos.
- Pesquisa independente da página atual do catálogo.

### Telas de detalhes

- Exibição de informações completas dos personagens.
- Exibição de informações completas dos planetas.
- Apresentação de descrições, imagens e atributos específicos.
- Identificação do planeta de origem de cada personagem.
- Listagem dos habitantes de cada planeta.

### Navegação entre entidades

- Acesso aos detalhes de um personagem a partir da lista de habitantes de um planeta.
- Acesso aos detalhes de um planeta a partir do planeta de origem de um personagem.
- Navegação utilizando `Navigator.push` e `MaterialPageRoute`.

### Internacionalização e tradução dos dados

- Interface apresentada em português brasileiro.
- Tradução de nomes, raças, gêneros, afiliações e descrições selecionadas.
- Tradução de unidades de poder e valores não informados.
- Preservação dos nomes que já são utilizados universalmente.

### Tratamento de estados e erros

- Indicadores de carregamento durante as requisições.
- Mensagens para resultados vazios.
- Apresentação de mensagens quando ocorre uma falha na comunicação com a API.
- Opção para tentar novamente após uma falha.
- Tratamento de imagens indisponíveis.

---

## Demonstração

Os GIFs abaixo apresentam os principais fluxos de navegação, funcionalidades e tratamentos de estado do aplicativo.

### 1. Exploração inicial e catálogo de personagens

<p align="center">
  <img src="assets/gifs/demonstracao_1.gif" alt="Tela inicial, exploração e paginação de personagens" width="280">
</p>

Apresenta a tela inicial, o acesso ao catálogo por meio do botão **Explorar** e a navegação entre as páginas de personagens.

### 2. Pesquisa e navegação entre personagem e planeta

<p align="center">
  <img src="assets/gifs/demonstracao_2.gif" alt="Pesquisa de Android 18 e navegação para o planeta Terra" width="280">
</p>

Pesquisa a personagem **Android 18**, acessa seus detalhes e navega até o planeta de origem, **Terra**.

### 3. Catálogo de planetas e paginação

<p align="center">
  <img src="assets/gifs/demonstracao_3.gif" alt="Catálogo de planetas e navegação entre páginas" width="280">
</p>

Apresenta a seção de planetas e demonstra a navegação completa entre as páginas do catálogo.

### 4. Pesquisa e navegação entre planeta e personagem

<p align="center">
  <img src="assets/gifs/demonstracao_4.gif" alt="Pesquisa do planeta Freeza N 79 e navegação para o personagem Freeza" width="280">
</p>

Pesquisa o planeta **Freeza N 79**, acessa seus detalhes e navega até o personagem **Freeza** por meio da lista de habitantes.

### 5. Estado vazio da pesquisa

<p align="center">
  <img src="assets/gifs/demonstracao_5.gif" alt="Pesquisa sem resultados nas seções de personagens e planetas" width="280">
</p>

Demonstra o comportamento da pesquisa ao buscar por **Flutter** nas seções de personagens e planetas, apresentando o estado vazio quando nenhum resultado é encontrado.

### 6. Tratamento de erro e ausência de conexão

<p align="center">
  <img src="assets/gifs/demonstracao_6.gif" alt="Mensagem de erro ao acessar o aplicativo sem conexão com a internet" width="280">
</p>

Simula o acesso ao aplicativo sem conexão com a internet, demonstrando a mensagem de erro e a orientação para verificar a conectividade.

---

## Arquitetura do projeto

O projeto foi organizado de maneira modular, separando as responsabilidades em diretórios
específicos. Essa estrutura facilita a manutenção, a leitura do código e a evolução da aplicação.

```text
lib/
├── main.dart
│
├── models/
│   ├── character.dart
│   ├── planet.dart
│   └── paginated_result.dart
│
├── screens/
│   ├── splash_screen.dart
│   ├── home_screen.dart
│   ├── character_detail_screen.dart
│   └── planet_detail_screen.dart
│
├── services/
│   └── api_service.dart
│
├── translations/
│   ├── character_translation.dart
│   └── planet_translation.dart
│
├── theme/
│   └── theme.dart
│
└── widgets/
    ├── catalog_search_field.dart
    ├── catalog_item_card.dart
    ├── catalog_list.dart
    ├── catalog_pagination.dart
    ├── loading_state.dart
    ├── empty_state.dart
    └── error_state.dart
```

### Organização das responsabilidades

**`main.dart` — Inicialização da aplicação**

Ponto de entrada do aplicativo. Responsável por inicializar o Flutter e configurar o `MaterialApp`,
incluindo o tema e a tela inicial.

**`models/` — Modelos de dados**

Responsável por representar as entidades recebidas da API em classes Dart.

- `character.dart`: representa os personagens, seus atributos e o planeta de origem.
- `planet.dart`: representa os planetas e seus habitantes.
- `paginated_result.dart`: representa os resultados paginados retornados pela API.

Os modelos utilizam métodos `factory fromJson` para converter os dados JSON em objetos Dart,
facilitando o acesso às informações no restante da aplicação.

**`screens/` — Telas da aplicação**

Contém as telas responsáveis pela apresentação dos dados e pela interação com o usuário.

- `splash_screen.dart`: tela de abertura.
- `home_screen.dart`: apresenta o catálogo, a pesquisa, a seleção de categorias e a paginação.
- `character_detail_screen.dart`: apresenta as informações detalhadas de um personagem, incluindo
  seu planeta de origem.
- `planet_detail_screen.dart`: apresenta as informações de um planeta e seus habitantes.

As telas de detalhes também permitem a navegação entre entidades relacionadas.

**`services/` — Comunicação com a API**

O arquivo `api_service.dart` centraliza as requisições HTTP realizadas pela aplicação.

É responsável por consultar personagens e planetas, obter informações individuais e tratar a
conversão das respostas recebidas para os respectivos modelos.

Essa separação evita que as telas precisem implementar diretamente a comunicação com a API.

**`translations/` — Tradução dos dados**

Contém as classes responsáveis por adaptar determinadas informações recebidas da API para português
brasileiro.

- `character_translation.dart`: traduções relacionadas aos personagens.
- `planet_translation.dart`: traduções relacionadas aos planetas.

As traduções são aplicadas durante a conversão dos dados, mantendo os modelos preparados para
apresentar as informações no idioma da aplicação sem alterar a fonte original dos dados.

**`theme/` — Identidade visual**

O arquivo `theme.dart` centraliza as cores e configurações do tema visual, permitindo manter a
consistência da interface e facilitar futuras alterações.

**`widgets/` — Componentes reutilizáveis**

Contém componentes independentes utilizados em diferentes partes da aplicação.

- `catalog_search_field.dart`: campo de pesquisa do catálogo.
- `catalog_item_card.dart`: cartão reutilizável para apresentar personagens e planetas.
- `catalog_list.dart`: estrutura responsável pela apresentação da lista de itens.
- `catalog_pagination.dart`: controles de navegação entre páginas.
- `loading_state.dart`: apresentação do estado de carregamento.
- `empty_state.dart`: apresentação de mensagens quando não existem resultados.
- `error_state.dart`: apresentação de erros e possibilidade de tentar novamente.

A reutilização desses componentes reduz a duplicação de código e mantém um padrão visual e funcional
entre as telas.

---

## Tecnologias e recursos utilizados

| Tecnologia / Recurso | Utilização                                            |
|----------------------|-------------------------------------------------------|
| Flutter              | Desenvolvimento da interface mobile                   |
| Dart                 | Linguagem de programação                              |
| Material Design      | Componentes e estrutura visual                        |
| HTTP                 | Comunicação com a API REST                            |
| JSON                 | Formato de transferência dos dados                    |
| Future e async/await | Operações assíncronas                                 |
| FutureBuilder        | Gerenciamento dos estados de carregamento e resultado |
| Navigator            | Navegação entre telas                                 |
| MaterialPageRoute    | Criação das rotas de navegação                        |
| Factory fromJson     | Conversão de JSON para modelos Dart                   |

## API utilizada

O projeto utiliza a **Dragon Ball API**, uma API REST que disponibiliza informações sobre
personagens, planetas e outros elementos do universo Dragon Ball.

- Documentação e informações: [Dragon Ball API](https://web.dragonball-api.com/)
- Endereço-base: `https://dragonball-api.com/api`

Principais recursos utilizados:

| Recurso                | Endpoint           |
|------------------------|--------------------|
| Personagens            | `/characters`      |
| Detalhes de personagem | `/characters/{id}` |
| Planetas               | `/planets`         |
| Detalhes de planeta    | `/planets/{id}`    |

Os dados são obtidos dinamicamente da API, sem depender de listas locais estáticas para alimentar o
catálogo.

## Como executar o projeto

### Pré-requisitos

Antes de executar a aplicação, é necessário ter instalado:

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- [Dart SDK](https://dart.dev/get-dart)
- [Android Studio](https://developer.android.com/studio) ou outro ambiente compatível com Flutter.
- Emulador Android ou dispositivo físico configurado.

### Instalação

1. Clone o repositório:

```bash
git clone URL_DO_REPOSITORIO
```

2. Entre na pasta do projeto:

```bash
cd dragon_ball_exploraapi
```

3. Instale as dependências:

```bash
flutter pub get
```

4. Execute a aplicação:

```bash
flutter run
```

## Objetivos de aprendizagem

O desenvolvimento deste projeto permitiu praticar conceitos importantes do desenvolvimento mobile
com Flutter, especialmente:

- Consumo de APIs REST.
- Requisições HTTP e processamento de respostas JSON.
- Criação de modelos Dart.
- Programação assíncrona com `Future`, `async` e `await`.
- Gerenciamento de estados de carregamento, sucesso, vazio e erro.
- Navegação entre telas e passagem de objetos.
- Construção de componentes reutilizáveis.
- Organização de código e separação de responsabilidades.
- Tradução e adaptação de dados externos.
- Implementação de pesquisa e paginação.

---
## Aviso de direitos autorais

Dragon Ball, seus personagens, imagens e demais elementos da franquia são propriedades intelectuais de seus respectivos titulares, incluindo Akira Toriyama e Toei Animation.

Este projeto foi desenvolvido exclusivamente para fins educacionais e acadêmicos, sem finalidade comercial e sem reivindicar direitos sobre a obra original.

Agradeço ao **Antonio Alvarez Lopez**, criador e mantenedor da [Dragon Ball API](https://web.dragonball-api.com/), utilizada neste projeto. A API não é de nossa propriedade. Seu código-fonte está disponível em seu [repositório no GitHub](https://github.com/intentodepirata/api-dragonball).

---

<p align="center">
  Desenvolvido com Flutter e Dart.
</p>

<p align="center">
  <strong>Dragon Ball ExploraAPI</strong>
</p>