# PosWallet

Painel de prospecção de comércios para maquininha de cartão (Deltapag): lista de comércios, mensagem pronta no WhatsApp, funil de status e anotações. Dados no Supabase, com login.

## Estrutura
- `index.html`: o painel (HTML + JS puro, sem build)
- `config.js`: URL e chave publicável do Supabase
- `supabase/schema.sql`: tabela `leads`, RLS, trigger e os 42 comércios iniciais

## Rodar localmente
Abra com qualquer servidor estático, por exemplo `npx serve .`

## Publicar
GitHub Pages: Settings > Pages > Deploy from branch > `main` / root.

## Usuários
Crie os usuários em Supabase > Authentication > Users > Add user, e desative o cadastro público em Authentication > Sign In / Providers > "Allow new users to sign up".

## Backup
Botão "Copiar CSV" no painel, ou Supabase > Table Editor > leads > Export.
