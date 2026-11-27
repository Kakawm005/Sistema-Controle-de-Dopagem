import subprocess
import sys
import unittest
from pathlib import Path

CLI = Path(__file__).resolve().parents[1] / "python" / "conexao.py"


class TestIntegracaoMySQL(unittest.TestCase):
    def consultar(self, ordem):
        resultado = subprocess.run(
            [sys.executable, "-X", "utf8", str(CLI), ordem],
            capture_output=True,
            encoding="utf-8",
            check=True,
            timeout=15,
        )
        return resultado.stdout

    def test_ordem_com_resultado(self):
        self.assertIn(
            "DEMO-001 | Ana Demo | Atletismo | Laboratório Demo | Aprovado | Negativo",
            self.consultar("DEMO-001"),
        )

    def test_ordem_pendente_aparece_sem_resultado(self):
        self.assertIn(
            "DEMO-002 | Caio Demo | Natação | Laboratório Demo | Pendente | Sem resultado",
            self.consultar("DEMO-002"),
        )

    def test_ordem_inexistente(self):
        self.assertIn("Ordem DEMO-999 não encontrada.", self.consultar("DEMO-999"))
