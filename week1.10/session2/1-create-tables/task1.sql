DROP TABLE IF EXISTS rewards;
DROP TABLE IF EXISTS reward_transaction;

CREATE TABLE rewards (
    reward_id INTEGER PRIMARY KEY,
    rewards_cost INTEGER
);

CREATE TABLE reward_transaction (
    reward_id text,
    order_id text,
    point_cost INTEGER,
    primary key(reward_id, order_id),
    foreign key(order_id) references orders(order_id),
    foreign key(reward_id) references reward(reward_id)
);

INSERT INTO rewards VALUES (1, 10);
-- select reward_cost where == reward_id, where reward_id == reward count(*)
INSERT INTO reward_transaction VALUES ('rewarsd 1', 'order 1', (SELECT rewards_cost FROM rewards WHERE rewards.reward_id = (SELECT count(*) FROM rewards)));

INSERT INTO rewards VALUES (2, 50);
INSERT INTO reward_transaction VALUES ('rewarsd 2', 'order 2', (SELECT rewards_cost FROM rewards WHERE rewards.reward_id = (SELECT count(*) FROM rewards)));

SELECT * FROM rewards;
SELECT * FROM reward_transaction;