create table categorias(
    id uuid constraint pk_categorias primary key
    constraint df_categorias_id default gen_random_uuid(), --gera ids randomicos
    descricao varchar(100) not null
        constraint uk_categorias_descricao unique,
        tipo char(7) not null constraint ck_categorias_tipo check
        (tipo in('receita','despesa'))
)

-- Habilitar RLS - Row Level Security no SupaBase
-- Só vai permitir inserir dados se tiver acesso
alter table categorias enable row level security;
--Criando Politica de leitura
create policy "Permitir leitura publica das categorias"
on categorias for select using (true);

create policy "Bloquear alterações nas categorias"
on categorias for all using (false) with check(false);