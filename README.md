# Biblioteca ADS

Aplicativo mobile desenvolvido em **Flutter** para o Trabalho Final de Sistemas Móveis — P2.

O projeto simula uma biblioteca digital voltada para estudantes de **Análise e Desenvolvimento de Sistemas**, permitindo buscar livros de tecnologia, visualizar detalhes e salvar favoritos localmente no dispositivo.

---

## Objetivo do projeto

O objetivo do aplicativo é oferecer uma forma simples e organizada de consultar referências de estudo relacionadas à área de tecnologia, como programação, desenvolvimento mobile, banco de dados, UX, algoritmos e engenharia de software.

A aplicação consome dados reais da API pública **Open Library**, exibe os resultados em cards, permite abrir uma tela de detalhes e possibilita salvar livros favoritos usando armazenamento local.

---

## Funcionalidades implementadas

- Tela inicial com sugestões de livros.
- Tela de busca por livros, temas ou tecnologias.
- Tela de favoritos salvos no dispositivo.
- Tela de detalhes do livro selecionado.
- Consumo de API REST pública.
- Salvamento local de favoritos.
- Navegação por menu inferior usando `BottomNavigationBar`.
- Navegação por menu lateral usando `Drawer`.
- Passagem de parâmetros entre telas.
- Componentes com estado (`StatefulWidget`).
- Componentes reutilizáveis separados em arquivos próprios.
- Animação de entrada com `FadeTransition` e `SlideTransition`.
- Tratamento de carregamento, erro e estado vazio.

---

## Tecnologias utilizadas

- **Flutter**
- **Dart**
- **Material Design 3**
- **API REST Open Library**
- **Armazenamento local com Shared Preferences**

---

## Bibliotecas utilizadas

As dependências principais estão no arquivo `pubspec.yaml`:

```yaml
http: ^1.2.2
intl: ^0.19.0
shared_preferences: ^2.3.2
```

### `http`

Utilizada para realizar requisições HTTP para a API REST da Open Library.

No projeto, ela aparece no arquivo:

```text
lib/services/book_api_service.dart
```

### `intl`

Utilizada para formatar números no padrão brasileiro.

No projeto, ela aparece na tela de detalhes para formatar a quantidade de edições do livro.

Arquivo:

```text
lib/screens/details_screen.dart
```

### `shared_preferences`

Utilizada para salvar os livros favoritos localmente no aparelho do usuário.

Arquivo:

```text
lib/services/favorites_service.dart
```

---

## API utilizada

O projeto utiliza a API pública **Open Library**.

Endpoint utilizado:

```text
https://openlibrary.org/search.json
```

Exemplo de busca feita pelo aplicativo:

```text
https://openlibrary.org/search.json?q=flutter&limit=20
```

A API retorna dados no formato JSON. Esses dados são convertidos para objetos da classe `Book`, facilitando o uso dentro das telas do aplicativo.

---

## Estrutura de pastas

```text
lib/
├── main.dart
├── models/
│   └── book.dart
├── screens/
│   ├── details_screen.dart
│   ├── favorites_screen.dart
│   ├── home_screen.dart
│   ├── search_screen.dart
│   └── shell_screen.dart
├── services/
│   ├── book_api_service.dart
│   └── favorites_service.dart
└── widgets/
    ├── app_drawer.dart
    ├── book_card.dart
    ├── empty_state.dart
    └── fade_in_widget.dart
```

---

## Explicação dos arquivos principais

### `main.dart`

É o ponto de entrada do aplicativo.

Ele inicializa o app com `runApp()` e configura o tema visual usando `MaterialApp` e `ThemeData`.

Também define a primeira tela carregada:

```dart
home: const ShellScreen(),
```

---

### `shell_screen.dart`

É a tela principal do aplicativo.

Ela organiza a navegação entre as telas:

- Início;
- Buscar;
- Favoritos.

Também contém:

- `BottomNavigationBar`;
- `Drawer`;
- `AnimatedSwitcher`;
- passagem de parâmetros para a tela de detalhes.

A passagem de parâmetro acontece neste trecho:

```dart
void _openBook(Book book) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => DetailsScreen(book: book),
    ),
  );
}
```

Nesse caso, o objeto `Book` é enviado para a `DetailsScreen`, permitindo que a tela de detalhes mostre as informações do livro selecionado.

---

### `home_screen.dart`

Tela inicial do aplicativo.

Ela carrega automaticamente uma lista de livros sugeridos usando a API.

Utiliza `FutureBuilder` para lidar com o carregamento assíncrono dos dados.

Se os livros forem carregados corretamente, eles aparecem em uma lista. Se houver erro, o aplicativo mostra uma mensagem amigável ao usuário.

---

### `search_screen.dart`

Tela responsável pela pesquisa de livros.

O usuário digita um termo, como `Flutter`, `Python`, `algoritmos` ou `banco de dados`, e o aplicativo consulta a API da Open Library.

Essa tela utiliza:

- `TextEditingController` para controlar o texto digitado;
- `setState` para atualizar a interface;
- lista de resultados;
- mensagens de erro ou estado vazio.

---

### `favorites_screen.dart`

Tela que exibe os livros favoritados pelo usuário.

Ela consulta o `FavoritesService`, que carrega os livros salvos localmente com `shared_preferences`.

Essa tela também permite abrir os detalhes de um livro favorito.

---

### `details_screen.dart`

Tela de detalhes do livro.

Ela recebe um objeto `Book` como parâmetro e mostra informações como:

- título;
- autores;
- ano da primeira publicação;
- número de edições;
- categorias;
- capa do livro;
- botão para adicionar ou remover dos favoritos.

Também utiliza a biblioteca `intl` para formatar números no padrão brasileiro.

---

### `book.dart`

Modelo de dados do projeto.

A classe `Book` representa um livro dentro do aplicativo.

Ela possui campos como:

```dart
final String key;
final String title;
final List<String> authors;
final int? firstPublishYear;
final int? coverId;
final List<String> subjects;
final int editionCount;
```

Também possui métodos para conversão de dados:

- `fromOpenLibrary`: converte o JSON da API para um objeto `Book`;
- `fromJson`: converte dados salvos localmente para `Book`;
- `toJson`: converte o objeto `Book` para JSON, permitindo salvar nos favoritos.

---

### `book_api_service.dart`

Serviço responsável por consultar a API REST.

Ele monta a URL de busca, envia a requisição HTTP e transforma a resposta JSON em uma lista de objetos `Book`.

Métodos principais:

- `searchBooks(String query)`;
- `popularBooks()`.

---

### `favorites_service.dart`

Serviço responsável pelo controle dos favoritos.

Ele utiliza `shared_preferences` para salvar os favoritos localmente.

Métodos principais:

- `load()` — carrega os favoritos salvos;
- `toggle(Book book)` — adiciona ou remove um livro dos favoritos;
- `clear()` — limpa todos os favoritos;
- `isFavorite(Book book)` — verifica se um livro já está favoritado.

Esse serviço também usa `ChangeNotifier`, permitindo avisar as telas quando a lista de favoritos muda.

---

## Componentes reutilizáveis

### `book_card.dart`

Componente responsável por exibir um livro em formato de card.

Recebe parâmetros como:

- objeto `Book`;
- função de clique;
- opção de favorito.

Esse componente é reutilizado em diferentes telas, como tela inicial, busca e favoritos.

---

### `empty_state.dart`

Componente usado para mostrar mensagens quando não há dados ou quando acontece algum erro.

Exemplos de uso:

- nenhum livro encontrado;
- nenhum favorito salvo;
- falha ao consultar a API.

---

### `app_drawer.dart`

Componente responsável pelo menu lateral do aplicativo.

Permite navegar entre:

- Início;
- Buscar;
- Favoritos;
- Sobre.

---

### `fade_in_widget.dart`

Componente de animação.

Ele usa:

- `AnimationController`;
- `FadeTransition`;
- `SlideTransition`.

A função desse widget é fazer os elementos aparecerem suavemente na tela.

---

## Requisitos do trabalho atendidos

| Requisito solicitado | Como foi atendido |
|---|---|
| Desenvolvimento de app em Flutter | Projeto desenvolvido em Flutter e Dart |
| Tema livre | Biblioteca digital para estudantes de ADS |
| Pelo menos três telas | Início, Buscar, Favoritos e Detalhes |
| Navegação entre telas | `BottomNavigationBar`, `Drawer` e `Navigator.push` |
| Passagem de parâmetros | Objeto `Book` enviado para `DetailsScreen` |
| Uso de API REST ou banco de dados | API REST Open Library |
| Armazenamento local | Favoritos salvos com `shared_preferences` |
| Componentes com estado | Telas e widgets usando `StatefulWidget` |
| Drawer ou BottomNavigationBar | O projeto usa os dois |
| Componente de animação | `FadeInWidget` com `FadeTransition` e `SlideTransition` |
| Biblioteca do pub.dev | `http`, `intl` e `shared_preferences` |
| Componentes separados com parâmetros | Componentes na pasta `widgets` |

---

## Como executar o projeto

### 1. Clonar ou baixar o projeto

```bash
git clone URL_DO_REPOSITORIO
```

Ou baixar o arquivo `.zip` e extrair em uma pasta.

### 2. Entrar na pasta do projeto

```bash
cd navegacao_3_telas
```

### 3. Instalar as dependências

```bash
flutter pub get
```

### 4. Executar o aplicativo

```bash
flutter run
```

---

## Como apresentar o projeto

Uma explicação simples para a apresentação:

> Este projeto é um aplicativo Flutter chamado Biblioteca ADS. Ele foi criado para ajudar estudantes de tecnologia a encontrar livros e referências de estudo. O aplicativo usa a API REST da Open Library para buscar livros, mostra os resultados em cards, permite abrir uma tela de detalhes com passagem de parâmetro e salva favoritos localmente usando shared_preferences. A navegação é feita por BottomNavigationBar e Drawer, e o projeto também possui componentes reutilizáveis, tela com estado, tratamento de erro e animação.

---

## Fluxo de funcionamento

1. O aplicativo inicia no `main.dart`.
2. A tela principal carregada é a `ShellScreen`.
3. A `ShellScreen` controla as abas Início, Buscar e Favoritos.
4. A tela inicial consulta a API e mostra sugestões de livros.
5. A tela de busca permite pesquisar livros por termo.
6. Os resultados aparecem em cards reutilizáveis.
7. Ao clicar em um livro, o app abre a tela de detalhes.
8. O objeto `Book` é passado como parâmetro para a `DetailsScreen`.
9. O usuário pode adicionar ou remover o livro dos favoritos.
10. Os favoritos são salvos localmente com `shared_preferences`.

---

## Possíveis melhorias futuras

- Criar filtros por autor, ano ou categoria.
- Adicionar modo escuro.
- Criar tela de histórico de buscas.
- Permitir ordenação dos resultados.
- Melhorar o tratamento de falhas ao carregar favoritos.
- Criar testes automatizados.
- Adicionar imagens e identidade visual própria para o aplicativo.

---

## Observações para envio ao GitHub

Antes de enviar para o GitHub, recomenda-se não subir pastas geradas automaticamente, como:

```text
build/
.dart_tool/
```

Essas pastas são criadas pelo Flutter durante a execução do projeto e não precisam estar no repositório.

O ideal é subir principalmente:

```text
lib/
android/
ios/
web/
linux/
macos/
windows/
pubspec.yaml
pubspec.lock
README.md
.gitignore
analysis_options.yaml
```

---

## Autor(es)

Inserir aqui o nome completo dos integrantes do grupo.

Exemplo:

```text
Nome do integrante 1
Nome do integrante 2
Nome do integrante 3
```

---

## Licença

Projeto acadêmico desenvolvido para fins educacionais.
