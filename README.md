# Organizador de Finanças

Base de aplicativo Android em Flutter para acompanhar despesas pessoais por períodos personalizados e categorias.

## Etapa atual

Repositório preparado com a estrutura mínima Flutter, dependências resolvidas e configuração de desenvolvimento. A base abre uma superfície vazia; não há funcionalidades financeiras implementadas.

## Configuração escolhida

| Tema | Escolha |
| --- | --- |
| Plataforma | Somente Android |
| SDK | Flutter 3.50.1 estável / Dart 3.14.0 |
| Editor | VS Code, com Android Studio para SDK/emulador |
| Interface | Material 3, com temas claro/escuro seguindo o sistema |
| Estado e dependências | Riverpod |
| Persistência futura | SQLite com Drift |
| Gráficos futuros | `fl_chart` |
| Idioma e moeda | Português do Brasil / BRL |
| Recuperação | CSV no primeiro lançamento; backup completo depois |

O Material 3 usa o pacote `material_ui`, conforme a organização do Flutter 3.50. As versões resolvidas estão no `pubspec.lock`; a versão do Flutter está em `.fvmrc`. O FVM é opcional quando o SDK global já corresponde à versão indicada.

## Objetivo do aplicativo

- Consultar gastos entre uma data inicial e uma data final, escolhidas a cada contabilização.
- Personalizar categorias com nome, ícone e cor.
- Registrar despesas com valor, data, descrição/nome e categoria.
- Exibir gráficos com total e percentual de gastos por categoria no período.
- Armazenar os dados localmente e permitir exportação para CSV.
- Avaliar futuramente a captura de despesas por notificações ou integrações com carteiras/bancos.

## Documentação

- [Decisões confirmadas, propostas e perguntas pendentes](docs/decisoes.md).
- [Diagnóstico e preparação do ambiente Windows](docs/ambiente.md).
- [Padrões para manutenção do repositório](AGENTS.md).

## Desenvolvimento

Com o ambiente Android validado conforme o guia acima:

```powershell
flutter pub get --enforce-lockfile
flutter emulators
flutter devices
flutter run
```

No VS Code, selecionar o emulador na barra de status e pressionar F5. Depois de alterar o PATH do Windows, reiniciar o editor e abrir um novo terminal para carregar o ambiente atualizado.

## Estrutura

```text
lib/
  main.dart                  # Inicialização e ProviderScope
  app/app.dart               # MaterialApp, temas e localização
  core/config/app_config.dart # Nome provisório, locale e código BRL
  features/                  # Funcionalidades futuras, organizadas por domínio
android/                     # Projeto Android gerado pelo Flutter
docs/                        # Ambiente e decisões de configuração
.github/workflows/android.yml # Validação de dependências, análise e build debug
```

Drift e as ferramentas de geração estão instalados, mas não há esquema de banco criado. O diretório `features/` documenta a organização a seguir quando as funcionalidades forem solicitadas.

## Verificações

```powershell
dart format --output=none --set-exit-if-changed lib
flutter analyze --fatal-infos
flutter build apk --debug
```

O workflow Android executará essas verificações em pushes e pull requests. Sua execução remota depende de enviar as alterações ao GitHub. Testes de comportamento serão incluídos conforme existirem funcionalidades para verificar.

## Convenções já configuradas

- UTF-8, indentação de dois espaços (quatro para Kotlin/XML) e fim de linha LF, com CRLF para arquivos `.bat` e `.cmd`.
- Caches, artefatos de compilação e estado local de editores ignorados pelo Git.
- O futuro `pubspec.lock` deve ser versionado para registrar as versões resolvidas das dependências do aplicativo.
- As pastas `local-data/`, `exports/` e `backups/` ficam fora do versionamento. Caso sejam necessárias amostras de dados, usar apenas dados fictícios em uma pasta própria.

## Próximas decisões

Antes do desenvolvimento financeiro, definir as regras de contabilização, datas, categorias e CSV registradas em `docs/decisoes.md`. O nome atual é provisório; o identificador `com.example.organizador_financas` e a assinatura de distribuição deverão ser definidos antes de publicar o aplicativo.
