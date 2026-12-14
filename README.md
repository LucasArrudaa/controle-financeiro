# Controle Financeiro Mensal (Multiusuário)

Sistema web de controle financeiro pessoal com **contas individuais na nuvem (Supabase Auth + PostgreSQL com RLS)** e modo local offline-first:

- **Entradas do mês**
- **Gastos Essenciais & Não Essenciais**
- **Sobra do mês & Reserva de Emergência (6× Essenciais)**
- **Gráficos de distribuição da renda e top despesas**
- **Anotações & lembretes**
- **Tema claro/escuro, filtro por status, busca, múltiplos meses e backup JSON**

## Arquivos
- `index.html` — Aplicação web completa (tela de login/cadastro + dashboard + sincronização na nuvem).
- `config.js` — Configuração da `SUPABASE_URL` e `SUPABASE_ANON_KEY`.
- `supabase-schema.sql` — Script SQL que cria a tabela `finance_states` com **Row Level Security (RLS)** garantindo isolamento total entre usuários.
- `Lucas - Planilha Financeira v2.xlsx` — Planilha Excel de referência.

## Como ativar contas individuais para seus amigos (3 passos)

### 1. Criar o projeto gratuito no Supabase
1. Acesse [supabase.com](https://supabase.com) e crie um projeto gratuito.
2. No menu lateral, abra **SQL Editor → New query**, cole todo o conteúdo de `supabase-schema.sql` e clique em **Run**.
3. *(Opcional, recomendado para agilizar)* Em **Authentication → Providers → Email**, você pode desativar **"Confirm email"** se quiser que seus amigos entrem na hora logo após criar a conta (sem precisar confirmar no e-mail).

### 2. Colar as chaves em `config.js`
1. No Supabase, vá em **Project Settings → API**.
2. Copie **Project URL** e **anon public key** e cole em `config.js`:
   ```js
   window.APP_CONFIG = {
     SUPABASE_URL: "https://SEU-PROJETO.supabase.co",
     SUPABASE_ANON_KEY: "sua-chave-anon-public-aqui"
   };
   ```
3. Faça commit e push para a branch `main`.

### 3. Liberar acesso público na Vercel
1. No painel da **Vercel**, conecte este repositório (`LucasArrudaa/controle-financeiro`).
2. Em **Settings → Deployment Protection**, desative o **Vercel Authentication** para que seus amigos possam abrir o link diretamente.
3. Pronto! Cada amigo cria a própria conta com e-mail e senha e vê apenas os próprios dados. Você também pode criar a sua conta e usar **⋯ → Importar Backup** para trazer seu arquivo JSON.
