create database if not exists lensviewer_relacional default character set 'utf8' default collate 'utf8_bin';

use lensviewer_relacional;

create table if not exists media (
	id int auto_increment,
	title varchar(30) not null,
	synopsis text(),
	date_year YEAR not null,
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

create table if not exists bpost (
	id_bpost int,
    creation_date DATETIME,
	text_content LONGTEXT,
    img MEDIUMTEXT,
    id_creator int,
    id_blog int,
    id_parent_post int;

	constraint pk_bpost 
        primary key(id_bpost),
	constraint fk_bpost_user 
        foreign key(id_creator) 
        references User(id_name) 
        on update cascade on delete restrict,
    constraint fk_bpost_blog_post
        foreign key(id_blog)
        references blog_post(id_blog)
        on update cascade on delete restrict,
    constraint fk_bpost_blog_post
        foreign key(id_parent_post)
        references bpost(id_bpost)
        on update cascade on delete restrict
);

create table if not exists blog_post (
	id_post int,
    id_blog int,
	
	constraint pk_blog_post 
        primary key(id_blog, id_post),
	constraint fk_blog_post_post 
        foreign key(id_post) 
        references post(id) 
        on update cascade on delete restrict
    constraint fk_blog_post_blog 
        foreign key(id_blog) 
        references blog(id) 
        on update cascade on delete restrict
);

create table if not exists blog_post (
	id_post int,
    id_blog int,
	
	constraint pk_blog_post 
        primary key(id_blog, id_post),
	constraint fk_blog_post_post 
        foreign key(id_post) 
        references post(id) 
        on update cascade on delete restrict
    constraint fk_blog_post_blog 
        foreign key(id_blog) 
        references blog(id) 
        on update cascade on delete restrict
);

create table if not exists blog (
    id int,
    name VARCHAR(80),
    id_creator int,
    id_deleter int,

    constraint pk_blog
        primary key(id),
    constraint fk_blog_user
        foreign key(id_creator)
        references user(id_name)
);
create table if not exists user (
    id_name VARCHAR(30),
    username VARCHAR(50),
    pwd varchar(1000),
    pfp varchar(50),
    email varchar(200),

    constraint pk_user
        primary key(id_name)
);
create table if not exists forum(
    id int,
    id_media int,
    name VARCHAR(80),
    description MEDIUMTEXT,
    id_creator int,

    constraint pk_forum
        primary key(id),
    constraint fk_forum_user
        foreign key(id_creator)
        references user(id_name)
);
create table if not exists fpost (
	id_fpost int,
    creation_date DATETIME,
	text_content LONGTEXT,
    img MEDIUMTEXT,
    id_creator int,
    id_forum int,
    id_parent_post int,

	constraint pk_fpost 
        primary key(id_fpost),
	constraint fk_fpost_user 
        foreign key(id_creator) 
        references User(id_name) 
        on update cascade on delete restrict,
    constraint fk_fpost_forum
        foreign key(id_forum)
        references forum(id)
        on update cascade on delete restrict,
    constraint fk_fpost_fpost
        foreign key(id_parent_post)
        references fpost(id_fpost)
        on update cascade on delete restrict
);

create table if not exists review (
    id_user VARCHAR(20),
    id_media int,
    num_stars int,

    constraint pk_review
        primary key(id_user, id_media),
    constraint fk_review_user
        foreign key id_user
        references user(id_name)
        on update cascade on delete restrict,
    constraint fk_review_media
        foreign key(id_media)
        references media(id)
        on update cascade on delete restrict
);

create table if not exists review_comment (
    id_review_comment int,
    id_author VARCHAR(30),
    id_parent_review int,
    content LONGTEXT,

    constraint pk_review_comment
        primary key(id_review_comment),
    constraint fk_review_comment_user
        foreign key(id_author)
        references user(id_name)
        on update cascade on delete restrict,
    constraint fk_review_comment_parent_review,
        foreign key(id_parent_review)
        references review(id_user, id_media)
        on update cascade on delete restrict
);



