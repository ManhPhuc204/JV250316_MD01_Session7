create schema ex3;

create table ex3.post(
    post_id serial primary key ,
    user_id int not null ,
    content text,
    tag text[],
    create_at timestamp default current_timestamp,
    is_public boolean default true
);

create table ex3.post_like(
    user_id int not null ,
    post_id int not null ,
    like_at timestamp default current_timestamp,
    primary key (user_id, post_id)
);
INSERT INTO ex3.post (user_id, content, tag, is_public)
VALUES
    (1, 'Tôi rất thích du lịch', ARRAY['du lich'], true),
    (2, 'Kinh nghiệm của tôi về du lịch', ARRAY['du lich'], true),
    (3, 'Bạn đã từng thử du lịch', ARRAY['du lich'], true),
    (4, 'Tôi thích du lịch Đà Lạt', ARRAY['du lich'], true),
    (5, 'Du lịch là đam mê của tôi', ARRAY['du lich'], true),
    (6, 'Đi khắp thế giới du lịch', ARRAY['du lich'], false);
EXPLAIN ANALYZE
select *
from ex3.post
where is_public = true and content ilike '%du lịch%';

EXPLAIN ANALYZE
SELECT *
FROM ex3.post
WHERE LOWER(content) LIKE '%du lịch%';

create index idx_low_content
on ex3.post (lower(content));
--2
EXPLAIN ANALYZE
select *
from ex3.post
where tag @> ARRAY ['du lich'];

create index idx_gin_tag on ex3.post using gin(tag);

--3
--a
create index idx_post_recent_public on ex3.post(create_at desc)
where is_public = true;
--b
select *
from ex3.post
where is_public = true and create_at >= now() - interval '7 days';

--4
--a
create index idx_user_create on ex3.post(user_id,create_at desc )
where is_public = true;
--
EXPLAIN ANALYZE
select *
from ex3.post
where user_id in (1,2,3,4) and is_public = true
order by create_at desc
limit 10;

