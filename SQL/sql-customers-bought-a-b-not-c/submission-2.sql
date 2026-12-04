-- Write your query below
select c.customer_id ,c.customer_name
from customers  c
join orders o 
on c.customer_id =o.customer_id
group by c.customer_id ,c.customer_name
Having
    count(Distinct case 
    when o.product_name in ('A','B')
    then o.product_name
    end)=2
    and 
    count(Distinct case 
    when o.product_name='C'
    then 1
    end)=0
ORDER BY c.customer_name;

