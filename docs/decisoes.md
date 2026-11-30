# Decisões de configuração

Registro iniciado em 30/11/2026 e atualizado com as respostas do usuário. As escolhas aprovadas orientam a preparação do projeto; funcionalidades serão desenvolvidas em uma próxima etapa.

## Confirmado pelo escopo

- Tecnologia: Flutter.
- Etapa atual: levantamento de decisões e preparação do repositório, sem desenvolvimento de funcionalidades.
- Gastos por intervalos de datas personalizados.
- Categorias configuráveis por nome, ícone e cor.
- Despesas com valor, data, descrição/nome e categoria.
- Gráficos com valor e percentual por categoria.
- Armazenamento local é suficiente; exportação para CSV faz parte do objetivo.
- Captura de notificações/integração bancária é uma possibilidade a avaliar, sem implementação nesta etapa.

## Escolhas de configuração

| Tema | Configuração | Decisão |
| --- | --- | --- |
| Plataformas | Somente Android | Aprovado |
| Editor | VS Code; Android Studio para SDK e emulador Android | Aprovado |
| Dispositivo de desenvolvimento | Emulador Android | Aprovado |
| Componentes | Material 3 | Aprovado |
| Aparência | Temas claro/escuro seguindo o sistema; ícones Material | Padrão inicial ajustável |
| Organização | Pastas por funcionalidade, separando apresentação e acesso aos dados | Aprovado |
| Estado e dependências | Riverpod | Aprovado |
| Persistência | SQLite com Drift | Aprovado |
| Proteção adicional | Sem requisito de criptografia própria ou biometria nesta preparação | Não implementado; reavaliar antes de usar dados reais |
| Recuperação | CSV de despesas; backup/restauração completos em etapa futura | Aprovado |
| Gráficos | `fl_chart` para distribuição por categoria | Dependência preparada; gráficos não implementados |
| Idioma e moeda | Português do Brasil e real (BRL) | Aprovado |
| Identidade | Organizador de Finanças; nome técnico `organizador_financas`; identificador provisório `com.example.organizador_financas` | Nome indiferente nesta etapa; revisar identificador antes de publicar |
| SDK | Flutter 3.50.1 estável, com Dart incluído | Versão selecionada no manifesto oficial |

Material 3 substitui a sugestão inicial de shadcn. As versões dos pacotes foram resolvidas com o SDK escolhido e estão registradas no `pubspec.lock`.

Para BRL, a proposta é armazenar valores em centavos inteiros e formatá-los na interface. Datas das despesas e limites dos períodos precisarão de regras explícitas antes da implementação.

## Padrões técnicos iniciais

- Usar os padrões de compatibilidade Android gerados pelo Flutter selecionado, até surgir requisito de aparelho específico.
- Manter o identificador provisório durante a preparação local e defini-lo antes de uma publicação.
- Armazenar valores em centavos inteiros quando o modelo financeiro for implementado.
- Registrar apenas dados fictícios no repositório.
- Não adicionar permissões de notificações nem integrações bancárias nesta etapa.
- Manter o backup automático Android desabilitado; backup/restauração completos estão previstos para uma etapa futura.
- Limitar o heap do Gradle a 4 GB e o metaspace a 1 GB para deixar memória disponível ao emulador nesta máquina de 16 GB.

## Comportamentos a esclarecer antes das funcionalidades

Estas respostas podem esperar a próxima etapa; não impedem os ajustes genéricos do repositório.

- Cada contabilização é apenas uma consulta entre datas ou deve ser um relatório salvo, preservando os valores daquele momento?
- Os períodos poderão se sobrepor? A proposta para consultas é incluir integralmente as duas datas selecionadas.
- O lançamento representa a data da compra ou a data do pagamento? Parcelas, recorrências, estornos e receitas entram no primeiro lançamento?
- Categorias alteradas devem atualizar a aparência dos gastos antigos? Uma categoria em uso pode ser excluída, arquivada ou exige reclassificação?
- O CSV deve exportar o período selecionado, todos os registros ou oferecer ambas as opções? Há necessidade de reimportação?
- Caso a captura automática avance, quais bancos/carteiras serão usados e os lançamentos deverão passar por revisão antes de serem gravados?

## Limites das integrações

No Android, a API `NotificationListenerService` permite receber eventos de notificações, mediante acesso habilitado pelo usuário. A viabilidade depende do conteúdo disponibilizado por cada banco/carteira e precisa de uma prova de conceito; não há integração bancária implementada nem garantida.

O projeto desta etapa é exclusivamente Android.

## Referências consultadas

- [Flutter no VS Code](https://docs.flutter.dev/install/with-vs-code).
- [Preparação para Android](https://docs.flutter.dev/platform-integration/android/setup).
- [Preparação para iOS](https://docs.flutter.dev/platform-integration/ios/setup).
- [shadcn_ui](https://pub.dev/packages/shadcn_ui) e [shadcn_flutter](https://pub.dev/packages/shadcn_flutter).
- [Drift](https://drift.simonbinder.eu/), [Riverpod](https://riverpod.dev/) e [fl_chart](https://pub.dev/packages/fl_chart).
- [NotificationListenerService](https://developer.android.com/reference/android/service/notification/NotificationListenerService).
