import argparse
import os
import sys
from getpass import getpass

import mysql.connector


def consultar_ordem(ordem, senha):
    with mysql.connector.connect(
        host=os.getenv("DOPAGEM_DB_HOST", "127.0.0.1"),
        port=int(os.getenv("DOPAGEM_DB_PORT", "3307")),
        user=os.getenv("DOPAGEM_DB_USER", "demonstracao"),
        password=senha,
        database=os.getenv("DOPAGEM_DB_NAME", "db_SistemaControleDopagem"),
        connection_timeout=5,
    ) as conexao, conexao.cursor() as cursor:
        cursor.execute(
            """
            SELECT CONCAT(a.nome, ' ', a.sobrenome), e.nome, l.nome, t.status, r.resultado
            FROM teste AS t
            JOIN atleta AS a ON a.id_atleta = t.id_atleta_fk
            JOIN esporte AS e ON e.id_esporte = t.id_esporte_fk
            JOIN laboratorio AS l ON l.id_laboratorio = t.id_laboratorio_fk
            LEFT JOIN resultado_teste AS r ON r.id_teste_fk = t.id_teste
            WHERE t.CodOrdTeste = %s
            ORDER BY r.id_resultado
            """,
            (ordem,),
        )
        return cursor.fetchall()


def main():
    parser = argparse.ArgumentParser(description="Consulta uma ordem de teste no MySQL.")
    parser.add_argument("ordem", help="Código da ordem, por exemplo DEMO-001")
    args = parser.parse_args()

    senha = os.getenv("DOPAGEM_DB_PASSWORD")
    if senha is None:
        if not sys.stdin.isatty():
            parser.error("Defina DOPAGEM_DB_PASSWORD para executar sem um terminal interativo.")
        senha = getpass("Senha MySQL: ")

    try:
        linhas = consultar_ordem(args.ordem, senha)
    except ValueError:
        parser.error("Informe uma porta numérica válida em DOPAGEM_DB_PORT.")
    except mysql.connector.Error as erro:
        print(f"Falha ao consultar o MySQL ({erro.errno}): {erro.msg}", file=sys.stderr)
        return 1

    if not linhas:
        print(f"Ordem {args.ordem} não encontrada.")
        return 0

    print("Ordem | Atleta | Esporte | Laboratório | Status | Resultado")
    for atleta, esporte, laboratorio, status, resultado in linhas:
        print(f"{args.ordem} | {atleta} | {esporte} | {laboratorio} | {status} | {resultado or 'Sem resultado'}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
