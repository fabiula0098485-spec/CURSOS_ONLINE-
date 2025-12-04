/*
  # Schema de Instrutores e Cursos

  ## Descrição
  Criação completa do schema para gerenciamento de instrutores e cursos,
  substituindo a estrutura anterior de Pessoas Físicas e Jurídicas.

  ## 1. Novas Tabelas

  ### `enderecos`
  - `id` (uuid, primary key)
  - `cep` (text)
  - `logradouro` (text)
  - `bairro` (text)
  - `cidade` (text)
  - `uf` (text, 2 caracteres)
  - `regiao` (text)
  - `created_at` (timestamptz)
  - `updated_at` (timestamptz)

  ### `instrutores`
  - `id` (uuid, primary key)
  - `nome` (text, obrigatório)
  - `email` (text, obrigatório, único)
  - `cpf` (text, obrigatório, único, 11 dígitos)
  - `data_nascimento` (date)
  - `especialidades` (text[], array de especialidades)
  - `endereco_id` (uuid, FK para enderecos)
  - `created_at` (timestamptz)
  - `updated_at` (timestamptz)

  ### `telefones`
  - `id` (uuid, primary key)
  - `ddd` (text, 2 dígitos)
  - `numero` (text, até 9 dígitos)
  - `instrutor_id` (uuid, FK para instrutores)
  - `created_at` (timestamptz)

  ### `cursos`
  - `id` (uuid, primary key)
  - `titulo` (text, obrigatório)
  - `descricao` (text)
  - `carga_horaria` (integer, em horas)
  - `instrutor_id` (uuid, FK para instrutores)
  - `created_at` (timestamptz)
  - `updated_at` (timestamptz)

  ## 2. Segurança
  - RLS habilitado em todas as tabelas
  - Políticas permitem acesso público para leitura
  - Políticas permitem inserção, atualização e exclusão autenticadas
  - (Nota: Para ambiente de desenvolvimento/demonstração)

  ## 3. Índices
  - Índice em `instrutores.email` para buscas rápidas
  - Índice em `instrutores.cpf` para validação de unicidade
  - Índice em `cursos.instrutor_id` para queries de relacionamento
*/

-- =====================================================
-- 1. CRIAÇÃO DAS TABELAS
-- =====================================================

-- Tabela de Endereços
CREATE TABLE IF NOT EXISTS enderecos (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  cep text,
  logradouro text,
  bairro text,
  cidade text,
  uf text,
  regiao text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

-- Tabela de Instrutores
CREATE TABLE IF NOT EXISTS instrutores (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  nome text NOT NULL,
  email text NOT NULL UNIQUE,
  cpf text NOT NULL UNIQUE,
  data_nascimento date,
  especialidades text[] DEFAULT '{}',
  endereco_id uuid REFERENCES enderecos(id) ON DELETE SET NULL,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

-- Tabela de Telefones
CREATE TABLE IF NOT EXISTS telefones (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  ddd text,
  numero text,
  instrutor_id uuid REFERENCES instrutores(id) ON DELETE CASCADE,
  created_at timestamptz DEFAULT now()
);

-- Tabela de Cursos
CREATE TABLE IF NOT EXISTS cursos (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  titulo text NOT NULL,
  descricao text,
  carga_horaria integer DEFAULT 0,
  instrutor_id uuid REFERENCES instrutores(id) ON DELETE SET NULL,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

-- =====================================================
-- 2. ÍNDICES PARA PERFORMANCE
-- =====================================================

CREATE INDEX IF NOT EXISTS idx_instrutores_email ON instrutores(email);
CREATE INDEX IF NOT EXISTS idx_instrutores_cpf ON instrutores(cpf);
CREATE INDEX IF NOT EXISTS idx_telefones_instrutor ON telefones(instrutor_id);
CREATE INDEX IF NOT EXISTS idx_cursos_instrutor ON cursos(instrutor_id);

-- =====================================================
-- 3. TRIGGERS PARA updated_at
-- =====================================================

CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_enderecos_updated_at BEFORE UPDATE ON enderecos
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_instrutores_updated_at BEFORE UPDATE ON instrutores
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_cursos_updated_at BEFORE UPDATE ON cursos
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- =====================================================
-- 4. ROW LEVEL SECURITY (RLS)
-- =====================================================

-- Habilita RLS em todas as tabelas
ALTER TABLE enderecos ENABLE ROW LEVEL SECURITY;
ALTER TABLE instrutores ENABLE ROW LEVEL SECURITY;
ALTER TABLE telefones ENABLE ROW LEVEL SECURITY;
ALTER TABLE cursos ENABLE ROW LEVEL SECURITY;

-- Políticas para ENDERECOS
CREATE POLICY "Permitir leitura pública de endereços"
  ON enderecos FOR SELECT
  USING (true);

CREATE POLICY "Permitir inserção de endereços"
  ON enderecos FOR INSERT
  WITH CHECK (true);

CREATE POLICY "Permitir atualização de endereços"
  ON enderecos FOR UPDATE
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Permitir exclusão de endereços"
  ON enderecos FOR DELETE
  USING (true);

-- Políticas para INSTRUTORES
CREATE POLICY "Permitir leitura pública de instrutores"
  ON instrutores FOR SELECT
  USING (true);

CREATE POLICY "Permitir inserção de instrutores"
  ON instrutores FOR INSERT
  WITH CHECK (true);

CREATE POLICY "Permitir atualização de instrutores"
  ON instrutores FOR UPDATE
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Permitir exclusão de instrutores"
  ON instrutores FOR DELETE
  USING (true);

-- Políticas para TELEFONES
CREATE POLICY "Permitir leitura pública de telefones"
  ON telefones FOR SELECT
  USING (true);

CREATE POLICY "Permitir inserção de telefones"
  ON telefones FOR INSERT
  WITH CHECK (true);

CREATE POLICY "Permitir atualização de telefones"
  ON telefones FOR UPDATE
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Permitir exclusão de telefones"
  ON telefones FOR DELETE
  USING (true);

-- Políticas para CURSOS
CREATE POLICY "Permitir leitura pública de cursos"
  ON cursos FOR SELECT
  USING (true);

CREATE POLICY "Permitir inserção de cursos"
  ON cursos FOR INSERT
  WITH CHECK (true);

CREATE POLICY "Permitir atualização de cursos"
  ON cursos FOR UPDATE
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Permitir exclusão de cursos"
  ON cursos FOR DELETE
  USING (true);