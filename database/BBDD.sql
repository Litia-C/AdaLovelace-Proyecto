create database if not exists lensviewer_relacional default character set 'utf8' default collate 'utf8_bin';

use lensviewer_relacional;

create table if not exists media (
	id int auto_increment,
	title varchar(30) not null,
	synopsis text(),
	year YEAR not null,
	poster text(),
	id_saga int,
	is_saga bit,
	saga_name varchar(30) not null,
	synopsis_saga text(),
	
	constraint pk_media 
        primary key(id),
	constraint fk_media_saga
        foreign key(id_saga) 
        references media(id) 
        ON UPDATE CASCADE ON DELETE RESTRICT
);

create table if not exists series (
	id_media int,
	status enum(),
	num_episodes int unsigned,
	num_seasons int unsigned,
	
	constraint pk_series 
        primary key(id_media),
	constraint fk_series_media
        foreign key(id_media) 
        references media(id) 
        on update cascade on delete restrict
);

create table if not exists movie (
	id_media int,
	duration int unsigned,
	
	constraint pk_movie 
        primary key(id_media),
	constraint fk_movie_media
        foreign key(id_media) 
        references media(id) 
        on update cascade on delete restrict
);

create table if not exists genre (
	id_gemre int auto_increment,
	name_genre varchar(20),
	
	constraint pk_genre 
        primary key(id_genre)
);

create table if not exists media_genre (
	id_genre int,
	id_media int,
	
	constraint pk_media_genre
        primary key(id_genre, id_media),
	constraint fk_media_genre_genre 
        foreign key(id_genre) 
        references genre(id_genre) 
        on update cascade on delete restrict,
	constraint fk_media_genre_media
        foreign key(id_media) 
        references media(id) 
        on update cascade on delete restrict
);

create table if not exists post (
	id_post int,
	text_content LONGTEXT,
    img MEDIUMTEXT,
    id_creator
	
	constraint pk_post 
        primary key(id_post),
	constraint fk_post_user 
        foreign key(id_creator) 
        references User(id_name) 
        on update cascade on delete restrict
);


