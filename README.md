# Sistema de Gerenciamento de Cursos e Instrutores

Sistema completo para gerenciamento de instrutores e cursos, desenvolvido com React, Vite, Ant Design e Supabase.

## Funcionalidades

### Instrutores
- Cadastro completo de instrutores com:
  - Dados pessoais (nome, email, CPF, data de nascimento)
  - Múltiplas especialidades
  - Endereço completo com busca automática por CEP
  - Múltiplos telefones
- Listagem com filtro por nome
- Visualização detalhada
- Edição de dados
- Exclusão de registros

### Cursos
- Cadastro de cursos com:
  - Título e descrição
  - Carga horária
  - Vinculação com instrutor
- Listagem com filtro por título
- Visualização detalhada
- Edição de dados
- Exclusão de registros

## Tecnologias Utilizadas

- **React 18** - Framework frontend
- **Vite** - Build tool e dev server
- **Ant Design** - Biblioteca de componentes UI
- **React Router DOM** - Roteamento
- **Supabase** - Backend as a Service (banco de dados PostgreSQL)
- **Day.js** - Manipulação de datas

## Estrutura do Banco de Dados

### Tabelas
- **instrutores** - Dados dos instrutores
- **cursos** - Dados dos cursos
- **enderecos** - Endereços dos instrutores
- **telefones** - Telefones dos instrutores

### Relacionamentos
- Instrutor 1:1 Endereço
- Instrutor 1:N Telefones
- Curso N:1 Instrutor

## Configuração do Projeto

### 1. Instalar Dependências
```bash
npm install
```

### 2. Configurar Supabase

Crie um arquivo `.env` na raiz do projeto com as seguintes variáveis:

```env
VITE_SUPABASE_URL=sua_url_do_supabase
VITE_SUPABASE_ANON_KEY=sua_chave_anonima
```

Para obter essas credenciais:
1. Acesse [supabase.com](https://supabase.com)
2. Crie um novo projeto ou acesse um existente
3. Vá em Settings > API
4. Copie a URL e a anon/public key

### 3. Schema do Banco de Dados

O schema já foi aplicado automaticamente via migration. As tabelas incluem:
- Row Level Security (RLS) habilitado
- Políticas de segurança configuradas
- Índices para otimização de queries
- Triggers para atualização automática de timestamps

## Executar o Projeto

### Modo Desenvolvimento
```bash
npm run dev
```
Acesse: `http://localhost:5173`

### Build para Produção
```bash
npm run build
```

### Preview da Build
```bash
npm run preview
```

## Estrutura de Pastas

```
src/
├── componentes/
│   ├── cadastrainstrutor/    # Formulário de instrutor
│   ├── cadastracurso/         # Formulário de curso
│   ├── listainstrutor/        # Listagem de instrutores
│   ├── listacurso/            # Listagem de cursos
│   ├── visualizainstrutor/    # Detalhes do instrutor
│   └── visualizacurso/        # Detalhes do curso
├── config/
│   └── supabase.js           # Cliente do Supabase
├── layout/
│   └── MainLayout.jsx        # Layout principal
├── objetos/
│   ├── dao/                  # Data Access Objects
│   └── pessoas/              # Classes de modelo
└── routes/
    └── AppRoutes.jsx         # Configuração de rotas
```

## Rotas do Sistema

### Instrutores
- `/instrutores/cadastrar` - Cadastrar novo instrutor
- `/instrutores/listar` - Listar todos os instrutores
- `/instrutores/visualizar/:id` - Ver detalhes do instrutor
- `/instrutores/editar/:id` - Editar instrutor

### Cursos
- `/cursos/cadastrar` - Cadastrar novo curso
- `/cursos/listar` - Listar todos os cursos
- `/cursos/visualizar/:id` - Ver detalhes do curso
- `/cursos/editar/:id` - Editar curso

## Funcionalidades Especiais

### Busca de CEP
O formulário de endereço possui integração automática com a API ViaCEP:
- Digite o CEP (8 números)
- Os campos de endereço são preenchidos automaticamente
- A região é detectada automaticamente baseada na UF

### Especialidades
Sistema de múltiplas especialidades para instrutores:
- Programação
- Design
- Marketing Digital
- Gestão de Projetos
- Banco de Dados
- Redes
- Segurança da Informação
- Inteligência Artificial
- DevOps
- UX/UI

## Segurança

O projeto utiliza Row Level Security (RLS) do Supabase para garantir:
- Controle de acesso aos dados
- Políticas de leitura e escrita configuradas
- Validação de dados no backend
- Proteção contra injeção SQL

## Desenvolvido por

Sistema de Cursos - Bolsa Futuro Digital 2025
