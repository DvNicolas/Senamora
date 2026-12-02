REAL CODE



create database if not exists senamora character set utf8mb4 collate utf8mb4_unicode_ci;

use senamora;

create table if not exists usuario (
  id bigint auto_increment primary key,
  nome varchar(100) not null,
  email varchar(150) not null unique,
  senha varchar(255) not null,
  data_nascimento date not null,
  genero varchar(20) not null check (genero in ('masculino', 'feminino', 'outro')),
  cidade varchar(100) not null,
  estado char(2) not null,
  bio varchar(500),
  profissao varchar(100),
  url_foto varchar(255),
  status varchar(20) not null default 'active' check (status in ('active', 'inactive')),
  criado_em datetime(6) not null default current_timestamp(6)
);

create table if not exists preferencias (
  id bigint auto_increment primary key,
  usuario_id bigint not null unique,
  genero_preferido varchar(20) default 'todos' check (genero_preferido in ('masculino', 'feminino', 'outro', 'todos')),
  idade_minima int default 18,
  idade_maxima int default 99,
  foreign key (usuario_id) references users (id) on delete cascade,
  check (idade_minima <= idade_maxima)
);

create table if not exists interesses (
  id bigint auto_increment primary key,
  nome varchar(50) not null unique
);

create table if not exists interesses_do_usuario (
  usuario_id bigint not null,
  interesse_id bigint not null,
  primary key (usuario_id, interesse_id),
  foreign key (usuario_id) references users (id) on delete cascade,
  foreign key (interesse_id) references interests (id) on delete cascade
);

create table if not exists curtidas (
  id bigint auto_increment primary key,
  usuario_id bigint not null,
  usuario_alvo_id bigint not null,
  acao varchar(10) not null check (acao in ('like', 'pass')),
  criado_em datetime(6) not null default current_timestamp(6),
  unique (usuario_id, usuario_alvo_id),
  foreign key (usuario_id) references users (id) on delete cascade,
  foreign key (usuario_alvo_id) references users (id) on delete cascade
);

create table if not exists matches (
  id bigint auto_increment primary key,
  usuario_1_id bigint not null,
  usuario_2_id bigint not null,
  criado_em datetime(6) not null default current_timestamp(6),
  unique (usuario_1_id, usuario_2_id),
  foreign key (usuario_1_id) references users (id) on delete cascade,
  foreign key (usuario_2_id) references users (id) on delete cascade
);

insert ignore into interests (nome) values
('música'), ('filmes'), ('séries'), ('viagens'), ('culinária'),
('esportes'), ('academia'), ('leitura'), ('games'), ('tecnologia'),
('fotografia'), ('animais'), ('dança'), ('arte'), ('natureza');

select id, nome, email, genero, cidade, estado, status from users;
select id, nome, email, senha from users;
