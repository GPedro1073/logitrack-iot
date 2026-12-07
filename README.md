# LogiTrack IoT

Projeto acadêmico de modelagem e implementação de um banco de dados NoSQL utilizando Apache Cassandra.

## Objetivo

Armazenar e consultar dados de telemetria de uma frota de caminhões refrigerados, incluindo localização, temperatura, velocidade, combustível e alertas temporários.

## Tecnologias

- Apache Cassandra 5.0
- Cassandra Query Language (CQL)
- Docker
- Ubuntu / WSL
- Git e GitHub

## Funcionalidades

- Cadastro e monitoramento de veículos
- Histórico de telemetria
- Consultas por intervalo de tempo
- Alertas temporários utilizando TTL
- Armazenamento de coleções
- Inserção de registros utilizando JSON
- Atualização e exclusão de registros

## Execução

Criar o container Cassandra:

```bash
docker run -d --name logitrack-cassandra -v logitrack_data:/var/lib/cassandra cassandra:5.0
```

Após a inicialização do Cassandra, acessar o CQL Shell:

```bash
docker exec -it logitrack-cassandra cqlsh
```

Executar os comandos do arquivo logitrack.cql sequencialmente.

Na questão 5, aguardar 90 segundos entre as consultas de verificação. Na questão 9, a primeira consulta gera um erro intencional.

## Documentação

O relatório acadêmico contém as respostas das dez questões e as evidências de execução.

## Autor

Günther Pedro Sausen Ritter

Ciência da Computação - Unochapecó

