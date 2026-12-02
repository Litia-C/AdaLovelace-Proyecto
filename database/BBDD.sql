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
	
	primary key(id),
	foreign key(id_saga) references media(id) ON UPDATE CASCADE ON DELETE RESTRICT
);

create table if not exists serie (
	id_media int,
	status enum(),
	num_episodes int unsigned,
	num_seasons int unsigned,
	
	primary key(id_media),
	foreign key(id_media) references media(id) on update cascade on delete restrict
);

create table if not exists movie (
	id_media int,
	duration int unsigned,
	
	primary key(id_media),
	foreign key(id_media) references media(id) on update cascade on delete restrict
);

create table if not exists genre (
	id_gemre int auto_increment,
	name_genre varchar(20),
	
	primary key(id_genre)
);

create table if not exists media_genre (
	id_genre int,
	id_media int,
	
	primary key(id_genre, id_media),
	foreign key(id_genre) references genre(id_genre) on update cascade on delete restrict,
	foreign key(id_media) references media(id) on update cascade on delete restrict
<<<<<<< HEAD
);
=======
);
>>>>>>> 94cb4aaf3522d34ab0d32cbdc5547a583683d764
