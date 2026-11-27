# Sistema de Controle de Dopagem

Projeto de modelagem relacional em MySQL para registrar atletas, modalidades, ordens de teste, laboratórios, amostras e resultados. A demonstração usa dados fictícios e permite explorar as relações em SQL ou consultar uma ordem pelo terminal com Python.

## Como rodar

Instale o Git e o [Docker com Compose](https://docs.docker.com/compose/install/). Com o Docker em execução, rode:

```sh
git clone https://github.com/Kakawm005/Controle-de-Dopagem-.git
cd Controle-de-Dopagem-
docker compose up -d --wait --wait-timeout 120
```

Na primeira execução, o MySQL 8.4 cria as tabelas e carrega os dados de demonstração. O banco `db_SistemaControleDopagem` fica disponível em `127.0.0.1:3307`. Execute as consultas de exemplo com a senha de demonstração `dopagem-demo`:

```sh
docker compose exec mysql mysql -u demonstracao -p db_SistemaControleDopagem -e "source /consultas.sql"
```

| O que conferir | Resultado esperado |
| --- | --- |
| Ordem `DEMO-001` | Ana Demo, Atletismo, Laboratório Demo e resultado **Negativo**. |
| Ordem `DEMO-002` | Caio Demo, Natação e status **Pendente**, com **Sem resultado**. |
| Amostra `AM-001` | Associada à atleta Ana Demo, com código `SELO-001` e equipamento Modelo 01. |

Para encerrar, rode `docker compose down`. Os dados ficam no volume do Docker. Para zerar apenas o banco da demonstração Docker e recarregar a base na próxima subida, use `docker compose down --volumes`.

## Consultar uma ordem com Python

Com o MySQL da demonstração ativo, use Python 3.12 ou superior:

```sh
python -m venv .venv
```

Ative o ambiente com `.\.venv\Scripts\Activate.ps1` no PowerShell ou `source .venv/bin/activate` no Linux e macOS. Depois, execute:

```sh
python -m pip install -r requirements.txt
python python/conexao.py DEMO-001
```

Digite `dopagem-demo` quando solicitado. Troque a ordem por `DEMO-002` para ver um teste pendente ou por `DEMO-999` para ver a resposta a um código inexistente.

Para apontar o script para outra instância, configure `DOPAGEM_DB_HOST`, `DOPAGEM_DB_PORT`, `DOPAGEM_DB_USER` e `DOPAGEM_DB_NAME`. Use `DOPAGEM_DB_PASSWORD` para rodar sem solicitar a senha no terminal. Se a porta `3307` já estiver ocupada, defina `DOPAGEM_DB_PORT` antes de subir o Compose e de executar o Python.

## Executar com um MySQL que você já tem

Em uma instância MySQL de desenvolvimento com o esquema de demonstração vazio, abra o cliente MySQL ou o Workbench e execute [Tabelas.sql](sql/Tabelas.sql), [dados.sql](sql/dados.sql) e [consultas.sql](sql/consultas.sql), nessa ordem. Use uma conta com permissão para criar o esquema e as tabelas.

## Modelagem

- [Diagrama do modelo relacional](docs/Sistema%20de%20Controle%20de%20Dopagem.drawio), editável no diagrams.net.
- [Esquema MySQL](sql/Tabelas.sql) com as tabelas, chaves e restrições.
- [Consultas de demonstração](sql/consultas.sql) para explorar ordens, resultados e amostras. No esquema, a amostra está vinculada ao atleta e ao equipamento. Os resultados estão vinculados à ordem de teste.
- [Script Python](python/conexao.py) para buscar uma ordem com uma consulta parametrizada.

## Testes automatizados

Com o ambiente Python ativo e o banco de demonstração em execução, defina `DOPAGEM_DB_PASSWORD` com a senha de demonstração e rode a suíte.

No PowerShell:

```powershell
$env:DOPAGEM_DB_PASSWORD = "dopagem-demo"
python -m unittest discover -s tests -v
```

No Linux e macOS:

```sh
DOPAGEM_DB_PASSWORD=dopagem-demo python -m unittest discover -s tests -v
```

O [workflow do GitHub Actions](.github/workflows/testes.yml) sobe um MySQL limpo e testa uma ordem com resultado, uma ordem pendente e um código inexistente.
