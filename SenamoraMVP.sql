create database if not exists relacionamento
  character set utf8mb4
  collate utf8mb4_unicode_ci;

use relacionamento;

create table if not exists users (
  id          bigint       not null auto_increment,
  name        varchar(100) not null,
  email       varchar(150) not null,
  password    varchar(255) not null,
  birth_date  date         not null,
  gender      varchar(20)  not null,
  city        varchar(100) not null,
  state       char(2)      not null,
  bio         varchar(500)     null,
  occupation  varchar(100)     null,
  photo_url   varchar(255)     null,
  status      varchar(20)  not null default 'active',
  created_at  datetime(6)  not null default current_timestamp(6),
  primary key (id),
  unique key uk_users_email (email),
  key idx_users_status (status),
  key idx_users_gender (gender),
  constraint chk_users_gender check (gender in ('masculino', 'feminino', 'outro')),
  constraint chk_users_status check (status in ('active', 'inactive'))
) engine = innodb default charset = utf8mb4 collate = utf8mb4_unicode_ci;

create table if not exists preferences (
  id               bigint      not null auto_increment,
  user_id          bigint      not null,
  preferred_gender varchar(20)     null default 'todos',
  min_age          int             null default 18,
  max_age          int             null default 99,
  primary key (id),
  unique key uk_preferences_user (user_id),
  constraint fk_preferences_user
    foreign key (user_id) references users (id) on delete cascade,
  constraint chk_pref_gender check (preferred_gender in ('masculino', 'feminino', 'outro', 'todos')),
  constraint chk_pref_ages   check (min_age is null or max_age is null or min_age <= max_age)
) engine = innodb default charset = utf8mb4 collate = utf8mb4_unicode_ci;

create table if not exists interests (
  id   bigint      not null auto_increment,
  name varchar(50) not null,
  primary key (id),
  unique key uk_interests_name (name)
) engine = innodb default charset = utf8mb4 collate = utf8mb4_unicode_ci;

create table if not exists user_interests (
  user_id     bigint not null,
  interest_id bigint not null,
  primary key (user_id, interest_id),
  key idx_user_interests_interest (interest_id),
  constraint fk_ui_user
    foreign key (user_id) references users (id) on delete cascade,
  constraint fk_ui_interest
    foreign key (interest_id) references interests (id) on delete cascade
) engine = innodb default charset = utf8mb4 collate = utf8mb4_unicode_ci;

create table if not exists likes (
  id             bigint      not null auto_increment,
  user_id        bigint      not null,
  target_user_id bigint      not null,
  action         varchar(10) not null,
  created_at     datetime(6) not null default current_timestamp(6),
  primary key (id),
  unique key uk_likes_user_target (user_id, target_user_id),
  key idx_likes_target (target_user_id),
  constraint fk_likes_user
    foreign key (user_id) references users (id) on delete cascade,
  constraint fk_likes_target
    foreign key (target_user_id) references users (id) on delete cascade,
  constraint chk_likes_action check (action in ('like', 'pass'))
) engine = innodb default charset = utf8mb4 collate = utf8mb4_unicode_ci;

create table if not exists matches (
  id         bigint      not null auto_increment,
  user_1_id  bigint      not null,
  user_2_id  bigint      not null,
  created_at datetime(6) not null default current_timestamp(6),
  primary key (id),
  unique key uk_matches_users (user_1_id, user_2_id),
  key idx_matches_user2 (user_2_id),
  constraint fk_matches_user1
    foreign key (user_1_id) references users (id) on delete cascade,
  constraint fk_matches_user2
    foreign key (user_2_id) references users (id) on delete cascade
) engine = innodb default charset = utf8mb4 collate = utf8mb4_unicode_ci;

insert ignore into interests (name) values
  ('música'), ('filmes'), ('séries'), ('viagens'), ('culinária'),
  ('esportes'), ('academia'), ('leitura'), ('games'), ('tecnologia'),
  ('fotografia'), ('animais'), ('dança'), ('arte'), ('natureza');
select id, name, email, gender, city, state, status from relacionamento.users;
select id, name, email, password from relacionamento.users;