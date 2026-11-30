# Ambiente de desenvolvimento

Preparação realizada em 30/11/2026 para desenvolvimento exclusivamente Android.

## Ferramentas

| Item | Versão / localização |
| --- | --- |
| Sistema | Windows x64, 16 GB de RAM, AMD Ryzen 5 5600G |
| Git | 2.55.0.windows.5, já instalado |
| VS Code | Já instalado; editor principal escolhido |
| Flutter | 3.50.1 estável, em `C:\Users\romai\develop\flutter` |
| Dart | 3.14.0, incluído no Flutter |
| Android Studio | Rabbit 2, 2026.2.2 Patch 3, em `C:\Users\romai\develop\android-studio` |
| Java | OpenJDK 25.0.4.1, incluído no Android Studio em `jbr/` |
| Android SDK | `C:\Users\romai\AppData\Local\Android\Sdk`; componentes instalados e reconhecidos pelo gerenciador |
| Command-line Tools | 22.0 |
| Emulator / Platform-Tools | 37.3.10 / 37.0.3 |
| Extensões VS Code | Flutter 3.148.0, Dart 3.148.0 e EditorConfig 0.18.2 |

O Flutter, o Android Studio e as ferramentas de linha de comando Android foram baixados de servidores oficiais e tiveram seus SHA256 comparados com os valores publicados. O Android Studio foi instalado pela distribuição ZIP oficial, com seu Java incluído.

O SDK Flutter fica fora do repositório e do OneDrive. O projeto permanece no diretório de trabalho original. A telemetria das ferramentas Flutter/Dart foi desabilitada.

## Caminhos configurados

- Flutter adicionado ao PATH do usuário.
- `ANDROID_HOME` aponta para o SDK do usuário.
- `JAVA_HOME` aponta para o Java do Android Studio quando não havia configuração prévia.
- Platform-Tools, Emulator e Command-line Tools adicionados ao PATH do usuário.
- `flutter config` aponta para os diretórios do Android Studio, SDK e Java.

Reiniciar o VS Code e abrir um novo terminal para que os processos carreguem o ambiente atualizado. O executável do Android Studio está em `C:\Users\romai\develop\android-studio\bin\studio64.exe`.

## Componentes Android selecionados

- Plataforma Android 36 e Build-Tools 36.0.0; plataforma Android 35 adicional para a dependência nativa JNI.
- Platform-Tools e Emulator.
- NDK 28.2.13676358, conforme o padrão do Flutter 3.50.1.
- CMake 3.22.1.
- Imagem Android 36 / Google APIs / x86_64 para o emulador.
- Gradle 9.5.0 pelo wrapper gerado no projeto.

O cache local do Gradle foi preenchido por um espelho público para contornar a lentidão do download. O arquivo foi aceito somente após conferir o [SHA256 publicado oficialmente](https://services.gradle.org/distributions/gradle-9.5.0-all.zip.sha256). O wrapper mantém a URL oficial e o checksum em `android/gradle/wrapper/gradle-wrapper.properties`.

As licenças dos pacotes Android foram aceitas durante a instalação. Os pacotes foram obtidos dos manifestos oficiais do Google, tiveram seus checksums verificados e foram reconhecidos por `sdkmanager --list_installed`.

O inventário final está em `C:\Users\romai\develop\android-sdk-installed.txt`. Os arquivos compactados temporários da instalação foram removidos após a validação, recuperando cerca de 6,8 GB.

## Aceleração do emulador

A verificação direta `emulator -accel-check` retornou código 0 e confirmou que WHPX está instalado e utilizável. Essa verificação prevalece sobre a consulta inicial ao recurso opcional do Windows, que apareceu desativado. Nenhuma alteração dos recursos do Windows foi necessária.

Para conferir o ambiente em um terminal novo:

```powershell
emulator -accel-check
flutter doctor -v
flutter emulators
```

## Executar a base

O dispositivo virtual `financas_api_36` usa Android 36 / Google APIs / x86_64, perfil Pixel 6, 2 GB de RAM e renderização automática. Foi encerrado após a verificação para liberar memória; iniciar novamente com:

```powershell
flutter emulators --launch financas_api_36
flutter devices
flutter run
```

No VS Code, selecionar o emulador na barra de status e pressionar F5. A base atual abre uma superfície vazia, com Material 3 e localização `pt-BR`.

## Validação do repositório

```powershell
flutter pub get --enforce-lockfile
dart format --output=none --set-exit-if-changed lib
flutter analyze --fatal-infos
flutter build apk --debug
```

O `pubspec.lock` registra as versões resolvidas dos pacotes. `.fvmrc` registra o Flutter 3.50.1; é possível usar o SDK global nessa versão ou adotar FVM. O GitHub Actions lê a mesma versão e executa as verificações acima em Linux com Java 25.

O Flutter Doctor aprovou a cadeia Android e as licenças. O aviso observado sobre Visual Studio refere-se à compilação de aplicativos Windows, plataforma que não faz parte deste projeto.

## Resultados da preparação

| Verificação | Resultado |
| --- | --- |
| Dependências com `--enforce-lockfile` | Aprovadas |
| Formatação Dart | Três arquivos verificados, sem alterações necessárias |
| `flutter analyze --fatal-infos` | Nenhum problema encontrado |
| Gradle / Java | Gradle 9.5.0 executado com Java 25 |
| Cadeia Android e licenças no Flutter Doctor | Aprovadas |
| Aceleração WHPX | Disponível, código 0 |
| Inicialização do emulador | Android 16 / API 36 iniciado e acessível pelo ADB |
| APK debug | Compilado em `build/app/outputs/flutter-apk/app-debug.apk` |
| Instalação e abertura | APK instalado; atividade principal em execução, sem erros de inicialização no log |
| Reinício do dispositivo virtual | Aplicativo permaneceu instalado e abriu no perfil com renderização automática |
| Configurações do repositório | JSON, YAML, manifesto XML e links locais verificados |

O emulador e o daemon Gradle usados na verificação foram encerrados. O workflow foi validado localmente quanto à sintaxe; sua primeira execução no GitHub depende de um push. As funcionalidades financeiras continuam reservadas à próxima etapa.

## Referências

- [Instalação com VS Code](https://docs.flutter.dev/install/with-vs-code).
- [Instalação manual](https://docs.flutter.dev/install/manual).
- [Configuração para Android](https://docs.flutter.dev/platform-integration/android/setup).
- [Downloads oficiais do Android Studio e Command-line Tools](https://developer.android.com/studio).
- [Material em pacotes separados no Flutter 3.50](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui).
