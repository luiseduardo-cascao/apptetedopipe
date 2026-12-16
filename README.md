# Tetê do Pipe

Webapp (PWA) de amamentação: cronômetro por peito, tempo desde a última mamada, extração de leite, fraldas, histórico e resumo da semana.

- Front: HTML/CSS/JS puro, sem build. Publicado pelo GitHub Pages.
- Dados: Supabase (Postgres + login + tempo real). Cópia local no aparelho para funcionar sem internet.
- Backup: botão "Baixar backup" no rodapé da tela principal gera um JSON com todos os registros.

## Configuração
1. Rode `schema.sql` no SQL Editor do Supabase.
2. Em Authentication > Users, crie os usuários (e-mail + senha). Em Authentication > Sign In / Providers, desative "Allow new users to sign up".
3. Preencha `config.js` com a Project URL e a chave anon public.
