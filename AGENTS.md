# Orientações do repositório

## Contexto

Aplicativo Flutter exclusivamente Android, em português do Brasil e BRL.
Consultar `docs/decisoes.md` para escolhas aprovadas e questões de produto
pendentes. A base atual é apenas a preparação técnica; implementar novas
funcionalidades conforme o escopo de cada pedido.

## Padrões

- Usar a versão Flutter indicada em `.fvmrc` e versionar `pubspec.lock`.
- Usar Material 3 pelo pacote `material_ui`, conforme o Flutter 3.50.
- Organizar código por funcionalidade em `lib/features/`, com Riverpod.
- Reservar `lib/core/` para infraestrutura compartilhada e `lib/app/` para
  configuração e composição do aplicativo.
- Usar Drift/SQLite para a persistência local quando o banco for implementado.
- Representar valores BRL em centavos inteiros no modelo financeiro.
- Manter dados pessoais, bancos e exportações fora do versionamento; amostras
  e dados de teste devem ser fictícios.
- Preservar caminhos de SDK específicos da máquina fora das configurações
  versionadas do editor.

## Verificação

Executar a formatação Dart e `flutter analyze --fatal-infos` após mudanças no
código. Para alterações de dependências ou da configuração Android, validar
também `flutter pub get --enforce-lockfile` e `flutter build apk --debug`.
Acrescentar testes conforme houver regras ou comportamentos a verificar.

O guia `docs/ambiente.md` descreve o ambiente Windows e o emulador local.
