# Planilha Arruda — Controle Financeiro

Um app simples e direto de controle financeiro pessoal que nasceu da minha própria planilha do mês a mês.

🔗 **Acesse o sistema em produção:** [https://controle-financeiro-ten-roan.vercel.app/](https://controle-financeiro-ten-roan.vercel.app/)

## Por que eu criei este projeto?

Comecei organizando minhas contas no Excel, mas no dia a dia ficava chato abrir planilha no celular, controlar compras parceladas e saber exatamente quanto ainda dava para gastar ou investir no mês. Resolvi transformar essa rotina em uma aplicação web leve, sem mensalidade, sem propaganda e sem um monte de coisa que eu não uso.

Este projeto não tem fins comerciais nem pretende virar um produto para o grande público — **fiz pensando em usar no meu dia a dia e compartilhar apenas com amigos e familiares** que também queiram organizar as finanças de um jeito simples.

Se você caiu aqui por acaso e quiser testar ou adaptar para o seu uso pessoal, fique à vontade para fazer um fork e subir sua própria instância.

---

## O que tem no app

- **Entradas do mês:** registro de salário, freelas e outras receitas, com status de recebimento (`Pix / Dinheiro` ou `Falta receber pagamento`).
- **Gastos Essenciais e Não Essenciais:** separação clara das despesas, com busca, filtro por status (`Pago`, `Pendente`, `Cartão`, `Em aberto`, `Atrasado`) e troca rápida de categoria.
- **Conta fixa:** marque entradas ou gastos como fixos para que se repitam todo mês mantendo o mesmo valor.
- **Controle de parcelamento:** informe o valor total e o número de parcelas que o app calcula automaticamente o valor de cada parcela e acompanha quantas ainda faltam.
- **Subcontas de cartão:** detalhe uma fatura por pessoa ou compra dentro do próprio cartão, sem perder o controle do valor cheio.
- **Novo mês automático pelo calendário:** ao criar um novo mês, o nome já segue o calendário e o app importa os nomes das entradas e essenciais com valor em aberto — mantendo automaticamente o valor das **contas fixas** e **parcelas ativas**.
- **Aba Guardado & Investido:** controle contínuo (independente dos meses) para acompanhar quanto entrou e onde o dinheiro está no momento — **Caixinha**, **Investido** ou **Emprestado** (com o nome da pessoa).
- **Meta p/ Investir:** acompanhamento do quanto das entradas está indo para investimentos, com porcentagem personalizável por usuário (padrão de 20%), além da visão de sobra do mês.
- **Gráficos:** distribuição da renda e principais despesas do mês.
- **Anotações e lembretes com alerta:** lembretes para pendências financeiras com opção de notificação por data/hora ou a cada 12h.
- **Tema claro/escuro e backup:** alternância de tema e exportação/importação de backup em JSON.
- **Contas individuais na nuvem (e modo local):** login com **Google** ou **e-mail (com verificação por código de 6 dígitos)** usando Supabase, mantendo os dados sincronizados entre dispositivos.

---

## Estrutura dos arquivos

- `index.html` — Aplicação web completa (login/cadastro, dashboard mensal, aba Guardado & Investido, gráficos e sincronização).
- `config.js` — Configuração da URL e da chave pública (`anon`) do Supabase.
- `supabase-schema.sql` — Script SQL para criar a tabela `finance_states` com **Row Level Security (RLS)** ativado.
- `favicon.svg` — Ícone da Planilha Arruda.

---

## Privacidade, segurança e cuidado com dados

Como este repositório é público, vale deixar bem claros alguns cuidados importantes (especialmente se você fizer fork para uso próprio):

- **Isolamento entre contas (RLS):** no banco de dados (`supabase-schema.sql`), o Row Level Security garante que cada usuário autenticado só consiga ler, inserir, atualizar e apagar a própria linha (`auth.uid() = user_id`). Ninguém vê os lançamentos de outra pessoa.
- **Chaves públicas vs. segredos:** a `SUPABASE_URL` e a `SUPABASE_ANON_KEY` usadas em `config.js` são feitas para ficar no front-end — quem protege os dados é o RLS no Supabase. **Nunca** coloque chaves privadas (`service_role`), senhas de banco, secrets de OAuth ou arquivos `.env` no código ou em commits.
- **Seus arquivos de backup e planilhas:** nunca suba arquivos de backup `.json` exportados do app ou planilhas preenchidas com seus dados reais para o GitHub. Se for criar arquivos locais de ambiente (como `.env`), lembre de adicioná-los ao `.gitignore` antes de qualquer commit.
