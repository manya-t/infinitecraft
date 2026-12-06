select ranked_items.*, o_item.name as outcome_name, 
round(cast(ranked_items.max_frequency as float)/cast(ranked_items.total as float)*100) as perc_most_com 
from

(
    select o.item_id, i.name, i.tier, max(o.frequency) as max_frequency, 
    row_number() over (partition by i.tier order by max(o.frequency), i.name) as rank_in_tier,
    RANK() over (order by i.tier, max(o.frequency), i.name) as rank, sum(o.frequency) as total
    from items_outcomefrequency o
    join items_item i on o.item_id = i.id
    where i."isReal" and i.tier < 6
    group by o.item_id, i.name, i.tier
    order by i.tier, max_frequency, i.name
) as ranked_items

join items_outcomefrequency outcomes on ranked_items.item_id = outcomes.item_id 
        and ranked_items.max_frequency = outcomes.frequency
join items_item o_item on outcomes.outcome_id = o_item.id

--frequencies by tier:
-- 1: 81 - 128
-- 2: 30 - 521
-- 3: 27 - 229
-- 4: 10 - 159
-- 5: 3 - 450

-- tier-freq (page)
-- 4 (1)  Christmas(15-C), Treasure(15-C), Santa(15-C), Kraken(15-P), Monster(15-P), Gold(15-S), Pineapple(15-S), Bigfoot(16-C), Siren(16-C), Zeus(17-T), Love(17-T), Alien(18-L), Unicorn(18-S), Nessie(18-S), Loch Ness Monster(18-S), Black Hole(19-A), Ice Cream(20-W), Crocodile(21-F), Dinosaur(24-S), [Norway 25]
-- 4 (2)  Dracula(25-S), Vampire(26-M), Mummy(26-M), Penguin(32-S), Werewolf(32-S), Sneeze(37-V), Phoenix(59-M), [Snowman 163]
-- 4 (3) [Bee 180]
-- 5-3(3) Wave(C), Steam(R), Water(R), Mountain(S), Car, [Seaplane]
-- 5-4(3) Rainbow(F), Earth(F), Wind(F), Desert(F), Fish(G), Iceberg(G), Plant(G), Poseidon(G), Atlantis(G), Mud(H), Snow(H), Tree(H), Dragon(H), Dust(M), Fire(M), Sand(M), Tea(M), Smoke(M), Pirate(M), Swamp(M), Lava(M), Mermaid(O), [Smoking]
-- 5-4(4) Tsunami(S), Tornado(W), Abominable Snowman(W), Yeti(W), [Zephyr]
-- 5-5(4) Snowman(B), [Cassini]
-- 5-5(5) [Pulp]
-- 5-5(6) [Wet]
-- 5-6(6) [Honeymoon]
-- 5-6(7) [Windshield]
-- 5-7(7) [Space Ship]
-- 5-7(8) Volcano(U) [Waterfall]
