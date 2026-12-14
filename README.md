# Controle Financeiro Mensal

Um app simples e direto de controle financeiro pessoal que nasceu da minha própria planilha do mês a mês.

## Por que eu criei este projeto?

Comecei organizando minhas contas no Excel, mas no dia a dia ficava chato abrir planilha no celular, controlar compras parceladas e saber exatamente quanto ainda dava para gastar ou investir no mês. Resolvi transformar essa rotina em uma aplicação web leve, sem mensalidade, sem propaganda e sem um monte de coisa que eu não uso.

Este projeto não tem fins comerciais nem pretende virar um produto para o grande público — **fiz pensando em usar no meu dia a dia e compartilhar apenas com amigos e familiares** que também queiram organizar as finanças de um jeito simples.

Se você caiu aqui por acaso e quiser testar ou adaptar para o seu uso pessoal, fique à vontade para fazer um fork e subir sua própria instância.

---

## O que tem no app

- **Entradas do mês:** registro de salário, freelas e outras receitas.
- **Gastos Essenciais e Não Essenciais:** separação clara das despesas, com busca e filtro por status.
- **Controle de parcelamento:** informe o valor total e o número de parcelas que o app calcula automaticamente o valor de cada parcela e acompanha quantas ainda faltam.
- **Meta p/ Investir:** acompanhamento do quanto das entradas está indo para investimentos, com porcentagem personalizável por usuário (padrão de 20%), além da visão de sobra do mês.
- **Gráficos:** distribuição da renda e principais despesas do mês.
- **Anotações e lembretes:** espaço rápido para pendências financeiras.
- **Vários meses, tema claro/escuro e backup:** alternância entre meses, modo claro/escuro e exportação/importação de backup em JSON.
- **Contas individuais na nuvem (e modo local):** login com **Google** ou **e-mail (com verificação por código de 6 dígitos)** usando Supabase, mantendo os dados sincronizados entre dispositivos.

---

## Estrutura dos arquivos

- `index.html` — Aplicação web completa (login/cadastro, dashboard, gráficos e sincronização).
- `config.js` — Configuração da URL e da chave pública (`anon`) do Supabase.
- `supabase-schema.sql` — Script SQL para criar a tabela `finance_states` com **Row Level Security (RLS)** ativado.
- `Lucas - Planilha Financeira v2.xlsx` — Planilha de referência que deu origem ao layout do app.

---

## Privacidade, segurança e cuidado com dados

Como este repositório é público, vale deixar bem claros alguns cuidados importantes (especialmente se você fizer fork para uso próprio):

- **Isolamento entre contas (RLS):** no banco de dados (`supabase-schema.sql`), o Row Level Security garante que cada usuário autenticado só consiga ler, inserir, atualizar e apagar a própria linha (`auth.uid() = user_id`). Ninguém vê os lançamentos de outra pessoa.
- **Chaves públicas vs. segredos:** a `SUPABASE_URL` e a `SUPABASE_ANON_KEY` usadas em `config.js` são feitas para ficar no front-end — quem protege os dados é o RLS no Supabase. **Nunca** coloque chaves privadas (`service_role`), senhas de banco, secrets de OAuth ou arquivos `.env` no código ou em commits.
- **Seus arquivos de backup e planilhas:** nunca suba arquivos de backup `.json` exportados do app ou planilhas preenchidas com seus dados reais para o GitHub. Se for criar arquivos locais de ambiente (como `.env`), lembre de adicioná-los ao `.gitignore` antes de qualquer commit.

---

## Como subir a sua própria cópia

Se quiser rodar uma instância própria para você ou sua família:

### 1. Configurar o Supabase
1. Crie um projeto gratuito em [supabase.com](https://supabase.com).
2. Abra **SQL Editor → New query**, cole o conteúdo de `supabase-schema.sql` e clique em **Run**.
3. Em **Authentication → Providers**, configure os métodos de login que quiser usar:
   - **Email:** já vem disponível (com envio de código de 6 dígitos para verificação).
   - **Google:** opcional, caso queira habilitar o botão "Continuar com Google" (configurando o OAuth no Google Cloud e no painel do Supabase).

### 2. Preencher o `config.js`
No painel do Supabase, vá em **Project Settings → API**, copie a **Project URL** e a **anon public key** e coloque em `config.js` (usando apenas a chave pública `anon`):

```js
window.APP_CONFIG = {
  SUPABASE_URL: "https://SEU-PROJETO.supabase.co",
  SUPABASE_ANON_KEY: "SUA_CHAVE_ANON_PUBLICA_AQUI"
};
```

> Nunca cole a chave `service_role` aqui.

### 3. Publicar (ex.: Vercel)
1. Conecte o seu repositório na **Vercel** (ou outro serviço de hospedagem estática).
2. Se estiver usando a Vercel, desative o **Vercel Authentication** em **Settings → Deployment Protection** para que quem receber o link consiga acessar direto.
3. Depois de publicado, cada pessoa cria a própria conta e gerencia seus dados de forma independente. Se já tiver um arquivo JSON salvo, dá para restaurar pelo menu **⋯ → Importar Backup**.

