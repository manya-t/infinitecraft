select *
from
(
    select input_id, output_id, sum(freq) as total_freq
    from

    (
        select p.first_input_id as input_id, t.output_id, count(*) as freq
        from items_transformation t
        join items_itempair p on p.id = t.input_pair_id
        group by p.first_input_id, t.output_id

        UNION ALL

        select p.second_input_id as input_id, t.output_id, count(*) as freq
        from items_transformation t
        join items_itempair p on p.id = t.input_pair_id
        where p.first_input_id !=
        p.second_input_id
        group by p.second_input_id, t.output_id

    ) union_table
    
    group by input_id, output_id
    
) grouped_table
join items_outcomefrequency o on grouped_table.input_id = o.item_id
        and grouped_table.output_id = o.outcome_id 
where grouped_table.total_freq != o.frequency
