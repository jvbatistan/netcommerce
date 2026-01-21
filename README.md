# NetCommerce (2019) — Java Web (Servlet/JSP)

Projeto acadêmico desenvolvido em 2019 durante a faculdade para praticar Java Web com Servlet/JSP, integração com PostgreSQL e páginas JSP.

## Stack
- Java 8
- Servlet/JSP
- Apache Tomcat 9
- PostgreSQL
- Ant (build.xml)

## Como rodar (atualizado)
1. Instale Java 8
2. Instale PostgreSQL e crie o banco `netcommerceDB`
3. Rode o script `db/legacy/seed.sql`
4. Configure as credenciais do banco na classe `ConexaoBD` (`controle.conexao`)
5. Configure o Tomcat no IntelliJ e faça deploy do artifact
6. Acesse: `http://localhost:8080/netcommerce/`

## Observações
- Projeto legado/educacional, sem foco em padrões modernos.
- A intenção é refatorar aos poucos e modernizar (Maven/Spring, etc.)
