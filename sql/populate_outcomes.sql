insert into items_outcomefrequency (item_id, outcome_id, frequency, timeCreated, timeUpdated)
select input_id, output_id, sum(freq) as total_freq, NOW(), NOW()
from

(select p.first_input_id as input_id, t.output_id, count(*) as freq
from items_transformation t
join items_itempair p on p.id = t.input_pair_id
group by p.first_input_id, t.output_id

UNION ALL

select p.second_input_id as input_id, t.output_id, count(*) as freq
from items_transformation t
join items_itempair p on p.id = t.input_pair_id
group by p.second_input_id, t.output_id) union_table
group by input_id, output_id
