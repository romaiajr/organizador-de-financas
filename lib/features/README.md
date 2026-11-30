# Organização por funcionalidade

As funcionalidades serão criadas aqui quando seu desenvolvimento for solicitado.
Cada uma deverá reunir seu código de apresentação, estado e acesso aos dados,
criando subpastas somente quando forem necessárias.

Exemplos previstos: `expenses`, `categories`, `periods`, `reports` e `export`.
Providers Riverpod pertencem à funcionalidade que coordenam. Infraestrutura
realmente compartilhada fica em `lib/core/`; inicialização e tema ficam em
`lib/app/`.

Nesta etapa não há modelos financeiros, tabelas Drift, repositórios, telas,
gráficos ou exportadores implementados.
