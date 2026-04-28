# Calculador de Média - Flutter

Aplicativo desenvolvido em Flutter para cálculo da média de três notas de um aluno, com validação de dados e exibição do resultado na tela.

---

## Funcionalidades

- Entrada de dados do aluno:
  - Nome
  - Email
  - Nota 1, Nota 2, Nota 3
- Validações:
  - Campos obrigatórios
  - Email válido
  - Notas entre 0 e 10
- Cálculo automático da média
- Exibição formatada do resultado
- Limpeza dos campos

---

## Estrutura do Projeto

```bash
lib/
├── main.dart
├── models/
│   └── student_average.dart
├── services/
│   └── average_calculator_service.dart
└── ui/
    └── home_page.dart
```
