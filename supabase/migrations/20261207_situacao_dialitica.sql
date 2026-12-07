-- Conduta do dia: aceita todas as opções usadas pelo app.
-- Idempotente: pode rodar mais de uma vez.

alter table public.acompanhamentos_nefro
  drop constraint if exists acompanhamentos_nefro_situacao_dialitica_check;

alter table public.acompanhamentos_nefro
  add constraint acompanhamentos_nefro_situacao_dialitica_check
  check (situacao_dialitica in (
    'hd_hoje', 'hd_amanha', 'sem_hd_programada',
    'hd_continua', 'dpi', 'tpe', 'conservador'
  ));

notify pgrst, 'reload schema';
