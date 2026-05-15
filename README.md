# Projeto de Tarefas em Delphi

Aplicacao desenvolvida em duas partes:

- API REST em Delphi usando Horse
- Cliente VCL consumindo os endpoints da API

## Funcionalidades

### API
- Listar tarefas
- Incluir tarefa
- Atualizar status
- Excluir tarefa
- Retornar estatisticas:
  - total de tarefas
  - media de prioridade das tarefas pendentes
  - quantidade de tarefas concluidas nos ultimos 7 dias

### Cliente VCL
- Exibe a lista de tarefas
- Permite inclusao, alteracao de status e exclusao
- Mostra as estatisticas retornadas pela API

## Tecnologias utilizadas
- Delphi 12
- Horse / Jhonson / CORS
- SQL Server
- REST Client da VCL

## Estrutura de dados
A tabela principal e `Tasks`, com os campos:
- Id
- Titulo
- Descricao
- Prioridade
- Status
- DataCriacao
- DataConclusao

## Como executar

1. Criar o banco no SQL Server.
2. Rodar o script `database/schema.sql`.
3. Ajustar os dados da conexao no backend.
4. Compilar e executar o projeto da API.
5. Compilar e executar o cliente VCL.

## Observacoes
O cliente nao faz persistencia local e toda operacao passa pela API, conforme solicitado no teste.