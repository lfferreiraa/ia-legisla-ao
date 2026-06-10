# CONTRIBUTING.md

## Como Contribuir

Agradecemos suas contribuições! Por favor, siga estes passos:

### 1. Fork e Clone
```bash
git clone https://github.com/seu-usuario/ia-legislacao.git
cd ia-legislacao/project
```

### 2. Create a Feature Branch
```bash
git checkout -b feature/sua-feature
```

### 3. Setup Development Environment
```bash
make dev
```

### 4. Make Your Changes

- Escreva código limpo seguindo PEP 8
- Adicione docstrings em português
- Adicione type hints
- Crie testes para suas mudanças

### 5. Run Quality Checks
```bash
make check
```

### 6. Commit
```bash
git add .
git commit -m "feat: descrição clara da mudança"
```

Use conventional commits: `feat:`, `fix:`, `docs:`, `test:`, `refactor:`

### 7. Push and Create PR
```bash
git push origin feature/sua-feature
```

Abra um Pull Request descrevendo suas mudanças.

## Padrões de Código

### Python Style
- Use Black para formatação
- Use Ruff para linting
- Use Mypy para type checking
- 88 caracteres por linha

### Docstrings
```python
def minha_funcao(parametro: str) -> str:
    """Descrição breve.
    
    Descrição mais detalhada se necessário.
    
    Args:
        parametro: Descrição do parâmetro.
        
    Returns:
        Descrição do retorno.
        
    Raises:
        ValueError: Quando ocorre este erro.
    """
```

### Type Hints
```python
from typing import List, Optional, Dict

def funcao(items: List[str], config: Optional[Dict]) -> str:
    pass
```

## Testes

- Adicione testes para todo novo código
- Use pytest markers: `@pytest.mark.unit`, `@pytest.mark.integration`
- Mantenha cobertura ≥ 80%

```bash
poetry run pytest tests/ -v --cov=app
```

## Relatando Bugs

1. Verifique se o bug já foi reportado
2. Forneça detalhes: versão Python, dependencies, steps to reproduce
3. Inclua traceback completo

## Sugestões

Abra uma issue com o rótulo `enhancement` para sugestões.

Obrigado por contribuir! 🙏
