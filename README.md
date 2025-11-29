# 🗓️ Sistema de Agendamento de Serviços Autônomos

Sistema web desenvolvido em Java EE (JSP/Servlets) para conectar profissionais autônomos e clientes através de um sistema de agendamento de serviços online.

---

## 📑 Índice

- [Equipe de Desenvolvimento](#-equipe-de-desenvolvimento)
- [Sobre o Projeto](#-sobre-o-projeto)
- [Tecnologias Utilizadas](#-tecnologias-utilizadas)
- [Pré-requisitos](#-pré-requisitos)
- [Instalação e Configuração](#-instalação-e-configuração)
- [Executando o Projeto](#️-executando-o-projeto)
- [Usuários de Teste](#-usuários-de-teste)
- [Estrutura do Projeto](#-estrutura-do-projeto)
- [Banco de Dados](#️-banco-de-dados)
- [Regras de Negócio](#-regras-de-negócio-e-validações)
- [Design e Interface](#-design-e-interface)
- [Funcionalidades Técnicas](#-funcionalidades-técnicas)
- [URLs do Sistema](#-urls-do-sistema)
- [Como Usar o Sistema](#-como-usar-o-sistema)
- [Troubleshooting](#️-troubleshooting-resolução-de-problemas)
- [Dicas Técnicas](#-dicas-técnicas-para-desenvolvedores)
- [Histórico de Versões](#-histórico-de-versões)
- [Diagrama de Classes](#-diagrama-de-classes-xml-para-drawio)

---

## 👥 Equipe de Desenvolvimento

- **Breno de Oliveira Nogueira**
- **Gutierrez Cotrufo Correira de Oliveira**
- **Renato Matheus Felismino**

**Data de Conclusão:** 25/11/2025  
**Última Atualização:** 28/11/2025  
**Versão:** 3.1 (Redimensionamento Automático de Imagens, Upload 15MB)  
**Status:** ✅ **TOTALMENTE FUNCIONAL** 🚀

---

## 📋 Sobre o Projeto

Este sistema permite que profissionais autônomos divulguem seus serviços e que clientes possam encontrá-los e agendar horários de forma prática e organizada. O sistema possui três perfis de usuário com funcionalidades específicas para cada um.

### Funcionalidades Principais

#### 👨‍💼 Administrador (ADM)
- ✅ Acesso total ao sistema
- ✅ Visualização de todos os usuários, serviços e agendamentos
- ✅ **Edição e exclusão** de usuários, serviços e agendamentos
- ✅ Painel de controle administrativo completo
- ✅ **Proteção:** Não pode alterar seu próprio tipo de usuário (sempre permanece como Admin)
- ✅ **Edição completa de serviços:** Todos os campos editáveis (categoria, horários, duração, preço, descrição)
- ✅ **Formatação de preços:** Exibição em padrão brasileiro (R$ 1.000,00)
- ✅ **Gerenciamento de fotos:** Pode alterar fotos de todos os usuários
- ✅ **⭐ Sistema de Avaliações:**
  - Visualização de todas as avaliações de serviços
  - Estatísticas: Total de avaliações e média geral de estrelas
  - Lista das últimas 10 avaliações com comentários
  - Informações completas: Cliente, prestador, serviço, nota e comentário

#### 💼 Autônomo (Prestador de Serviços)
- ✅ Cadastro de serviços oferecidos (título, descrição, preço, categoria, horários, duração)
- ✅ **Edição e exclusão** dos próprios serviços
- ✅ Visualização dos próprios serviços
- ✅ Gerenciamento de agendamentos recebidos
- ✅ **Alteração de status** dos agendamentos (Pendente → Confirmado/Cancelado)
- ✅ **Exclusão** de agendamentos
- ✅ **Validação de horário de funcionamento:**
  - ⏰ Horário de início mínimo: **06:00**
  - ⏰ Período máximo de funcionamento: **12 horas**
  - ⏰ Validação em tempo real no formulário
- ✅ **Gerenciamento de horários:** Edição de horário de funcionamento e duração do serviço
- ✅ **Categorias de serviços:** Beleza e Estética, Reformas e Reparos, Educação, Tecnologia, Saúde
- ✅ Preços formatados em padrão brasileiro (R$ 1.000,00)
- ✅ **Dashboard com sidebar:** Navegação lateral com informações e atalhos

#### 🛍️ Cliente
- ✅ Busca de serviços disponíveis (por termo e categoria)
- ✅ Solicitação de agendamentos (data e hora)
- ✅ **Validação de data:** Somente datas de hoje ou futuras
- ✅ **Validação de horário:** Não permite agendar em horários passados do dia atual
- ✅ **Seleção de horário:** Dropdown com horários disponíveis baseados no horário de funcionamento do autônomo
- ✅ **Validação de conflito:** Não permite dois clientes agendarem o mesmo horário para o mesmo autônomo
- ✅ Acompanhamento do status dos agendamentos (Pendente/Confirmado/Cancelado)
- ✅ Cancelamento de agendamentos
- ✅ **🔄 Cancelamento Automático:** Agendamentos pendentes expirados são cancelados automaticamente
- ✅ **⭐ Sistema de Avaliações:**
  - Avaliar serviços após o término (nota de 1 a 5 estrelas)
  - Adicionar comentários sobre o serviço recebido
  - Visualizar avaliações já realizadas
  - Interface interativa com estrelas clicáveis
  - **Atualização em tempo real:** Botão "Avaliar" aparece automaticamente quando o serviço termina
- ✅ Interface intuitiva e responsiva

---

## 🚀 Tecnologias Utilizadas

### Backend
- **Java 11** ☕
- **Java EE** (Servlets e JSP)
- **JDBC** para conexão com banco de dados

### Frontend
- **HTML5**
- **CSS3** (Design moderno e responsivo)
- **JavaScript** (validações do navegador)

### Banco de Dados
- **MySQL 8.0+**

### Servidor de Aplicação
- **Apache Tomcat 9.0.109**

### IDE
- **NetBeans IDE** (recomendado)

### Bibliotecas
- **MySQL Connector** (`mysql-connector-java-8.0.30.jar`)
- **JSTL 1.2** (`jstl-1.2.jar`)

---

## 📦 Pré-requisitos

Antes de executar o projeto, certifique-se de ter instalado:

1. **JDK 11 ou superior** - [Download](https://www.oracle.com/java/technologies/downloads/)
2. **Apache Tomcat 9.0.109** - [Download](https://tomcat.apache.org/download-90.cgi)
3. **XAMPP** (para MySQL) - [Download](https://www.apachefriends.org/pt_br/download.html)
4. **NetBeans IDE** (recomendado) - [Download](https://netbeans.apache.org/download/)

---

## 🔧 Instalação e Configuração

### 1️⃣ Configurar o Banco de Dados (MySQL)

1. Abra o **XAMPP Control Panel**
2. Inicie o módulo **MySQL** (clique em "Start")
3. Clique em **Admin** para abrir o phpMyAdmin
4. Vá na aba **SQL**
5. Copie todo o conteúdo do arquivo `database.sql` (localizado na raiz do projeto)
6. Cole no campo SQL e clique em **Executar**

✅ Isso criará:
- Banco de dados `agenda_autonomo_db`
- Tabelas: `Usuario`, `Servico`, `Agendamento`, `Avaliacao`
- **Dados simulados realistas:**
  - 1 Administrador
  - 5 Autônomos (com serviços variados)
  - 3 Clientes
  - **32 Serviços** em 5 categorias diferentes
  - **18 Agendamentos** de exemplo (confirmados, pendentes e cancelados)
  - **14 Avaliações** de exemplo com nota 4 e comentários (média geral: 4.0 estrelas)
  - **Fotos:** Sistema unificado usando apenas `foto_base64` (sem `foto_url`)

---

### 2️⃣ Configurar o NetBeans

#### A) Adicionar o Servidor Tomcat

1. No NetBeans, vá em **Services** (Serviços) → **Servers**
2. Clique com botão direito → **Add Server...**
3. Selecione **Apache Tomcat or TomEE** → **Next**
4. **Server Location:** Aponte para a pasta do Tomcat extraído (ex: `C:\apache-tomcat-9.0.109`)
5. **Server Name:** `Apache Tomcat 9.0.109`
6. **Username/Password:** Deixe em branco ou use `admin/admin123`
7. **Finish**

#### B) Configurar o Projeto

1. Abra o projeto no NetBeans
2. **Botão direito no projeto** → **Properties**
3. Vá em **Run**
4. **Server:** Selecione **Apache Tomcat 9.0.109**
5. **Context Path:** `/sistema-agendamento-autonomo`
6. **OK**

#### C) Verificar as Bibliotecas

1. **Botão direito no projeto** → **Properties**
2. Vá em **Libraries**
3. Na aba **Compile**, verifique se existem:
   - ✅ MySQL Connector (`mysql-connector-java-8.0.30.jar`)
   - ✅ JSTL (`jstl-1.2.jar`)
   - ✅ Apache Tomcat (fornecido automaticamente pelo servidor)

> **Nota:** Os JARs do MySQL e JSTL já estão incluídos em `web/WEB-INF/lib/`

---

### 3️⃣ Verificar a Conexão do Banco

Abra o arquivo `src/java/dao/Conexao.java` e confirme as configurações:

```java
private static final String URL = "jdbc:mysql://localhost:3306/agenda_autonomo_db?useSSL=false&serverTimezone=UTC&useUnicode=true&characterEncoding=UTF-8";
private static final String USER = "root";
private static final String PASSWORD = ""; // XAMPP padrão: senha vazia
```

> ⚠️ **IMPORTANTE:** A senha padrão do MySQL no XAMPP é **vazia** (`""`). Se você alterou a senha do MySQL, atualize aqui.

---

## ▶️ Executando o Projeto

### Passo 1: Compilar o Projeto

1. **Botão direito no projeto** → **Clean and Build**
2. Aguarde aparecer: **BUILD SUCCESSFUL**

### Passo 2: Executar

1. **Botão direito no projeto** → **Run** (ou pressione **F6**)
2. O Tomcat será iniciado automaticamente
3. O navegador abrirá em: `http://localhost:8080/sistema-agendamento-autonomo/`
4. Você será redirecionado para a página de login

---

## 👤 Usuários de Teste

O sistema vem com usuários pré-cadastrados para teste:

### Administrador
- **Email:** `admin@sistema.com`
- **Senha:** `admin123`
- **Acesso:** Dashboard administrativo completo
- **Nota:** Não pode alterar seu próprio tipo de usuário

### Autônomos (Prestadores)
- **João Silva** - `joao@email.com` / `123456`
- **Maria Santos** - `maria@email.com` / `123456`
- **Pedro Costa** - `pedro@email.com` / `123456`
- **Ana Beatriz** - `ana.beatriz@email.com` / `123456`
- **Carlos Mendes** - `carlos.mendes@email.com` / `123456`
- **Acesso:** Cadastrar serviços, gerenciar agendamentos, editar horários

### Clientes
- **Ana Paula** - `ana@email.com` / `123456`
- **Carlos Eduardo** - `carlos@email.com` / `123456`
- **Mariana Costa** - `mariana@email.com` / `123456`
- **Acesso:** Ver serviços, solicitar agendamentos, cancelar agendamentos

---

## 📂 Estrutura do Projeto

```
attbreno/
├── src/java/
│   ├── controller/          # Servlets (LoginServlet, AgendamentoServlet, etc.)
│   ├── dao/                 # Data Access Objects (Conexao, UsuarioDAO, AvaliacaoDAO, etc.)
│   ├── model/               # Classes de modelo (Usuario, Servico, Agendamento, Avaliacao)
│   └── filter/              # Filtros (EncodingFilter, AuthFilter)
├── web/
│   ├── admin/               # Páginas do administrador
│   ├── autonomo/            # Páginas do autônomo
│   ├── cliente/             # Páginas do cliente
│   ├── css/                 # Arquivos de estilo
│   ├── img/                 # Imagens padrão (foto homem.jpg, foto mulher.jpg)
│   ├── WEB-INF/
│   │   ├── lib/             # Bibliotecas (JARs)
│   │   └── web.xml          # Configuração da aplicação
│   ├── login.jsp            # Página de login
│   ├── cadastro.jsp         # Página de cadastro
│   ├── home.jsp             # Página inicial
│   └── index.jsp            # Página de entrada
├── database.sql             # Script de criação do banco
├── diagrama-classes.xml     # Diagrama de classes para Draw.io
└── README.md                # Este arquivo
```

---

## 🗄️ Banco de Dados

### Tabelas e Relacionamentos

#### 📊 Usuario
| Campo | Tipo | Descrição |
|-------|------|-----------|
| `id` | INT | Chave primária |
| `nome` | VARCHAR | Nome completo |
| `email` | VARCHAR | Email único |
| `senha` | VARCHAR | Senha |
| `tipo` | ENUM | ADM, AUTONOMO ou CLIENTE |
| `endereco` | VARCHAR | Endereço |
| `foto_base64` | LONGTEXT | Foto em base64 (customizada ou padrão) |
| `data_cadastro` | TIMESTAMP | Data de registro |

**Sistema de Fotos:**
- **Sistema Unificado:** Apenas `foto_base64` é utilizado (coluna `foto_url` removida)
- Fotos customizadas são armazenadas em formato base64
- Se o usuário não enviar foto, pode ser exibido um ícone padrão

**Relacionamentos:**
- 1:N com `Servico` (um usuário autônomo pode ter vários serviços)
- 1:N com `Agendamento` como cliente (um cliente pode ter vários agendamentos)
- 1:N com `Agendamento` indiretamente via `Servico` (um autônomo recebe agendamentos dos seus serviços)

#### 📊 Servico
| Campo | Tipo | Descrição |
|-------|------|-----------|
| `id` | INT | Chave primária |
| `titulo` | VARCHAR | Nome do serviço |
| `descricao` | TEXT | Descrição detalhada |
| `preco` | DECIMAL | Valor do serviço |
| `categoria` | VARCHAR | Categoria do serviço |
| `horario_inicio` | TIME | Horário de início (mínimo 06:00) |
| `horario_fim` | TIME | Horário de fim |
| `duracao_minutos` | INT | Duração em minutos (mínimo 15) |
| `autonomo_id` | INT | FK para Usuario (NOT NULL) |
| `data_cadastro` | TIMESTAMP | Data de registro |

**Categorias Disponíveis:**
- Beleza e Estética
- Reformas e Reparos
- Educação
- Tecnologia
- Saúde

**Validações:**
- Horário de início: mínimo 06:00
- Período de funcionamento: máximo 12 horas
- Duração do serviço: mínimo 15 minutos

**Relacionamentos:**
- N:1 com `Usuario` (muitos serviços pertencem a um autônomo)
- 1:N com `Agendamento` (um serviço pode ter vários agendamentos)

#### 📊 Agendamento
| Campo | Tipo | Descrição |
|-------|------|-----------|
| `id` | INT | Chave primária |
| `cliente_id` | INT | FK para Usuario (cliente) - NOT NULL |
| `servico_id` | INT | FK para Servico - NOT NULL |
| `data_hora` | DATETIME | Data e hora do agendamento |
| `status` | ENUM | PENDENTE, CONFIRMADO ou CANCELADO |
| `data_solicitacao` | TIMESTAMP | Data de criação do agendamento |

**Relacionamentos:**
- N:1 com `Usuario` como cliente (muitos agendamentos pertencem a um cliente)
- N:1 com `Servico` (muitos agendamentos pertencem a um serviço)
- 1:1 com `Avaliacao` (um agendamento pode ter uma avaliação)

#### 📊 Avaliacao
| Campo | Tipo | Descrição |
|-------|------|-----------|
| `id` | INT | Chave primária |
| `agendamento_id` | INT | FK para Agendamento - NOT NULL, UNIQUE |
| `cliente_id` | INT | FK para Usuario (cliente) - NOT NULL |
| `servico_id` | INT | FK para Servico - NOT NULL |
| `nota` | INT | Nota de 1 a 5 estrelas |
| `comentario` | TEXT | Comentário opcional sobre o serviço |
| `data_avaliacao` | TIMESTAMP | Data da avaliação |

**Regras:**
- Um agendamento só pode ter uma avaliação (UNIQUE)
- Avaliação só pode ser feita após o término do serviço
- Nota obrigatória (1 a 5), comentário opcional

**Relacionamentos:**
- 1:1 com `Agendamento` (uma avaliação pertence a um agendamento)
- N:1 com `Usuario` como cliente (muitas avaliações pertencem a um cliente)
- N:1 com `Servico` (muitas avaliações pertencem a um serviço)

### Diagrama de Relacionamento (ER)

```
Usuario (1) ──────< (N) Servico
  │                    │
  │                    │
  └───< (N) Agendamento >───┘
  │                    │
  │                    │
  └───< (N) Avaliacao >───────┘
```

**Cardinalidades:**
- Usuario 1:N Servico (Um usuário autônomo pode cadastrar vários serviços)
- Usuario 1:N Agendamento (Um cliente pode fazer vários agendamentos)
- Usuario 1:N Avaliacao (Um cliente pode fazer várias avaliações)
- Servico 1:N Agendamento (Um serviço pode receber vários agendamentos)
- Servico 1:N Avaliacao (Um serviço pode receber várias avaliações)
- Agendamento 1:1 Avaliacao (Um agendamento pode ter uma avaliação)

---

## 🔒 Regras de Negócio e Validações

### ⏰ Validações de Horário de Funcionamento

O sistema possui validações rigorosas para garantir que os horários de funcionamento sejam realistas e viáveis:

1. **Horário de Início Mínimo:** 06:00
   - Não é permitido cadastrar serviços com horário de início antes das 06:00
   - Validação aplicada em: Cadastro, Edição e Edição de Horário

2. **Período Máximo de Funcionamento:** 12 horas
   - A diferença entre horário de fim e horário de início não pode ultrapassar 12 horas
   - Exemplo válido: 06:00 às 18:00 (12 horas)
   - Exemplo inválido: 06:00 às 19:00 (13 horas)

3. **Validações Implementadas:**
   - ✅ **Front-end (JavaScript):** Validação em tempo real nos formulários
   - ✅ **Back-end (Java):** Validação no servidor para segurança
   - ✅ **Mensagens de Erro:** Feedback claro ao usuário

### 📸 Sistema de Upload e Processamento de Fotos

O sistema possui um mecanismo completo para gerenciar fotos de perfil dos usuários:

1. **Limite de Upload:**
   - **Tamanho máximo:** 15MB por arquivo
   - Formatos aceitos: JPG, PNG, GIF
   - Validação no front-end e back-end

2. **Processamento Automático:**
   - **Redimensionamento automático:** Imagens maiores que 5MB são automaticamente redimensionadas e comprimidas para máximo de 5MB
   - **Otimização:** Redução progressiva de dimensões e qualidade até atingir o tamanho máximo
   - **Formato final:** Todas as imagens processadas são salvas como JPEG otimizado
   - **Preservação de proporção:** Mantém a proporção original da imagem durante o redimensionamento

3. **Armazenamento:**
   - **Fotos Customizadas:** Armazenadas em `foto_base64` (formato base64)
   - **Sistema Unificado:** Apenas `foto_base64` é utilizado (coluna `foto_url` removida)

4. **Sistema de Fotos Padrão:**
   - **Detecção Automática de Gênero:**
     - Analisa o primeiro nome do usuário
     - Compara com listas de nomes masculinos e femininos conhecidos
     - Atribui foto padrão correspondente
   - **Prioridade:**
     - Se o usuário fizer upload de foto → usa `foto_base64` (customizada)
     - Se não houver foto → pode ser exibido um ícone padrão

5. **Localização das Imagens Padrão:**
   - As imagens padrão devem estar em `web/img/`:
     - `web/img/foto homem.jpg`
     - `web/img/foto mulher.jpg`

### 🔐 Proteção de Tipo Admin

O sistema protege a integridade do perfil de administrador:

1. **Restrições:**
   - Admin não pode alterar seu próprio tipo de usuário
   - Campo de tipo fica desabilitado na interface
   - Validação no servidor garante que o tipo sempre permaneça como "ADM"

2. **Implementação:**
   - Interface: Campo readonly quando editando admin
   - Backend: Validação no `AdminServlet` para manter tipo como "ADM"

### ✅ Validação de Data e Horário de Agendamento
- **Somente datas presentes ou futuras** são permitidas
- **Validação de horário:** Não permite agendar em horários passados do dia atual
- **Validação dupla:**
  - ⚡ **Front-end:** Campo de data bloqueado para datas passadas (HTML5) e horários passados desabilitados
  - 🛡️ **Back-end:** Validação no servidor para garantir integridade
- **Mensagem clara:** Se tentar agendar no passado, você receberá um alerta

### 🔄 Cancelamento Automático de Agendamentos Expirados
- **Cancelamento automático:** Agendamentos com status "PENDENTE" são cancelados automaticamente quando a data/hora já passou
- **Execução automática:** Verificação ocorre sempre que a lista de agendamentos é carregada
- **Aplicado em:** Listagem de agendamentos do cliente, autônomo e administrador
- **Transparente:** Processo automático, sem necessidade de intervenção manual
- **Atualização em tempo real:** Status atualizado antes de exibir a lista

### 💰 Formatação de Preços (Padrão Brasileiro)
- Todos os preços são exibidos no formato brasileiro:
  - ✅ `R$ 1.000,00` (com separador de milhares)
  - ✅ `R$ 150,00`
  - ✅ `R$ 25,50`
- **Sem quebra de linha:** O preço sempre fica na mesma linha

### 🔐 Autenticação Global (AuthFilter)
- **Proteção de todas as páginas:** Nenhuma página acessível sem login
- **Exceções públicas:** Login, cadastro, home, ajuda e recursos estáticos (CSS, JS, imagens)
- **Controle de acesso por perfil:**
  - Admin: Acesso total + áreas administrativas
  - Autônomo: Acesso às áreas de autônomo
  - Cliente: Acesso às áreas de cliente
- **Redirecionamento automático:** Usuários não autenticados são redirecionados para login
- **Validação de sessão:** Verifica `usuarioLogado` em todas as requisições

### ⭐ Sistema de Avaliações
- **Avaliação de serviços:** Clientes podem avaliar serviços após o término
- **Nota de 1 a 5 estrelas:** Sistema interativo com estrelas clicáveis
- **Comentários opcionais:** Clientes podem adicionar comentários sobre o serviço
- **Validação temporal:** Só permite avaliar após o término do serviço (data_hora + duração)
- **Dashboard Admin:** Visualização completa de todas as avaliações
- **Estatísticas:** Total de avaliações e média geral de estrelas
- **Única avaliação por agendamento:** Um agendamento só pode ter uma avaliação

### 🌐 Suporte Completo a UTF-8
- Acentuação correta em todo o sistema
- Caracteres especiais preservados
- **Para corrigir dados antigos com "JapÃ£o":**
  1. Faça login como Admin
  2. Vá em "Ver Usuários" ou "Ver Serviços"
  3. Clique em "Editar" no registro com problema
  4. Corrija o texto (ex: "Avenida Japão, 1969")
  5. Salve as alterações ✅

---

## 🎨 Design e Interface

O sistema possui um design moderno e responsivo com:

- ✨ Gradiente azul/roxo de fundo
- 📱 Layout responsivo (funciona em mobile)
- 🎯 Navegação intuitiva com **caminhos absolutos** (funciona em qualquer página)
- 💫 Animações suaves nos botões
- 🖱️ **Hover interativo:** Botões mudam de cor e sobem levemente ao passar o mouse
- 🌈 Paleta de cores profissional
- ✅ Mensagens de sucesso e erro visíveis
- 🎨 **CSS 100% funcional** em todas as páginas
- 📊 Sidebar moderna e dashboard profissional para todos os tipos de usuário

---

## 🔍 Funcionalidades Técnicas

### Padrão MVC
- **Model:** Classes em `src/java/model/`
- **View:** Páginas JSP em `web/`
- **Controller:** Servlets em `src/java/controller/`

### Padrão DAO
- Abstração completa do acesso ao banco de dados
- Classes em `src/java/dao/`
- Tratamento de exceções SQL

### Segurança
- **AuthFilter Global:** Proteção automática de todas as páginas
- Validação de sessão em todas as páginas restritas
- Redirecionamento automático se não autenticado
- Separação de acesso por tipo de usuário
- **Prepared Statements:** Prevenção contra SQL Injection
- **Session Management:** Timeout de 30 minutos
- **Validação de horários:** Prevenção de agendamentos em horários passados
- **Cancelamento Automático:** Limpeza automática de agendamentos pendentes expirados

### Recursos Adicionais
- **Encoding UTF-8:** Suporte completo a acentuação e caracteres especiais
- **EncodingFilter Otimizado:** Não interfere com Content-Type de arquivos estáticos (CSS, JS, imagens)
- **Validação de Data:** Bloqueio de datas passadas (front-end e back-end)
- **Formatação de Preço:** Padrão brasileiro (R$ 1.000,00)
- **Connection Pooling:** Gerenciamento eficiente de conexões
- **Navegação Segura:** Links que não deslogam o usuário acidentalmente
- **Caminhos Absolutos:** Todos os links e formulários usam `request.getContextPath()` para funcionar corretamente
- **UX Aprimorada:** Botões com feedback visual no hover (cor mais escura + elevação)
- **Fotos Unificadas:** Sistema usando apenas `foto_base64` (coluna `foto_url` removida)
- **Upload de Fotos:** Limite de 15MB com redimensionamento automático para 5MB
- **Layout Unificado:** Sidebar moderna e dashboard profissional para todos os tipos de usuário
- **Dados Simulados:** 32 serviços em 5 categorias para simular uso real
- **Sistema de Avaliações:** 14 avaliações de exemplo com média 4.0 estrelas
- **Cancelamento Automático:** Agendamentos pendentes expirados são cancelados automaticamente
- **Atualização em Tempo Real:** JavaScript verifica e atualiza botões de avaliação automaticamente

---

## 🌐 URLs do Sistema

### 📍 URLs Principais (Porta 8080)

| Página | URL | Acesso |
|--------|-----|--------|
| **Login** | `http://localhost:8080/sistema-agendamento-autonomo/` | Público |
| **Cadastro** | `http://localhost:8080/sistema-agendamento-autonomo/cadastro.jsp` | Público |
| **Home** | `http://localhost:8080/sistema-agendamento-autonomo/home.jsp` | Público |
| **Dashboard Cliente** | `http://localhost:8080/sistema-agendamento-autonomo/cliente/dashboard.jsp` | Cliente |
| **Dashboard Autônomo** | `http://localhost:8080/sistema-agendamento-autonomo/autonomo/dashboard.jsp` | Autônomo |
| **Dashboard Admin** | `http://localhost:8080/sistema-agendamento-autonomo/admin/dashboard.jsp` | Admin |
| **Ver Serviços (Cliente)** | `http://localhost:8080/sistema-agendamento-autonomo/ServicoClienteServlet` | Cliente |
| **Meus Serviços (Autônomo)** | `http://localhost:8080/sistema-agendamento-autonomo/autonomo/ServicoServlet?action=listar` | Autônomo |
| **Meus Agendamentos** | `http://localhost:8080/sistema-agendamento-autonomo/AgendamentoServlet?action=meus_agendamentos` | Cliente/Autônomo |
| **Avaliar Serviço** | `http://localhost:8080/sistema-agendamento-autonomo/AgendamentoServlet?action=avaliar&id=X` | Cliente |
| **Gerenciar Usuários** | `http://localhost:8080/sistema-agendamento-autonomo/AdminServlet?action=usuarios` | Admin |
| **Gerenciar Serviços** | `http://localhost:8080/sistema-agendamento-autonomo/AdminServlet?action=servicos` | Admin |
| **Gerenciar Agendamentos** | `http://localhost:8080/sistema-agendamento-autonomo/AdminServlet?action=agendamentos` | Admin |

> ⚠️ **Se usar porta 8081:** Substitua `8080` por `8081` em todas as URLs acima.

---

## 📝 Como Usar o Sistema

### 1. Fazer Login
- Acesse `http://localhost:8080/sistema-agendamento-autonomo/`
- Digite email e senha
- Você será redirecionado para o dashboard correspondente ao seu tipo

### 2. Como Cliente
1. **Ver Serviços Disponíveis:** Menu → Serviços Disponíveis
2. **Solicitar Agendamento:** Clique em "Agendar" no serviço desejado
3. **Acompanhar Agendamentos:** Menu → Meus Agendamentos
4. **Cancelar:** Clique em "Cancelar" no agendamento
5. **⭐ Avaliar Serviço:** Após o término do serviço, clique em "Avaliar" para dar nota (1-5 estrelas) e comentário

### 3. Como Autônomo
1. **Cadastrar Serviço:** Menu → Cadastrar Serviço
2. **Ver Seus Serviços:** Menu → Meus Serviços
   - ✏️ **Editar:** Clique em "Editar" para alterar título, descrição ou preço
   - 🗑️ **Excluir:** Clique em "Excluir" para remover um serviço
3. **Gerenciar Agendamentos:** Menu → Agendamentos Pendentes
   - 📝 **Alterar Status:** Selecione "Confirmado", "Pendente" ou "Cancelado"
   - 🗑️ **Excluir:** Remova agendamentos indesejados

### 4. Como Admin
1. **Gerenciar Usuários:** Dashboard → Ver Usuários
   - ✏️ Editar dados de qualquer usuário
   - 🗑️ Excluir usuários do sistema
2. **Gerenciar Serviços:** Dashboard → Ver Serviços
   - ✏️ Editar qualquer serviço
   - 🗑️ Excluir serviços
3. **Gerenciar Agendamentos:** Dashboard → Ver Agendamentos
   - ✏️ Editar agendamentos
   - 🗑️ Excluir agendamentos
4. **⭐ Visualizar Avaliações:** Dashboard → Seção "Avaliações Recentes"
   - 📊 Ver estatísticas: Total de avaliações e média geral de estrelas
   - 📝 Ver últimas 10 avaliações com comentários
   - 👤 Informações completas: Cliente, prestador, serviço, nota e comentário

---

## 🛠️ Troubleshooting (Resolução de Problemas)

### ❌ Erro 404 - Página não encontrada

**Causa 1:** Servlet não mapeado ou Tomcat não configurado.

**Solução:**
1. Verifique se o Tomcat está configurado no projeto (Properties → Run → Server)
2. Execute **Clean and Build**
3. Reinicie o servidor

**Causa 2:** Link relativo em página acessada via Servlet.

**Solução:** ✅ JÁ CORRIGIDO! Todos os links agora usam `request.getContextPath()`

**Causa 3:** CSS não carrega (aparece erro 404 no arquivo style.css).

**Solução:**
1. Verifique se o arquivo existe em `web/css/style.css`
2. Execute **Clean and Build**
3. Limpe o cache do navegador (`Ctrl + F5`)
4. ✅ **JÁ CORRIGIDO:** Todos os JSPs agora usam caminho absoluto para o CSS

---

### ❌ Erro 500 - Internal Server Error

**Causa 1:** MySQL não está rodando.

**Solução:** Abra o XAMPP e inicie o MySQL.

**Causa 2:** Banco de dados não foi criado.

**Solução:** Execute o script `database.sql` no phpMyAdmin.

**Causa 3:** Senha do banco de dados incorreta.

**Solução:** Verifique `src/java/dao/Conexao.java` - a senha deve estar vazia (`PASSWORD = ""`) para XAMPP padrão.

**Causa 4:** Incompatibilidade de versão Java.

**Solução:** O projeto está configurado para compilar com **Java 11**. Verifique em `nbproject/project.properties`:
```
javac.source=11
javac.target=11
```

---

### ❌ ClassNotFoundException: com.mysql.cj.jdbc.Driver

**Causa:** MySQL Connector não encontrado.

**Solução:**
1. Verifique se `mysql-connector-java-8.0.30.jar` está em `web/WEB-INF/lib/`
2. Properties → Libraries → Compile → Adicione o JAR se necessário
3. **Clean and Build**

---

### ❌ Build Failed

**Solução:**
1. Veja a aba **Output** no NetBeans para detalhes do erro
2. Certifique-se que o Tomcat está configurado
3. Verifique se todas as bibliotecas estão presentes
4. Execute **Clean** antes de **Build**

---

### ❌ Porta 8080 já está em uso

**Causa:** Apache do XAMPP ou outro Tomcat já está usando a porta 8080.

**Solução 1:** Pare o Apache no XAMPP Control Panel.

**Solução 2:** Mude a porta do Tomcat:

#### Método 1: Via NetBeans
1. **Services** → **Servers** → **Apache Tomcat** → Clique direito → **Properties**
2. Mude **HTTP Port** de `8080` para `8081`
3. Clique **OK**
4. Reinicie o Tomcat
5. Acesse: `http://localhost:8081/sistema-agendamento-autonomo/`

#### Método 2: Editando server.xml
1. Abra: `C:\apache-tomcat-9.0.109\conf\server.xml`
2. Procure: `<Connector port="8080"`
3. Mude para: `<Connector port="8081"`
4. Salve o arquivo
5. Reinicie o Tomcat

> ⚠️ **IMPORTANTE:** Se você mudar para porta 8081, todas as URLs mudam:
> - Antes: `http://localhost:8080/sistema-agendamento-autonomo/`
> - Depois: `http://localhost:8081/sistema-agendamento-autonomo/`

---

### ❌ CSS Não Aparece? (Solução Definitiva)

Se o CSS ainda não estiver aparecendo após todas as correções:

#### 1️⃣ Limpe o Cache do Tomcat
```
Pare o Tomcat → Delete a pasta:
C:\apache-tomcat-9.0.109\work\Catalina\localhost\sistema-agendamento-autonomo
Inicie o Tomcat novamente
```

#### 2️⃣ Limpe o Cache do Navegador
**Opção 1:** Pressione `Ctrl + Shift + Delete`
- Marque: **Imagens e arquivos em cache**
- Período: **Todo o período**
- Clique em **Limpar dados**

**Opção 2:** Pressione `Ctrl + F5` na página (força recarga completa)

#### 3️⃣ Teste o CSS Diretamente
Acesse no navegador:
```
http://localhost:8080/sistema-agendamento-autonomo/css/style.css
```
- ✅ **Se aparecer o código CSS:** O arquivo está correto, é só cache
- ❌ **Se der 404:** Execute Clean and Build no NetBeans

#### 4️⃣ Verifique o Console do Navegador
Pressione `F12` → Aba **Console** (ou **Network**)
- Procure por erros 404 no arquivo `style.css`
- Verifique o Content-Type (deve ser `text/css`, não `text/html`)

---

## 💡 Dicas Técnicas para Desenvolvedores

### 🎯 Boas Práticas Implementadas

1. **Caminhos Absolutos em JSP:**
   ```jsp
   <!-- ✅ SEMPRE use request.getContextPath() -->
   <a href="<%= request.getContextPath() %>/MeuServlet">Link</a>
   <form action="<%= request.getContextPath() %>/MeuServlet">
   <link href="<%= request.getContextPath() %>/css/style.css">
   
   <!-- ❌ NUNCA use caminhos relativos em páginas acessadas via Servlet -->
   <a href="MeuServlet">Link</a>  <!-- ERRADO! -->
   ```

2. **EncodingFilter Correto:**
   ```java
   // ✅ CORRETO - Não força Content-Type
   request.setCharacterEncoding("UTF-8");
   response.setCharacterEncoding("UTF-8");
   // Deixa o Tomcat definir Content-Type automaticamente
   
   // ❌ ERRADO - Quebra arquivos CSS, JS, imagens
   response.setContentType("text/html; charset=UTF-8");
   ```

3. **Servlets Limpos:**
   ```java
   // ✅ CORRETO - Apenas charset
   request.setCharacterEncoding("UTF-8");
   // JSP define seu próprio Content-Type
   
   // ❌ EVITE (não é necessário)
   response.setContentType("text/html;charset=UTF-8");
   ```

4. **Prepared Statements (Segurança):**
   ```java
   // ✅ SEMPRE use PreparedStatement
   PreparedStatement ps = conn.prepareStatement(
       "SELECT * FROM Usuario WHERE email = ? AND senha = ?"
   );
   ps.setString(1, email);
   ps.setString(2, senha);
   
   // ❌ NUNCA use concatenação direta (SQL Injection!)
   String sql = "SELECT * FROM Usuario WHERE email = '" + email + "'";
   ```

5. **Validação de Sessão:**
   ```jsp
   <%
   Usuario usuarioLogado = (Usuario) session.getAttribute("usuarioLogado");
   if (usuarioLogado == null) {
       response.sendRedirect(request.getContextPath() + "/login.jsp");
       return;
   }
   %>
   ```

### 🔍 Debugging (Como Encontrar Erros)

1. **Erro 404:** Verifique o Console do NetBeans (aba Output)
2. **Erro 500:** Veja o StackTrace completo no navegador
3. **CSS não carrega:** F12 → Network → Veja se retorna 404 ou Content-Type errado
4. **Dados com "Ã£":** Problema de UTF-8 → Verifique EncodingFilter

### 📚 Estrutura de Arquivos

```
Servlet (Controller) → DAO (Data Access) → Model (Entidade) → JSP (View)
      ↓                      ↓                   ↓              ↓
LoginServlet.java      UsuarioDAO.java      Usuario.java    login.jsp
```

### Estrutura MVC Completa

```
┌─────────────────────────────────────────────────┐
│                    VIEW (JSP)                    │
│  - login.jsp, cadastro.jsp, dashboard.jsp        │
│  - cliente/*, autonomo/*, admin/*                │
└───────────────────┬─────────────────────────────┘
                    │
                    ▼
┌─────────────────────────────────────────────────┐
│              CONTROLLER (Servlets)               │
│  - LoginServlet, CadastroUsuarioServlet         │
│  - AgendamentoServlet, ServicoServlet            │
│  - AdminServlet                                  │
└───────────────────┬─────────────────────────────┘
                    │
                    ▼
┌─────────────────────────────────────────────────┐
│                  DAO (Data Access)              │
│  - UsuarioDAO, ServicoDAO, AgendamentoDAO       │
└───────────────────┬─────────────────────────────┘
                    │
                    ▼
┌─────────────────────────────────────────────────┐
│                  MODEL (Entities)                │
│  - Usuario, Servico, Agendamento                │
└───────────────────┬─────────────────────────────┘
                    │
                    ▼
┌─────────────────────────────────────────────────┐
│              DATABASE (MySQL)                    │
│  - Usuario, Servico, Agendamento                │
└─────────────────────────────────────────────────┘
```

---

## 📜 Histórico de Versões

### v3.0 - 28/11/2025 (Sistema de Avaliações, Autenticação Global, Otimizações)

#### 🆕 Novas Funcionalidades
- ✅ **Sistema de Avaliações Completo:**
  - Clientes podem avaliar serviços após o término (1 a 5 estrelas)
  - Comentários opcionais sobre o serviço
  - Interface interativa com estrelas clicáveis
  - Validação temporal: só permite avaliar após término do serviço
  - Uma avaliação por agendamento (UNIQUE)
  
- ✅ **Dashboard Admin - Avaliações:**
  - Visualização de todas as avaliações do sistema
  - Estatísticas: Total de avaliações e média geral de estrelas
  - Lista das últimas 10 avaliações com comentários
  - Informações completas: Cliente, prestador, serviço, nota e data
  
- ✅ **Filtro de Autenticação Global (AuthFilter):**
  - Proteção automática de todas as páginas
  - Nenhuma página acessível sem login (exceto públicas)
  - Controle de acesso por perfil (Admin, Autônomo, Cliente)
  - Redirecionamento automático para login
  
- ✅ **Validação de Horários Passados:**
  - Não permite agendar em horários passados do dia atual
  - Validação front-end (JavaScript) e back-end (Java)
  - Horários passados desabilitados visualmente

#### 🔧 Melhorias Técnicas
- ✅ **Banco de Dados:**
  - Removida coluna `foto_url` (sistema unificado com `foto_base64`)
  - Nova tabela `Avaliacao` com relacionamentos
  - 14 avaliações de exemplo com média 4.0 estrelas
  
- ✅ **DAOs Atualizados:**
  - `AvaliacaoDAO`: Métodos para salvar, buscar e calcular médias
  - `UsuarioDAO` e `ServicoDAO`: Removidas referências a `foto_url`
  - `AgendamentoDAO`: Novo método `cancelarPendentesExpirados()` para cancelamento automático
  
- ✅ **Servlets:**
  - `AgendamentoServlet`: Novas ações `avaliar` e `salvar_avaliacao`
  - Validação de término de serviço antes de permitir avaliação
  - Cancelamento automático de agendamentos pendentes expirados ao listar
  - `AdminServlet`: Cancelamento automático ao listar agendamentos
  - `CadastroUsuarioServlet` e `AdminServlet`: Limite de upload aumentado para 15MB
  - **Redimensionamento automático de imagens:** Imagens maiores que 5MB são automaticamente redimensionadas e comprimidas
  
- ✅ **JSPs:**
  - `avaliar_servico.jsp`: Nova página para avaliação
  - `meus_agendamentos.jsp`: Botão "Avaliar" condicional com atualização em tempo real via JavaScript
  - `dashboard.jsp` (admin): Seção de avaliações completa
  - `cadastro.jsp` e `editar_usuario.jsp`: Atualizado limite de upload para 15MB
  
- ✅ **JavaScript:**
  - Verificação automática de término de serviços (a cada 30 segundos)
  - Botão "Avaliar" aparece automaticamente quando o serviço termina
  - Atualização quando a página ganha foco
  
- ✅ **Processamento de Imagens:**
  - Redimensionamento automático de imagens maiores que 5MB
  - Compressão progressiva mantendo qualidade
  - Conversão para JPEG otimizado
  - Preservação de proporção original

#### 📊 Banco de Dados
- ✅ Nova tabela `Avaliacao` criada
- ✅ 14 avaliações de exemplo inseridas
- ✅ Média geral de 4.0 estrelas
- ✅ Coluna `foto_url` removida da tabela `Usuario`
- ✅ Cancelamento automático de agendamentos pendentes expirados implementado

---

### v3.1 - 28/11/2025 (Redimensionamento Automático de Imagens)

#### 🆕 Novas Funcionalidades
- ✅ **Upload de Fotos Aprimorado:**
  - Limite de upload aumentado para **15MB**
  - **Redimensionamento automático:** Imagens maiores que 5MB são automaticamente redimensionadas e comprimidas para máximo de 5MB
  - Compressão progressiva mantendo qualidade visual
  - Preservação de proporção original da imagem
  - Conversão automática para JPEG otimizado

#### 🔧 Melhorias Técnicas
- ✅ **Processamento de Imagens:**
  - Implementado método `processarImagem()` em `CadastroUsuarioServlet` e `AdminServlet`
  - Redimensionamento inteligente baseado no tamanho original
  - Compressão com qualidade ajustável (85% até 30%)
  - Validação de tamanho antes e depois do processamento
  
- ✅ **Configurações Atualizadas:**
  - `@MultipartConfig`: `maxFileSize = 15MB`, `maxRequestSize = 20MB`
  - Validação de tamanho em múltiplas etapas (arquivo original, base64, banco de dados)
  - Mensagens de erro mais específicas e informativas

#### 📊 Interface
- ✅ Mensagens atualizadas em `cadastro.jsp` e `editar_usuario.jsp`
- ✅ Informação clara sobre limite de 15MB e redimensionamento automático

---

### v2.0 - 26/11/2025 (Validações de Horário, Fotos Padrão, Proteção Admin)

#### 🆕 Novas Funcionalidades
- ✅ **Validação de Horário de Funcionamento:**
  - Horário de início mínimo: **06:00**
  - Período máximo de funcionamento: **12 horas**
  - Validação em tempo real no formulário (JavaScript)
  - Validação no servidor (Java)
  - Aplicado em: Cadastro, Edição e Edição de Horário de Serviços
  
- ✅ **Sistema de Fotos Padrão:**
  - Detecção automática de gênero pelo nome
  - Fotos padrão: `/img/foto homem.jpg` e `/img/foto mulher.jpg`
  - Armazenamento inteligente: `foto_url` para padrão, `foto_base64` para customizada
  - Implementado em: Cadastro de usuários e banco de dados
  
- ✅ **Proteção de Admin:**
  - Admin não pode alterar seu próprio tipo de usuário
  - Campo de tipo desabilitado quando editando admin
  - Validação no servidor para manter tipo como "ADM"
  - Mensagem informativa na interface

#### 🔧 Melhorias Técnicas
- ✅ **ServicoServlet:** Validações de horário em todos os métodos (cadastro, edição, atualização)
- ✅ **AdminServlet:** Validações de horário e proteção de tipo admin
- ✅ **UsuarioDAO:** Lógica inteligente para salvar fotos (padrão vs customizada)
- ✅ **CadastroUsuarioServlet:** Detecção automática de gênero e atribuição de foto padrão
- ✅ **Formulários:** Validação JavaScript em tempo real para horários

#### 📊 Banco de Dados
- ✅ Redução de usuários de exemplo (5 autônomos, 3 clientes)
- ✅ Todos os usuários com fotos padrão baseadas no gênero
- ✅ 18 agendamentos de exemplo (confirmados, pendentes e cancelados)
- ✅ Serviços ajustados para os novos IDs de autônomos

---

### v1.2 - 26/11/2025 (Layout Unificado + Fotos Padrão + Dados Simulados)

#### ✅ Layout Unificado com Sidebar
- Sidebar moderna e escura para todos os tipos de usuário
- Layout dashboard profissional similar a sistemas modernos
- Adaptação automática de cores por tipo de usuário
- Navegação lateral fixa com menu intuitivo

#### ✅ Sistema de Fotos Padrão
- Detecção automática de gênero baseado no primeiro nome
- Fotos padrão: `img/foto homem.jpg` e `img/foto mulher.jpg`
- Aplicado automaticamente quando usuário não tem foto cadastrada
- Lista de 30+ nomes femininos reconhecidos

#### ✅ Dados Simulados Realistas
- 5 Autônomos cadastrados
- 3 Clientes de exemplo
- **32 Serviços** distribuídos em 5 categorias:
  - Beleza e Estética (8 serviços)
  - Reformas e Reparos (8 serviços)
  - Educação (8 serviços)
  - Tecnologia (8 serviços)
  - Saúde (8 serviços)

---

### v1.1 - 26/11/2025 (Melhorias CSS, Navegação e UX)

#### 🔧 Correções Técnicas
- ✅ **EncodingFilter otimizado:** Removido `setContentType()` que causava CSS quebrado
- ✅ **21 JSPs atualizados:** Todos com caminhos absolutos para CSS usando `request.getContextPath()`
- ✅ **5 Servlets limpos:** Removido `setContentType()`, mantido apenas `setCharacterEncoding()`
- ✅ **Links corrigidos:** Todos os formulários e links agora usam caminhos absolutos
- ✅ **Hover dos botões:** Adicionado `color: var(--white)` em todos os estados `:hover`

#### 🎨 Melhorias de UX
- ✅ CSS 100% funcional em todas as páginas
- ✅ Botões com feedback visual perfeito (cor + elevação + sombra)
- ✅ Navegação sem erros 404 independente da rota
- ✅ Texto dos botões sempre visível no hover

#### 🐛 Bugs Corrigidos
- ✅ CSS não carregava em páginas acessadas via Servlet
- ✅ Links relativos causavam 404 (ex: `/autonomo/ServicoServlet`)
- ✅ Texto dos botões sumia no hover
- ✅ Conflito de porta 8080 com XAMPP Apache

---

### v1.0 - 25/11/2025 (Lançamento Inicial)

#### ⭐ Funcionalidades Principais
- ✅ Sistema de login com 3 perfis (Admin, Autônomo, Cliente)
- ✅ CRUD completo de Usuários, Serviços e Agendamentos
- ✅ Dashboard específico para cada perfil
- ✅ Validação de data (somente presente/futuro)
- ✅ Formatação de preços em padrão brasileiro
- ✅ Suporte completo a UTF-8
- ✅ Design moderno e responsivo

#### 🏗️ Arquitetura
- ✅ Padrão MVC (Model-View-Controller)
- ✅ Padrão DAO (Data Access Object)
- ✅ Prepared Statements (SQL Injection)
- ✅ Session Management (30 min timeout)
- ✅ EncodingFilter para UTF-8

---

## 📊 Diagrama de Classes (XML para Draw.io)

O projeto inclui um diagrama de classes completo em formato XML que pode ser visualizado no Draw.io.

**Como usar no Draw.io:**
1. Acesse [draw.io](https://app.diagrams.net/) ou [app.diagrams.net](https://app.diagrams.net/)
2. Clique em **Arquivo** → **Abrir de** → **Dispositivo**
3. Selecione o arquivo `diagrama-classes.xml` na raiz do projeto
4. O diagrama será carregado automaticamente com todas as classes e relacionamentos

> 💡 **Dica:** O arquivo XML está salvo como `diagrama-classes.xml` na raiz do projeto para fácil importação. Você pode editar e exportar como PNG, PDF ou SVG.

### Legenda do Diagrama

- **🔵 Azul (Usuario)**: Entidade de usuário
- **🟢 Verde (Servico)**: Entidade de serviço
- **🟠 Laranja (Agendamento)**: Entidade de agendamento
- **🔴 Vermelho (DAO)**: Camada de acesso a dados
- **🟣 Roxo (Controller)**: Camada de controle (Servlets)
- **Linhas sólidas**: Relacionamentos entre entidades (1:N)
- **Linhas tracejadas**: Dependências (Controller usa DAO)

> 📄 **Nota:** O conteúdo completo do XML do diagrama está disponível no arquivo `diagrama-classes.xml` na raiz do projeto.

---

## 🔄 Atualizações Futuras (Sugestões)

- [x] ~~Sistema de avaliações e comentários~~ ✅ **IMPLEMENTADO**
- [x] ~~Upload de fotos de perfil~~ ✅ **IMPLEMENTADO**
- [ ] Notificações em tempo real
- [ ] Filtros avançados de busca
- [ ] Sistema de mensagens entre cliente e autônomo
- [ ] Relatórios e estatísticas detalhadas
- [ ] API REST para integração mobile
- [ ] Sistema de pagamento online
- [ ] Tema escuro (Dark Mode)
- [ ] Exportação de relatórios em PDF
- [ ] Histórico de avaliações por serviço
- [ ] Filtros de avaliações (por nota, data, serviço)

---

## ✅ Checklist de Configuração

Antes de executar o projeto, confirme:

- [ ] XAMPP instalado e MySQL iniciado
- [ ] Banco de dados criado com `database.sql`
- [ ] JDK 11+ instalado
- [ ] Apache Tomcat 9.0.109 configurado no NetBeans
- [ ] Projeto aberto no NetBeans
- [ ] Tomcat associado ao projeto (Properties → Run → Server)
- [ ] Bibliotecas carregadas (MySQL Connector e JSTL)
- [ ] Senha do banco vazia em `Conexao.java` (ou ajustada)
- [ ] Clean and Build executado com sucesso
- [ ] Projeto rodando sem erros

---

## 🎯 Comandos Úteis NetBeans

- **Compilar:** Botão direito → Build (Ctrl+F11)
- **Limpar:** Botão direito → Clean
- **Executar:** Botão direito → Run (F6)
- **Parar Servidor:** Services → Servers → Tomcat → Stop
- **Ver Console:** Aba Output (Ctrl+4)

---

## 🎉 Conclusão

Sistema completo e funcional de agendamento de serviços autônomos desenvolvido com tecnologias Java EE, seguindo boas práticas de programação e padrões de projeto MVC e DAO.

### ✨ Destaques do Projeto

✅ **100% Funcional** - Todas as funcionalidades testadas e operando  
✅ **Design Moderno** - Interface responsiva e profissional  
✅ **CSS Corrigido** - Funciona em TODAS as páginas  
✅ **UTF-8 Completo** - Acentuação perfeita  
✅ **Navegação Intuitiva** - Links absolutos, sem erros 404  
✅ **UX Aprimorada** - Botões com feedback visual  
✅ **Código Limpo** - Padrões MVC e DAO  
✅ **Segurança** - Prepared Statements, AuthFilter global, validação de sessão  
✅ **Sistema de Avaliações** - Notas e comentários completos  
✅ **Autenticação Global** - Proteção automática de todas as páginas  

**Desenvolvido com 💙 pela equipe:**
- Breno de Oliveira Nogueira
- Gutierrez Cotrufo Correira de Oliveira
- Renato Matheus Felismino

---

## 📄 Licença

Este projeto foi desenvolvido para fins acadêmicos.

---

## 📞 Suporte

Em caso de dúvidas ou problemas:

1. Verifique a seção **Troubleshooting** acima
2. Certifique-se de que todos os pré-requisitos estão instalados
3. Confirme que o MySQL está rodando no XAMPP
4. Verifique se o banco de dados foi criado corretamente

---

**🎓 Projeto Acadêmico - Curso de Desenvolvimento Web com Java**  
**📅 Período:** Novembro/2025  
**🔧 Tecnologia:** Java 11 + Tomcat 9 + MySQL + JSP/Servlets  
**💻 Ambiente Testado:** Windows 10/11 + XAMPP + NetBeans
