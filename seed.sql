insert into public.products (name, category, unit, description) values
('Tomato','Vegetables','kg','Fresh red tomatoes from verified regional farms'),
('Onion','Vegetables','kg','Firm, pungent onions for kitchens and processors'),
('Potato','Vegetables','kg','Graded table potatoes'),
('Chilli','Vegetables','kg','Regional green and red chilli supply'),
('Mango','Fruits','kg','Seasonal mangoes from coastal orchards'),
('Rice','Grains','kg','Locally milled rice') on conflict (name) do nothing;

insert into public.historical_sales (product_id, location, sale_date, quantity_sold, average_price)
select p.id, 'Vijayawada', current_date - series.day, round((case p.name when 'Tomato' then 1450 when 'Onion' then 2300 when 'Potato' then 1650 when 'Chilli' then 420 when 'Mango' then 1800 else 3200 end * (0.82 + random() * 0.36))::numeric, 0),
       case p.name when 'Tomato' then 26 when 'Onion' then 24 when 'Potato' then 22 when 'Chilli' then 74 when 'Mango' then 48 else 42 end
from public.products p cross join generate_series(1, 90) as series(day);

insert into public.demand_predictions (product_id, location, prediction_date, predicted_quantity, confidence_score, trend, risk_level)
select p.id, 'Vijayawada', current_date + 14,
       case p.name when 'Tomato' then 2200 when 'Onion' then 2800 when 'Potato' then 1700 when 'Chilli' then 520 when 'Mango' then 2600 else 3500 end,
       case p.name when 'Tomato' then 0.87 when 'Onion' then 0.84 when 'Potato' then 0.81 when 'Chilli' then 0.76 else 0.79 end,
       case p.name when 'Potato' then 'Stable' else 'Increasing' end,
       case p.name when 'Tomato' then 'Medium' when 'Onion' then 'Low' when 'Potato' then 'Surplus' else 'Low' end
from public.products p;
