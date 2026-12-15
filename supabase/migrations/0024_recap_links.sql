-- Lets a past event link out to an Instagram recap (page or post) from its
-- event page, instead of just showing "this event has already taken place".
alter table events add column if not exists recap_link text;

update events set recap_link = 'https://www.instagram.com/queening_and_winningqueens?avpt=NzJmajZwZjBoNmJw'
where id = 'queening-and-winning-sunset-soiree';

update events set recap_link = 'https://www.instagram.com/p/DfWbVe0iB2a/?lqvp=MTc0cW91MDB0ampmcQ=='
where id = 'flexgear-pilates-party';

update events set recap_link = 'https://www.instagram.com/samu_restaurant?lqvp=MTIyaHJiZG5qdGEydA=='
where id = 'all-white-garden-champagne';
